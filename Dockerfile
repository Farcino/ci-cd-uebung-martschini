# Build: Quellcode kompilieren und Tests ausführen
FROM maven:3.9-eclipse-temurin-17 AS build

WORKDIR /build

COPY pom.xml .
COPY src ./src

RUN mvn --batch-mode --no-transfer-progress clean verify

# Runtime: nur Java-Laufzeit und fertige Anwendung
FROM eclipse-temurin:17-jre-jammy AS runtime

WORKDIR /app

COPY --from=build /build/target/*.jar /app/app.jar

USER 10001:10001

ENTRYPOINT ["java", "-cp", "/app/app.jar", "com.example.cicd.App"]