FROM maven:3.9.9-eclipse-temurin-17 AS build
WORKDIR /workspace
COPY java-backend/pom.xml ./java-backend/pom.xml
COPY java-backend/src ./java-backend/src
RUN mvn -f java-backend/pom.xml -DskipTests package

FROM eclipse-temurin:17-jre
WORKDIR /app
COPY --from=build /workspace/java-backend/target/*.jar app.jar
EXPOSE 5000
ENTRYPOINT ["java","-jar","/app/app.jar"]
