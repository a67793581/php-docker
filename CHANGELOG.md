# Changelog

## 8.3-fpm-alpine
- 基础镜像升级到 `php:8.3-fpm-alpine`
- 扩展安装改为 `mlocati/install-php-extensions`（兼容 PHP 8.3）
- 保留扩展：pdo_mysql mysqli gd opcache mongodb pcntl redis mcrypt bz2 zip bcmath swoole
- Composer / Asia/Shanghai / www-data uid=1000 行为保持不变
