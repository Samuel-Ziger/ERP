#!/bin/bash

# Script de inicialização do ERP Profissional
# Este script facilita o desenvolvimento local

set -e

echo "🚀 ERP Profissional - Script de Inicialização"
echo "=============================================="

# Cores para output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Função para imprimir mensagens coloridas
print_status() {
    echo -e "${BLUE}[INFO]${NC} $1"
}

print_success() {
    echo -e "${GREEN}[SUCCESS]${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}[WARNING]${NC} $1"
}

print_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

# Verificar se o Docker está instalado
check_docker() {
    if ! command -v docker &> /dev/null; then
        print_error "Docker não está instalado. Por favor, instale o Docker primeiro."
        exit 1
    fi
    
    if ! command -v docker-compose &> /dev/null; then
        print_error "Docker Compose não está instalado. Por favor, instale o Docker Compose primeiro."
        exit 1
    fi
    
    print_success "Docker e Docker Compose encontrados"
}

# Verificar se o Java está instalado
check_java() {
    if ! command -v java &> /dev/null; then
        print_warning "Java não encontrado. O backend será executado via Docker."
        return 1
    fi
    
    JAVA_VERSION=$(java -version 2>&1 | head -n 1 | cut -d'"' -f2 | cut -d'.' -f1)
    if [ "$JAVA_VERSION" -lt 17 ]; then
        print_warning "Java 17+ é recomendado. Versão atual: $JAVA_VERSION"
        return 1
    fi
    
    print_success "Java $JAVA_VERSION encontrado"
    return 0
}

# Verificar se o Node.js está instalado
check_node() {
    if ! command -v node &> /dev/null; then
        print_warning "Node.js não encontrado. O frontend será executado via Docker."
        return 1
    fi
    
    NODE_VERSION=$(node --version | cut -d'v' -f2 | cut -d'.' -f1)
    if [ "$NODE_VERSION" -lt 18 ]; then
        print_warning "Node.js 18+ é recomendado. Versão atual: $NODE_VERSION"
        return 1
    fi
    
    print_success "Node.js $NODE_VERSION encontrado"
    return 0
}

# Verificar se o Maven está instalado
check_maven() {
    if ! command -v mvn &> /dev/null; then
        print_warning "Maven não encontrado. O backend será executado via Docker."
        return 1
    fi
    
    print_success "Maven encontrado"
    return 0
}

# Função para executar com Docker
run_with_docker() {
    print_status "Iniciando com Docker Compose..."
    
    # Parar containers existentes
    docker-compose down
    
    # Construir e iniciar containers
    docker-compose up --build -d
    
    print_success "Aplicação iniciada com Docker!"
    print_status "Frontend: http://localhost:3000"
    print_status "Backend API: http://localhost:8080"
    print_status "Banco de dados: localhost:5432"
    print_status "Swagger UI: http://localhost:8080/swagger-ui.html"
    
    echo ""
    print_status "Para ver os logs: docker-compose logs -f"
    print_status "Para parar: docker-compose down"
}

# Função para executar localmente
run_locally() {
    print_status "Iniciando localmente..."
    
    # Iniciar banco de dados com Docker
    print_status "Iniciando PostgreSQL..."
    docker-compose up postgres redis -d
    
    # Aguardar banco estar pronto
    print_status "Aguardando banco de dados..."
    sleep 10
    
    # Iniciar backend
    if [ $JAVA_AVAILABLE -eq 0 ] && [ $MAVEN_AVAILABLE -eq 0 ]; then
        print_status "Iniciando backend..."
        cd backend
        mvn spring-boot:run &
        BACKEND_PID=$!
        cd ..
    else
        print_warning "Backend será executado via Docker"
        docker-compose up backend -d
    fi
    
    # Iniciar frontend
    if [ $NODE_AVAILABLE -eq 0 ]; then
        print_status "Iniciando frontend..."
        cd frontend
        npm install
        npm start &
        FRONTEND_PID=$!
        cd ..
    else
        print_warning "Frontend será executado via Docker"
        docker-compose up frontend -d
    fi
    
    print_success "Aplicação iniciada localmente!"
    print_status "Frontend: http://localhost:3000"
    print_status "Backend API: http://localhost:8080"
    
    # Função para limpeza ao sair
    cleanup() {
        print_status "Parando aplicação..."
        if [ ! -z "$BACKEND_PID" ]; then
            kill $BACKEND_PID 2>/dev/null || true
        fi
        if [ ! -z "$FRONTEND_PID" ]; then
            kill $FRONTEND_PID 2>/dev/null || true
        fi
        docker-compose down
        exit 0
    }
    
    trap cleanup SIGINT SIGTERM
    
    # Aguardar indefinidamente
    wait
}

# Função para mostrar ajuda
show_help() {
    echo "Uso: $0 [OPÇÃO]"
    echo ""
    echo "Opções:"
    echo "  docker    Executar com Docker (recomendado)"
    echo "  local     Executar localmente"
    echo "  stop      Parar todos os containers"
    echo "  logs      Mostrar logs dos containers"
    echo "  clean     Limpar containers e volumes"
    echo "  help      Mostrar esta ajuda"
    echo ""
    echo "Exemplos:"
    echo "  $0 docker    # Executar com Docker"
    echo "  $0 local     # Executar localmente"
    echo "  $0 stop      # Parar aplicação"
}

# Função para parar containers
stop_containers() {
    print_status "Parando containers..."
    docker-compose down
    print_success "Containers parados"
}

# Função para mostrar logs
show_logs() {
    print_status "Mostrando logs..."
    docker-compose logs -f
}

# Função para limpar tudo
clean_all() {
    print_status "Limpando containers e volumes..."
    docker-compose down -v --remove-orphans
    docker system prune -f
    print_success "Limpeza concluída"
}

# Main script
main() {
    case "${1:-docker}" in
        "docker")
            check_docker
            run_with_docker
            ;;
        "local")
            check_docker
            JAVA_AVAILABLE=0
            NODE_AVAILABLE=0
            MAVEN_AVAILABLE=0
            
            check_java || JAVA_AVAILABLE=1
            check_node || NODE_AVAILABLE=1
            check_maven || MAVEN_AVAILABLE=1
            
            run_locally
            ;;
        "stop")
            stop_containers
            ;;
        "logs")
            show_logs
            ;;
        "clean")
            clean_all
            ;;
        "help"|"-h"|"--help")
            show_help
            ;;
        *)
            print_error "Opção inválida: $1"
            show_help
            exit 1
            ;;
    esac
}

# Executar script
main "$@"

