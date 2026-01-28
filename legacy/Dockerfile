# syntax=docker/dockerfile:1
# Service: webhook-dispatcher
# Owner: team-messaging
FROM eclipse-temurin:11-jre
LABEL org.opencontainers.image.title="webhook-dispatcher"
ENV JAVA_OPTS="-Xms256m -Xmx512m"
WORKDIR /opt/app
COPY target/webhook-dispatcher.jar /opt/app/webhook-dispatcher.jar
RUN useradd --system app && chown -R app /opt/app
USER app
EXPOSE 8080
ENTRYPOINT ["sh","-c","java $JAVA_OPTS -jar /opt/app/webhook-dispatcher.jar"]
