# 2026-11-18 CVE-2026-114938 대응: 패치된 Corretto 베이스로 다시 빌드
FROM amazoncorretto:17-alpine

WORKDIR /home/app

ARG JAR_FILE=build/libs/*.jar
COPY ${JAR_FILE} app.jar
EXPOSE 8000
ENTRYPOINT ["java", "-jar", "/home/app/app.jar"]
