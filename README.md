# cakePHP Docker

## @Todo
- `./my_app` in project vs. `./app` inside container
- WIP cleanup documentation
- options to auto-add stuff like User + Auth


## Structure

```
./
├── Dockerfile
├── docker-compose.yml
├── docker_build.sh    # once: ./docker_build.sh
├── docker_start.sh    # daily: ./docker_start.sh
├── docker_stop.sh     # daily: ./docker_stop.sh
└── my_app/            # will be created by docker_build.sh
```

## Install

### 1) give executable rights for shell scripts:
`chmod +x * ./*.sh`

### 2) edit docker-compose.yml

- db container:
  - define database-name/user/password
- app container:
  - set database-url accordingly




### 3) first install & build
Run once. Installs cakePhp, builds containers, prepares configs etc.

`./docker_build.sh`


Then continue with:

## start container

`./docker_start.sh`

or

`docker compose up`

## stop container:

`./docker_stop.sh`

or

`docker compose down`


## working with cakePhp cli

use our shortcut:
`./cake.sh <command>`

example:
`./cake.sh bake all User`

### full command syntax

```
# syntax
docker compose run --rm app php bin/cake.php <command>

# examples
docker compose run --rm app php bin/cake.php bake --help
docker compose run --rm app php bin/cake.php bake all User
docker compose run --rm app php bin/cake.php migrations create CreateUsers
docker compose run --rm app php bin/cake.php migrations migrate
```

### or create an alias

you may want to create an alias in your local  `~/.zshrc` oder `~/.bashrc`:
```sh
alias cake="docker compose run --rm app php bin/cake.php"
```

Then use:
```
cake migrations create createUsers
cake migrations migrate
cake bake all User
cake routes
```



## DB-Daten komplett löschen

> [!WARNING]
> Careful here!

`docker compose down -v`





## Cake Workflow

### 1 create migration for new entity type
`./cake.sh migrations create createUsers`

### 2 Adjust migration file, e.g.:
```php
public function change(): void
{
    $table = $this->table('users');
    $table->addColumn('name', 'string', ['limit' => 255])
          ->addColumn('email', 'string', ['limit' => 255])
          ->addColumn('password', 'string', ['limit' => 255])
          ->addColumn('created', 'datetime')
          ->addColumn('modified', 'datetime')
          ->create();
}
```

### 3 execute migration

`./cake.sh migrations migrate``

### 4 bake 🍰

`./cake.sh bake all Users`



