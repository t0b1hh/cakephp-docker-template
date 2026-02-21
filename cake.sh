#!/bin/bash


# runs cake cli inside docker container
docker compose run --rm app php bin/cake.php "$@"