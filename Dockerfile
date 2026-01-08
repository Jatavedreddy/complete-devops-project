FROM openjdk:11-jre-slim
WORKDIR /app
COPY calculator.jar .
CMD ["java", "-jar", "calculator.jar"]
