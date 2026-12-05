FROM maven:3-eclipse-temurin-17-noble AS build
WORKDIR /app
COPY pom.xml ./
COPY src/ ./src/
RUN mvn --batch-mode --no-transfer-progress package

FROM tomcat:10.1-jre17-temurin-noble
COPY --from=build /app/target/*.war /usr/local/tomcat/webapps/BoleteraTicketMaster.war
