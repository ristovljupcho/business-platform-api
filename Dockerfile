FROM eclipse-temurin:25-jdk-noble AS build
WORKDIR /build

COPY pom.xml mvnw ./
COPY .mvn/ .mvn/
COPY src/ src/
RUN sh ./mvnw --batch-mode --no-transfer-progress -DskipTests package

FROM eclipse-temurin:25-jre-noble
WORKDIR /app

COPY --from=build /build/target/business-api-*.jar ./business-api.jar

ENV SERVER_ADDRESS=0.0.0.0
EXPOSE 8080
USER 10001:10001
CMD ["sh", "-c", "exec java -jar business-api.jar --server.port=\"${PORT:-8080}\""]
