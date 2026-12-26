FROM amazoncorretto:17-alpine AS build

WORKDIR /workspace
COPY build.gradle settings.gradle gradlew ./
COPY gradle/wrapper/ gradle/wrapper/
COPY src/main/ src/main/
RUN sh ./gradlew --no-daemon bootJar

# 2026-11-18 CVE-2026-114938 대응: 패치된 Corretto 베이스로 다시 빌드
FROM amazoncorretto:17-alpine

WORKDIR /home/app
COPY --from=build /workspace/build/libs/*.jar /home/app/app.jar
USER 65532:65532
EXPOSE 8000
ENTRYPOINT ["java", "-jar", "/home/app/app.jar"]
