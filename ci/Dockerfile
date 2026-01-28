# syntax=docker/dockerfile:1
# Service: webhook-dispatcher
# Owner: team-messaging
FROM amazoncorretto:21.0.4-alpine3.20
LABEL org.opencontainers.image.title="webhook-dispatcher-ci"
ENV CI=true MAVEN_OPTS=-Xmx1g
WORKDIR /build
COPY . /build
RUN mkdir -p /build/reports
USER 10001
VOLUME /build/reports
ENTRYPOINT ["sh","-c","./mvnw -B verify"]
