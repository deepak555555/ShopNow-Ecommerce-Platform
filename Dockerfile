# Use Maven with Eclipse Temurin (Java 17) for building
FROM maven:3.9.6-eclipse-temurin-17 AS build
WORKDIR /app

# Copy essentially files
COPY pom.xml .
COPY src ./src

# Build the application
RUN mvn clean package -DskipTests

# Run stage
FROM eclipse-temurin:17-jre-alpine
WORKDIR /app

# Copy the built jar from the build stage
COPY --from=build /app/target/ecommerce-0.0.1-SNAPSHOT.jar app.jar

# Expose the standard backend port
EXPOSE 8080

# Profile to run MySQL or internal Database
CMD ["java", "-jar", "app.jar"]
