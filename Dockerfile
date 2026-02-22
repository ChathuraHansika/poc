# 1 වෙනි පියවර: Maven පාවිච්චි කරලා App එක Build කිරීම
FROM maven:3.8.4-openjdk-17-slim AS build
WORKDIR /app

# Dependency ටික කලින්ම download කරගන්න (Build එක වේගවත් කරන්න)
COPY pom.xml .
RUN mvn dependency:go-offline

# Source code එක copy කරලා jar එක build කරන්න
COPY src ./src
RUN mvn clean package -DskipTests

# 2 වෙනි පියවර: සැහැල්ලු Java runtime එකක් පාවිච්චි කරලා App එක Run කිරීම
FROM openjdk:17-jdk-slim
WORKDIR /app

# පළවෙනි පියවරෙන් හදාගත්ත .jar ෆයිල් එක විතරක් මෙතනට copy කරගන්න
COPY --from=build /app/target/*.jar app.jar

# Spring Boot default port එක open කරන්න
EXPOSE 8080

# ඇප් එක run කරන command එක
ENTRYPOINT ["java", "-jar", "app.jar"]