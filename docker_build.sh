#!/bin/bash
set -e

echo "---------------------------------"
echo "-> creating CakePHP project..."
echo "   if not existing"
echo "---------------------------------"
if [ ! -d "my_app" ]; then

    # we can ignore platform reqs for installation
    # as container will have them lateron
    docker run --rm -v $(pwd):/app composer create-project \
      --prefer-dist --ignore-platform-reqs \
      cakephp/app:~5.3 my_app

else
    echo "-> ./my_app already exists, skipping create-project"
fi

echo "---------------------------------"
echo "-> building container..."
echo "---------------------------------"
docker compose build

echo "---------------------------------"
echo "-> installing composer dependencies..."
echo "---------------------------------"
docker compose run --rm app composer install --no-interaction --ignore-platform-reqs

echo "---------------------------------"
echo "-> setting folders and permissions..."
echo "   may ask for your password to do chmod"
echo "---------------------------------"
docker compose run --rm app bash \
   -c "mkdir -p tmp/cache/models tmp/cache/persistent \
   tmp/cache/views tmp/sessions tmp/tests logs \
   && chmod -R 777 tmp logs"

echo "---------------------------------"
echo "-> copy config +.env file"
echo "   if not existing"
echo "---------------------------------"
[ ! -f my_app/config/app_local.php ] && cp my_app/config/app_local.example.php my_app/config/app_local.php
[ ! -f my_app/config/.env ] && cp my_app/config/.env.example my_app/config/.env



echo ""
echo ""
echo "---------------------------------"
echo "-> generating security salt..."
echo "-> Please copy the salt into my_app/config/.env or .env as APP_DEFAULT_SALT=...."
echo "---------------------------------"
SALT=$(docker compose run --rm app php -r "echo bin2hex(random_bytes(32));")
echo "Generated salt: $SALT"


echo ""
echo ""
echo "---------------------------------"
echo "-> please add this line to my_app/config/app_local.php"
echo "   needed due ot Cross Site Request Forgery (CSRF) Protection Middleware"
echo "---------------------------------"
echo "\
    'Session' => [ \n\
        'defaults' => 'php',\n\
    ],\n\
    "
