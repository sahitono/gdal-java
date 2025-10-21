FROM alpine:3.22

RUN apk add --no-cache \
      gdal=3.10.3-r2 \
      java-gdal=3.10.3-r2 \
      openjdk21-jre-headless

ENV JAVA_HOME=/usr/lib/jvm/java-21-openjdk
ENV PATH="$JAVA_HOME/bin:$PATH"
ENV GDAL_DATA=/usr/share/gdal

LABEL org.opencontainers.image.authors="Sahit sahit@barraslogi.com"