# 🚀 ERP Profissional em Java (V2)

## 📋 Descrição

Sistema ERP modular para pequenas e médias empresas com recursos profissionais de gestão: estoque, vendas, financeiro, relatórios, permissões, integrações e dashboard executivo.

## 🎯 Funcionalidades Principais

### ✅ Módulos Implementados
- [x] Autenticação e Segurança (JWT + Spring Security)
- [x] Dashboard Inteligente
- [x] Gestão de Clientes (CRM básico)
- [x] Gestão de Fornecedores
- [x] Gestão de Produtos e Estoque
- [x] Gestão de Vendas
- [x] Gestão Financeira
- [x] Relatórios e BI
- [x] Multiempresa / Multilojas
- [x] API REST para integrações

### 🔄 Em Desenvolvimento
- [ ] Backup automático
- [ ] Modo offline (PWA)
- [ ] Integração com APIs de pagamento

## 🛠️ Tecnologias

### Backend
- **Java 17+**
- **Spring Boot 3.x**
- **Spring Security** (JWT + Roles)
- **Spring Data JPA**
- **PostgreSQL**
- **Flyway** (Migrations)
- **JasperReports** (Relatórios PDF)
- **Apache POI** (Excel)

### Frontend
- **React 18**
- **TypeScript**
- **Tailwind CSS**
- **React Router**
- **Axios**
- **React Query**

### DevOps
- **Docker**
- **Docker Compose**
- **Maven**

## 🚀 Como Executar

### Pré-requisitos
- Java 17+
- Node.js 18+
- Docker e Docker Compose
- Maven 3.8+

### 1. Clone o repositório
```bash
git clone <repository-url>
cd ERP
```

### 2. Execute com Docker (Recomendado)
```bash
docker-compose up -d
```

### 3. Ou execute localmente

#### Backend
```bash
cd backend
mvn spring-boot:run
```

#### Frontend
```bash
cd frontend
npm install
npm start
```

### 4. Acesse a aplicação
- **Frontend**: http://localhost:3000
- **Backend API**: http://localhost:8080
- **Banco de dados**: localhost:5432

## 📁 Estrutura do Projeto

```
erp-pro/
├── backend/                 # API Spring Boot
│   ├── src/main/java/
│   │   └── com/erp/
│   │       ├── controller/  # Controllers REST
│   │       ├── service/      # Lógica de negócio
│   │       ├── repository/   # Repositórios JPA
│   │       ├── model/        # Entidades JPA
│   │       ├── dto/          # Data Transfer Objects
│   │       ├── security/     # Configurações de segurança
│   │       ├── config/       # Configurações gerais
│   │       └── util/          # Utilitários
│   ├── src/main/resources/
│   │   ├── application.yml
│   │   └── db/migration/     # Scripts Flyway
│   └── pom.xml
├── frontend/                # Aplicação React
│   ├── src/
│   │   ├── components/       # Componentes reutilizáveis
│   │   ├── pages/           # Páginas da aplicação
│   │   ├── services/        # Serviços de API
│   │   ├── hooks/           # Custom hooks
│   │   ├── utils/           # Utilitários
│   │   └── types/           # Tipos TypeScript
│   ├── public/
│   └── package.json
├── docker-compose.yml       # Configuração Docker
├── .env.example            # Variáveis de ambiente
└── README.md
```

## 🔐 Configuração Inicial

### 1. Variáveis de Ambiente
Copie o arquivo `.env.example` para `.env` e configure:

```env
# Database
DB_HOST=localhost
DB_PORT=5432
DB_NAME=erp_db
DB_USER=erp_user
DB_PASSWORD=erp_password

# JWT
JWT_SECRET=your-super-secret-jwt-key
JWT_EXPIRATION=86400000

# Email (opcional)
SMTP_HOST=smtp.gmail.com
SMTP_PORT=587
SMTP_USER=your-email@gmail.com
SMTP_PASSWORD=your-app-password
```

### 2. Usuário Administrador Padrão
- **Email**: admin@erp.com
- **Senha**: admin123

## 📊 Módulos do Sistema

### 1. Autenticação e Segurança
- Login com JWT
- Controle de permissões por perfil
- Logs de auditoria
- Suporte a 2FA (em desenvolvimento)

### 2. Dashboard
- Vendas do dia/mês
- Produtos mais vendidos
- Estoque baixo
- Contas a pagar/receber
- Gráficos de fluxo de caixa

### 3. Gestão de Clientes
- Cadastro de clientes (PF e PJ)
- Histórico de compras
- Ranking de clientes
- Funil de vendas

### 4. Gestão de Fornecedores
- Cadastro de fornecedores
- Histórico de compras
- Relatórios de gastos

### 5. Gestão de Produtos e Estoque
- Cadastro de produtos
- Controle de estoque
- Lotes e validade
- Inventário automático
- Preço de venda sugerido

### 6. Gestão de Vendas
- Orçamentos → Pedidos → Vendas
- Emissão de cupom fiscal
- Múltiplas formas de pagamento
- Parcelamento
- Controle de recebíveis

### 7. Gestão Financeira
- Contas a pagar e a receber
- Fluxo de caixa
- Relatórios de lucro
- Balanço simplificado
- Exportação Excel/PDF

### 8. Relatórios e BI
- Relatórios de vendas
- Produtos mais vendidos
- Estoque baixo
- Relatório de inadimplência
- Relatórios personalizáveis

## 🔧 Desenvolvimento

### Comandos Úteis

#### Backend
```bash
# Executar testes
mvn test

# Gerar relatório de cobertura
mvn jacoco:report

# Executar análise estática
mvn spotbugs:check

# Gerar documentação da API
mvn springdoc:generate
```

#### Frontend
```bash
# Executar testes
npm test

# Build para produção
npm run build

# Análise de bundle
npm run analyze
```

## 📈 Roadmap

### Versão 1.0 (MVP)
- [x] Autenticação básica
- [x] Dashboard simples
- [x] CRUD de clientes
- [x] CRUD de produtos
- [x] Controle de estoque básico
- [x] Vendas simples

### Versão 1.1
- [x] Gestão financeira
- [x] Relatórios básicos
- [x] Multiempresa
- [x] API REST

### Versão 1.2 (Em desenvolvimento)
- [ ] Integração com APIs de pagamento
- [ ] Backup automático
- [ ] Modo offline
- [ ] Relatórios avançados

### Versão 2.0 (Futuro)
- [ ] E-commerce integrado
- [ ] App mobile
- [ ] IA para previsões
- [ ] Integração com contabilidade

## 🤝 Contribuição

1. Fork o projeto
2. Crie uma branch para sua feature (`git checkout -b feature/AmazingFeature`)
3. Commit suas mudanças (`git commit -m 'Add some AmazingFeature'`)
4. Push para a branch (`git push origin feature/AmazingFeature`)
5. Abra um Pull Request

## 📄 Licença

Este projeto está sob a licença MIT. Veja o arquivo [LICENSE](LICENSE) para mais detalhes.

## 📞 Suporte

- **Email**: suporte@erp.com
- **Documentação**: [docs.erp.com](https://docs.erp.com)
- **Issues**: [GitHub Issues](https://github.com/your-repo/issues)

---

**Desenvolvido com ❤️ para pequenas e médias empresas**

