FROM tomcat:9.0-jdk8-temurin

RUN apt-get update && \
    apt-get install -y ant curl && \
    rm -rf /var/lib/apt/lists/*

WORKDIR /app

COPY . .

# Download MySQL Connector/J
RUN mkdir -p web/WEB-INF/lib && \
    curl -L -o web/WEB-INF/lib/mysql-connector-j.jar \
    https://repo1.maven.org/maven2/com/mysql/mysql-connector-j/8.4.0/mysql-connector-j-8.4.0.jar

# Download NetBeans CopyLibs task required by the Ant build
RUN mkdir -p /opt/netbeans-copylibs && \
    curl -L -o /opt/netbeans-copylibs/org-netbeans-modules-java-j2seproject-copylibstask.jar \
    https://sourceforge.net/projects/ainalyzer/files/lib/CopyLibs/org-netbeans-modules-java-j2seproject-copylibstask.jar/download

# Build the WAR
RUN ant \
    -Dlibs.CopyLibs.classpath=/opt/netbeans-copylibs/org-netbeans-modules-java-j2seproject-copylibstask.jar \
    -Dlibs.MySQLDriver.classpath=web/WEB-INF/lib/mysql-connector-j.jar \
    -Dj2ee.server.home=/usr/local/tomcat \
    dist

# Deploy WAR to Tomcat
RUN cp dist/Skyline.war /usr/local/tomcat/webapps/ROOT.war

RUN rm -rf /usr/local/tomcat/webapps/ROOT

EXPOSE 10000

CMD ["sh", "-c", "sed -i 's/port=\"8080\"/port=\"10000\"/' /usr/local/tomcat/conf/server.xml && catalina.sh run"]
