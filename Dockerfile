FROM tomcat:9.0.88-jdk11-temurin
COPY target/hello.war /usr/local/tomcat/webapps/hello.war
EXPOSE 8080
