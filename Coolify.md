# Coolify Help

## Postgres Original "Custom Import Command"
>Use sufix to override: --no-owner --no-privileges --clean --if-exists
 OR
>Use sufix to override: --no-owner --no-privileges --clean --if-exists -F c /tmp/names_database.dump
original command: pg_restore -U $POSTGRES_USER -d ${POSTGRES_DB:-${POSTGRES_USER:-postgres}}

## Postgres+Coolify Bug - Must ALTER PASSWORD
> Change password with ALTER USER, because the panel keeps a wrong passwrod