#!/usr/bin/env bash
sudo rm -rf /usr/local/php ~/.php

wget -qO- https://wordpress.org/latest.zip | bsdtar -xf-
cp wordpress/wp-config{-sample,}.php
sed -i 's/<?php/<?php\n$_SERVER["HTTP_HOST"] = $_SERVER["HTTP_X_FORWARDED_HOST"] ?? $_SERVER["HTTP_HOST"];\n($_SERVER["HTTP_X_FORWARDED_PROTO"] ?? "") === "https" \&\& $_SERVER["HTTPS"] = "on";/' wordpress/wp-config.php

sudo DEBIAN_FRONTEND=noninteractive apt-get update -qq
sudo DEBIAN_FRONTEND=noninteractive apt-get install -y -qq php-cli php-mysql mariadb-server
sudo service mariadb start
sudo mysql -e "CREATE DATABASE IF NOT EXISTS database_name_here DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci; CREATE USER IF NOT EXISTS 'username_here'@'localhost' IDENTIFIED BY 'password_here'; GRANT ALL PRIVILEGES ON database_name_here.* TO 'username_here'@'localhost';"

php -S localhost:8000 -t wordpress
