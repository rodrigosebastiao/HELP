# Install PostgreSQL

## Direct at Ubuntu 22

```bash
    sudo apt-get install postgresql-16
```

## Check postgres version and running status
```bash
    sudo systemctl status postgresql

    sudo -u postgres psql
    psql --version
```

## Editing - Remove Duplicated Values (Conflicting values set for option Signed-By)
```bash
    sudo rm -f /etc/apt/sources.list.d/pgdg.list
    sudo rm -f /etc/apt/trusted.gpg.d/apt.postgresql.org.gpg
```


## Uninstall Postgress if problems

```bash
    sudo apt-get remove --purge postgresql\* postgresql-common\* postgresql-client\*

    sudo apt-get remove --purge postgresql-16 postgresql-client-16 -y
    sudo apt-get autoremove -y
    sudo apt-get clean
```

## Create database for strapi

- Access database as main user postgres
    sudo -u postgres psql

    > After here Will be inside the database
- Create a new database user with a secure password
    CREATE USER strapi_db_user WITH PASSWORD 'Asder2312'; ## When inside string scape: '\Asder2312';"
- Connect to the database as the PostgreSQL admin
    CREATE DATABASE "names_database";
- Connect to databse:
    \c names_database strapi_db_user
-- Grant full schema and object privileges to application user.
-- Note: In production, prefer a dedicated schema instead of `public`.


GRANT ALL PRIVILEGES ON DATABASE names_database TO strapi_db_user;

-- Transfer schema ownership
ALTER SCHEMA public OWNER TO strapi_db_user;

-- Allow schema usage and object creation
GRANT ALL ON SCHEMA public TO strapi_db_user;

-- Grant privileges on existing tables and sequences
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO strapi_db_user;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO strapi_db_user;

-- Ensure future tables and sequences inherit the same privileges
ALTER DEFAULT PRIVILEGES IN SCHEMA public
GRANT ALL ON TABLES TO strapi_db_user;

ALTER DEFAULT PRIVILEGES IN SCHEMA public
GRANT ALL ON SEQUENCES TO strapi_db_user;


## Case of fail or conflicts REPEAT with this
sudo -u postgres dropdb --force names_database
sudo -u postgres createdb names_database
sudo -u postgres pg_restore --clean --if-exists -d names_database /home/deploy/names_database.dump

## Conflict treating 2 
DROP TABLE IF EXISTS strapi_migrations;
DROP TABLE IF EXISTS strapi_database_schema;


## Conflict treating 3 - problems in Strapi
REASSIGN OWNED BY "old_db_user" TO "new_db_user";

## Conflicts treating 4 - public and tables without a database
DROP SCHEMA public CASCADE;
CREATE SCHEMA public;
CREATE DATABASE names_database;

## Create Role
CREATE ROLE strapi_db_user WITH LOGIN PASSWORD 'Pass123';

## Grant External Connections

`sudo nano /etc/postgresql/16/main/postgresql.conf`
>Use ctrl+w to find: listen_addresses, change to:
   listen_addresses = '*'

## Change database name
ALTER DATABASE nome_antigo RENAME TO nome_novo;

## Access

`sudo nano /etc/postgresql/16/main/pg_hba.conf`
> Paste to end of file with format
>|connection database     user             ip_address             encryption|
host    all             all              0.0.0.0/0              scram-sha-256
host    all             all              ::/0                   scram-sha-256
>OR
host    all             all              0.0.0.0/0              md5
host    all             all              ::/0                   md5


## Restart Postgres
`sudo systemctl restart postgresql`

## Setting up Remote connection
`psql -h {IP_ADDRESS} -p porta -d {DATA_BASE} -U {USER_NAME}`
psql -h 163.176.202.143 -p 5432 -d names_backend -U strapi_db_user


## Check users
\du

## Check databases
\l

## User becomes owner of database
ALTER SCHEMA public OWNER TO strapi_db_user;
ALTER DATABASE "names_database" OWNER TO strapi_db_user;

## Give full permissions to User:
\c names_database
GRANT ALL ON SCHEMA public TO strapi_db_user;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO strapi_db_user;

GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO strapi_db_user;

>ALTER DEFAULT PRIVILEGES IN SCHEMA public
GRANT ALL ON TABLES TO strapi_db_user;

>ALTER DEFAULT PRIVILEGES IN SCHEMA public
GRANT ALL ON SEQUENCES TO strapi_db_user;





## Change passowrd if needed
ALTER USER postgres WITH PASSWORD 'Asder2312';

## Drop a Database
`DROP DATABASE "names_database"`;

## Drop a Table (from outside)
sudo -u postgres dropdb names_database

## Create database from outside
sudo -u postgres createdb names_database

## ✅ 1️⃣ First check whos connected
SELECT pid, datname, usename, client_addr
FROM pg_stat_activity
WHERE datname = 'names_database';

## ✅ 2️⃣ Kill active connections
SELECT pg_terminate_backend(pid)
FROM pg_stat_activity
WHERE datname = 'names_database'
AND pid <> pg_backend_pid();

## Check current user
SELECT current_user;

## 🔹 Create Backup File in Origin
pg_dump -h 127.0.0.1 -U postgres -d names_database -Fc -f names_database.dump
>OR
pg_dump -U postgres -d names_database -Fc -f names_database.dump

## 🔹 Copy Backup to new server at Destine
> scp deploy@OLD_VPS_IP_ADDRESS:~/names_database.dump .
> It will ask to connect to host and be added to list of known hosts
scp deploy@191.96.251.241:~/names_database.dump .

  File will be copied here:
    /home/USER_NAME/names_database.dump

## Dump/Restore
>v1
sudo -u postgres pg_dump -U postgres -d names_database -Fc > names_database.dump
sudo -u postgres pg_restore -U postgres -d names_database names_database.dump
>v2
sudo -u postgres pg_dump -h 127.0.0.1 -U postgres -d names_database -Fc -f names_database.dump
sudo -u postgres pg_restore -h 127.0.0.1 -U postgres -d names_database --clean --if-exists names_database.dump
>v3
sudo -u postgres pg_dump -U postgres -d names_database -F c -f names_database.dump
sudo -u postgres pg_restore --clean --if-exists --no-owner -d names_database ../names_database.dump
>v4 - All Databases and configs
sudo -u postgres pg_dumpall -U postgres -f alldb_backup.sql
sudo -u postgres psql -U postgres -f alldb_backup.sql

>v5
sudo -u postgres pg_dump -U postgres -d names_database -f names_database.sql
sudo -u postgres psql -U postgres -d names_database -f names_database.sql

>v6
sudo -u postgres pg_dump -Fc names_database -f names_database.dump
sudo -u postgres pg_restore -d names_database names_database.dump

>v7 Restore CREATING Local Machine
docker exec -i some-postgres pg_restore -U postgres -C -d postgres < "../Database Backup/Backup Postgres 01.03.2026/names_database.dump"

>v8 Restore In the VM
docker exec -i pg-docker pg_restore -U postgres -C -d names_database < names_database.dump


## Service status
sudo service postgresql status

## Is Postgres Accepting Connections?
sudo pg_isready


## Check/Test settled Password
psql -U strapi_db_user -d names_database -W

## Connect to database
\c postgres

## Check or Select database names
SELECT datname FROM pg_database;

## Check connection, database, user, port
\conninfo
