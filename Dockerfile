FROM gradle:8.5-jdk21 AS build
WORKDIR /app
# Copiamos los archivos de configuración para cache de dependencias
COPY build.gradle settings.gradle gradlew /app/
COPY gradle /app/gradle
RUN chmod +x ./gradlew
# Descargamos dependencias (sin compilar todavía)
RUN ./gradlew dependencies --no-daemon
# Ahora sí copiamos el código fuente
COPY src /app/src
# Construimos el JAR
RUN ./gradlew bootJar --no-daemon
# Imagen final
FROM eclipse-temurin:21-jdk
WORKDIR /app
COPY --from=build /app/build/libs/*.jar app.jar
EXPOSE 8080
ENTRYPOINT ["java", "-jar", "app.jar"]