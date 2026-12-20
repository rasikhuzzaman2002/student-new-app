FROM tomcat:10.1-jdk21-openjdk-slim

LABEL maintainer="devops-team"
LABEL description="Student Registration App on Tomcat10"

RUN rm -rf /usr/local/tomcat/webapps/*

COPY target/*.war /usr/local/tomcat/webapps/student.war

EXPOSE 8080

CMD ["catalina.sh", "run"]
