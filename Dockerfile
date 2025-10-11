# Dockerfile

# Etapa de construcción (compilar con Maven)
FROM maven:3.9.6-eclipse-temurin-17 AS build
WORKDIR /app
COPY . .
RUN mvn clean install -DskipTests

# Etapa de ejecución
FROM eclipse-temurin:17-jdk
WORKDIR /app

# Copiar el JAR específico
COPY --from=build /app/target/ApiBookKinder-1.0.0.jar app.jar

# Expone el puerto (ajústalo si usás otro)
EXPOSE 8082

ENTRYPOINT ["java", "-jar", "app.jar"]
