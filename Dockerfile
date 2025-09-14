# Build stage
FROM maven:3.8.5-openjdk-17 AS build
WORKDIR /app
COPY pom.xml .
COPY src ./src
RUN mvn clean package -DskipTests

# Runtime stage
FROM openjdk:17-jdk-slim
COPY --from=build /app/target/demo-*.jar app.jar
ENTRYPOINT ["java","-jar","/app.jar"]
EXPOSE 8080