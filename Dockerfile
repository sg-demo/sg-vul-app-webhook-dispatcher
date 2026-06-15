# Service: webhook-dispatcher
# Owner: team-messaging
ARG BUILD_DATE
# Image: registry.sg-vul-app.example/webhook-dispatcher
FROM amazoncorretto:21.0.5-al2023 AS build
WORKDIR /src
COPY . .
RUN ./mvnw -B -q -DskipTests package
FROM amazoncorretto:21.0.5-al2023
WORKDIR /opt/app
COPY --from=build /src/target/webhook-dispatcher.jar /opt/app/webhook-dispatcher.jar
USER 10001
EXPOSE 8080
ENTRYPOINT ["java","-jar","/opt/app/webhook-dispatcher.jar"]
