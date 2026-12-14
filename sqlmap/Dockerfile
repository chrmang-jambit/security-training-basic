FROM python:3.15-alpine3.24

ARG SQLMAP_VERSION=1.10.12

ADD https://github.com/sqlmapproject/sqlmap/archive/refs/tags/${SQLMAP_VERSION}.zip /tmp/sqlmap.zip
RUN apk add --no-cache --virtual .build unzip \
 && unzip -q /tmp/sqlmap.zip -d /opt \
 && mv /opt/sqlmap-${SQLMAP_VERSION} /sqlmap \
 && ln -s /sqlmap/sqlmap.py /usr/local/bin/sqlmap.py \
 && rm /tmp/sqlmap.zip \
 && apk del .build

WORKDIR /work
COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh
ENTRYPOINT ["/entrypoint.sh"]
