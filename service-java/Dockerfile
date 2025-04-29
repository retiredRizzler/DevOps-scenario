# so we sure it's always the same version of maven pulled
FROM maven:3.9-eclipse-temurin-17 AS build

LABEL author="g58923"

RUN apt-get update 

WORKDIR /app

COPY src ./src
COPY pom.xml .

RUN mvn package 

FROM eclipse-temurin:17

WORKDIR /app

COPY --from=build /app/target/hello-1.0.0.jar ./hello-1.0.0.jar
EXPOSE 8080

CMD ["java", "-jar", "hello-1.0.0.jar"]
