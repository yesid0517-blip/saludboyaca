# ETAPA 1: Compilación
FROM maven:3-eclipse-temurin-17 AS build
WORKDIR /app
COPY pom.xml .
RUN mvn dependency:go-offline -B
COPY src ./src
RUN mvn clean package -DskipTests

# ETAPA 2: Ejecución — Tomcat 10 para Jakarta EE 9+
FROM tomcat:10.1-jdk17-temurin
RUN rm -rf /usr/local/tomcat/webapps/*
COPY --from=build /app/target/saludboyaca.war /usr/local/tomcat/webapps/ROOT.war
EXPOSE 8080
ENV DB_URL="jdbc:mysql://trolley.proxy.rlwy.net:39129/railway?useSSL=false&serverTimezone=UTC"
ENV DB_USER="root"
ENV DB_PASS="RpFqxUUheSiIZjmszHNSHIgzTmgQXgNb"
ENV EMAIL_PASS="ulmn rqrl qukw zcgt"
CMD ["catalina.sh", "run"]