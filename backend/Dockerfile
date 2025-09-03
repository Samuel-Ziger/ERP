# Multi-stage build para otimizar o tamanho da imagem
FROM maven:3.9.5-openjdk-17 AS build

# Define o diretório de trabalho
WORKDIR /app

# Copia os arquivos de dependências primeiro (para aproveitar o cache do Docker)
COPY pom.xml .
COPY src ./src

# Instala as dependências e compila o projeto
RUN mvn clean package -DskipTests

# Imagem de produção
FROM openjdk:17-jre-slim

# Define o diretório de trabalho
WORKDIR /app

# Cria usuário não-root para segurança
RUN groupadd -r erp && useradd -r -g erp erp

# Copia o JAR compilado da etapa anterior
COPY --from=build /app/target/*.jar app.jar

# Cria diretórios necessários
RUN mkdir -p /app/logs /app/uploads && \
    chown -R erp:erp /app

# Muda para o usuário não-root
USER erp

# Expõe a porta da aplicação
EXPOSE 8080

# Define variáveis de ambiente
ENV JAVA_OPTS="-Xmx512m -Xms256m"

# Comando para executar a aplicação
ENTRYPOINT ["sh", "-c", "java $JAVA_OPTS -jar app.jar"]

