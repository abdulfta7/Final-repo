FROM eclipse-temurin:17-jre-alpine

WORKDIR /app

COPY target/hello-devops-1.0-SNAPSHOT.jar app.jar

ENTRYPOINT ["java", "-jar", "/app/app.jar"]