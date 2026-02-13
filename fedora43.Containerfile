FROM fedora:43


RUN --mount=type=cache,target=/var/cache/dnf \
    dnf -y install --refresh \
        --setopt=install_weak_deps=False \
        --setopt=fastestmirror=True \
        --setopt=max_parallel_downloads=20 \
        --setopt=tsflags=nodocs \
        gdal-libs gdal-java \
        java-21-openjdk-headless \
    && dnf clean all

ENV JAVA_HOME=/usr/lib/jvm/java-21-openjdk
ENV PATH="$JAVA_HOME/bin:$PATH"
ENV JAVA_TOOL_OPTIONS="-Djava.library.path=/usr/lib/java/gdal ${JAVA_TOOL_OPTIONS}"
ENV LD_LIBRARY_PATH=/usr/lib/java/gdal:/usr/lib64
ENV GDAL_DATA=/usr/share/gdal PROJ_LIB=/usr/share/proj


LABEL org.opencontainers.image.authors="Sahit sahit@barraslogi.com"