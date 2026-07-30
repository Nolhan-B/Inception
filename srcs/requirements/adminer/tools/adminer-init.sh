#!/bin/bash
mkdir -p /run/php
php-fpm7.4 -D
exec nginx -g "daemon off;"
