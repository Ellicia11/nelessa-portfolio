FROM php:8.3-apache
RUN apt-get update \
    && apt-get install -y --no-install-recommends ca-certificates \
    && docker-php-ext-install pdo_mysql \
    && rm -rf /var/lib/apt/lists/*
WORKDIR /var/www/html
COPY . /var/www/html/
RUN mkdir -p /var/www/html/uploads \
    && chown -R www-data:www-data /var/www/html/uploads \
    && a2enmod rewrite
EXPOSE 10000
CMD ["bash", "-lc", "PORT=${PORT:-10000}; sed -i 's/Listen 80/Listen '"$PORT"'/' /etc/apache2/ports.conf; sed -i 's/<VirtualHost \*:80>/<VirtualHost *:'"$PORT"'>/' /etc/apache2/sites-available/000-default.conf; exec apache2-foreground"]
