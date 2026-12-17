# --- Étage 1 : Build ---
FROM maven:3.9-eclipse-temurin-25 AS build
WORKDIR /app

# 1. On copie d'abord pom.xml pour profiter du cache des dépendances
COPY pom.xml .
RUN mvn -B dependency:go-offline

# 2. Ensuite seulement, on copie le code source et on compile
COPY src ./src
RUN mvn -B clean package -DskipTests

# --- Étage 2 : Runtime ---
FROM eclipse-temurin:25-jre-noble
WORKDIR /app

# On copie UNIQUEMENT le jar autonome (pas original-*.jar)
COPY --from=build /app/target/demo-cicd-*.jar app.jar

# Sécurité : on évite de tourner en root
USER 1000:1000

EXPOSE 8080
ENTRYPOINT ["java", "-jar", "app.jar"]