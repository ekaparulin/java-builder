FROM openjdk:23-jdk

# Install latest stable Maven (3.9.11 as of 2025-09)
ARG MAVEN_VERSION=3.9.11
ENV MAVEN_HOME=/opt/maven
ENV PATH=/opt/maven/bin:${PATH}

RUN microdnf update && microdnf install -y curl tar \
    && curl -fsSL https://downloads.apache.org/maven/maven-3/${MAVEN_VERSION}/binaries/apache-maven-${MAVEN_VERSION}-bin.tar.gz \
       | tar xvfz - -C /opt \
    && mv /opt/apache-maven-${MAVEN_VERSION} ${MAVEN_HOME} \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /workspace
