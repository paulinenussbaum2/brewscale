FROM maven:3.9-eclipse-temurin-25

RUN useradd --system --shell /usr/sbin/nologin brewscale

WORKDIR /brewscale

COPY ./ ./

RUN mvn package

USER brewscale

EXPOSE 3000

CMD ["java", "-jar", "target/brewscale.jar"]
