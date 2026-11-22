ARG PHP_VERSION=8.5
FROM php:${PHP_VERSION}-apache

# PHP拡張
RUN docker-php-ext-install \
    mysqli \
    pdo_mysql

# Apacheモジュール
RUN a2enmod rewrite headers expires

# Apacheの共通設定
COPY project.conf /etc/apache2/conf-available/project.conf
RUN a2enconf project

# 起動時スクリプト
COPY entrypoint.sh /usr/local/bin/project-entrypoint
RUN chmod +x /usr/local/bin/project-entrypoint

WORKDIR /var/www/project

ENTRYPOINT ["project-entrypoint"]
