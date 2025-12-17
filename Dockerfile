FROM php:7.4-apache
RUN docker-php-ext-install mysqli pdo pdo_mysql && apt update && apt install -y mariadb-client && rm -rf /var/lib/apt/lists/*
WORKDIR /var/www/html
COPY ./bookmedik/ /var/www/html/
RUN chown -R www-data:www-data /var/www/html
COPY schema.sql /var/www/html/schema.sql
COPY script.sh /usr/local/bin/script.sh
RUN chmod +x /usr/local/bin/script.sh
ENTRYPOINT ["/usr/local/bin/script.sh"]

