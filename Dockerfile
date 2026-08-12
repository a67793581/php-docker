ARG PHP_VERSION="php:8.3-fpm-alpine"
FROM ${PHP_VERSION}
LABEL maintainer="carlo 28447402@qq.com"

ARG TZ="Asia/Shanghai"
# 空格分隔，交给 install-php-extensions
ARG PHP_EXTENSIONS="pdo_mysql mysqli gd opcache mongodb pcntl redis mcrypt bz2 zip bcmath swoole"
ARG CONTAINER_PACKAGE_URL="mirrors.aliyun.com"

RUN if [ -n "$CONTAINER_PACKAGE_URL" ]; then \
      sed -i "s/dl-cdn.alpinelinux.org/${CONTAINER_PACKAGE_URL}/g" /etc/apk/repositories; \
    fi \
 && apk add --no-cache \
      openssh-client \
      tzdata \
      shadow \
      curl \
      gnu-libiconv \
      libstdc++ \
 && cp "/usr/share/zoneinfo/${TZ}" /etc/localtime \
 && echo "${TZ}" > /etc/timezone \
 && usermod -u 1000 www-data \
 && groupmod -g 1000 www-data

# Fix: https://github.com/docker-library/php/issues/240
ENV LD_PRELOAD=/usr/lib/preloadable_libiconv.so

# 使用仓库内维护的扩展安装器（避免构建时拉 GitHub 超时；旧 *.tgz 无法在 PHP 8.3 编译）
COPY extensions/install-php-extensions /usr/local/bin/
RUN chmod uga+x /usr/local/bin/install-php-extensions \
 && install-php-extensions ${PHP_EXTENSIONS}

# Composer
RUN curl -fsSL -o /usr/bin/composer https://mirrors.aliyun.com/composer/composer.phar \
 && chmod +x /usr/bin/composer
ENV COMPOSER_HOME=/tmp/composer

WORKDIR /www
