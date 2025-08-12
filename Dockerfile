FROM nextcloud:31.0.7

RUN apt-get update && apt-get install -y \
    libcurl4-openssl-dev pkg-config unzip curl \
    && rm -rf /var/lib/apt/lists/*

# Télécharger et extraire le .so depuis l’archive
RUN curl -L -o /tmp/apm-agent-php.tar https://github.com/elastic/apm-agent-php/releases/download/v1.15.1/apm-agent-php-linux-x86-64.tar \
    && mkdir /tmp/apm \
    && tar -xf /tmp/apm-agent-php.tar -C /tmp/apm \
    && find /tmp/apm -name elastic_apm.so -exec cp {} /usr/local/lib/php/extensions/no-debug-non-zts-*/elastic_apm.so \; \
    && echo "extension=elastic_apm.so" > /usr/local/etc/php/conf.d/elastic-apm.ini \
    && rm -rf /tmp/*

ENV ELASTIC_APM_SERVICE_NAME=omni356 \
    ELASTIC_APM_SERVER_URL=http://fleet01.heritage.africa:8200 \
    ELASTIC_APM_ENVIRONMENT=production \
    ELASTIC_APM_LOG_LEVEL=INFO

CMD ["apache2-foreground"]
