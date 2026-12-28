# Java with Maven and Gradle.
FROM eclipse-temurin:25-jdk@sha256:a3004be8af9de358fb952d3535a3c3475d16d32430b9dff29f91a6fb8f9c8677 AS jdk
FROM maven:3-eclipse-temurin-25@sha256:76d19431f9ac48f100fc7b0ba10590c643816dfbe302edc8edeca954c4772cbd AS maven
FROM gradle:9-jdk25@sha256:252142bf1c383d09281569bafad41e4cd4e5bb1e08f275fe3e735adb761e20e4 AS gradle

FROM straddle-base
COPY --from=jdk /opt/java/openjdk /opt/java
COPY --from=maven /usr/share/maven /opt/maven
COPY --from=gradle /opt/gradle /opt/gradle
RUN ln -s /opt/java/bin/* /opt/maven/bin/mvn /opt/gradle/bin/gradle /usr/local/bin/
ENV JAVA_HOME=/opt/java
