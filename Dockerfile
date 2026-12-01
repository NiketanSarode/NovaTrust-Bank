FROM tomcat:9.0-jdk17

WORKDIR /usr/local/tomcat/webapps/ROOT

# Copy web application files
COPY src/main/webapp/ .

# Create Java classes directory
RUN mkdir -p WEB-INF/classes

# Copy Java source files
COPY src/main/java/ /tmp/java-src/

# Compile Java source files
RUN find /tmp/java-src -name "*.java" > /tmp/sources.txt && \
    javac -cp "/usr/local/tomcat/lib/servlet-api.jar:WEB-INF/lib/*" \
    -d WEB-INF/classes @/tmp/sources.txt && \
    rm -rf /tmp/java-src /tmp/sources.txt

EXPOSE 8080

CMD ["catalina.sh", "run"]
