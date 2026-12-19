FROM eclipse-temurin:17-jdk-alpine AS build
WORKDIR /app
COPY quizpulse.tar.gz .
RUN tar -xzf quizpulse.tar.gz && mkdir -p out && find src -name "*.java" > sources.txt && javac -encoding UTF-8 -d out @sources.txt && rm sources.txt

FROM eclipse-temurin:17-jre-alpine
WORKDIR /app
COPY --from=build /app/out ./out
COPY --from=build /app/web ./web
RUN mkdir -p data
ENV PORT=8080
EXPOSE 8080
CMD ["java", "-cp", "out", "com.quizapp.Main"]
