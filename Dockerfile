FROM apache/airflow:2.11.0

USER root
RUN apt-get update \
    && apt-get install -y --no-install-recommends default-jdk \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

# Symlink path — portable across amd64 and arm64 (Apple Silicon)
ENV JAVA_HOME=/usr/lib/jvm/default-java
RUN pip install apache-airflow-providers-apache-spark==5 pyspark==3.5.3
RUN airflow db init
USER airflow