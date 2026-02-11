#!/bin/sh
clear
./mvnw clean
./mvnw spring-javaformat:apply
rm -rf ~/.m2/repository/io/spring/initializr
./mvnw package -DskipTests
docker build --no-cache -t initializr-offline .
./mvnw dependency:go-offline
./mvnw help:effective-settings
./mvnw help:effective-pom
docker rm -f initializr
docker run -d -p 10000:8080  --name initializr initializr-offline
