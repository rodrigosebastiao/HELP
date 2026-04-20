# Directus

## Dos and Don'ts

- Cannot use postGIS with ARM64 platforms
- Delete folder /data/database when changing to postgres in localhost
- In production override database volume from - ./data/database:/var/lib/postgresql/data to # - db_test_volume:/var/lib/postgresql/data
- Do not forget to change domain PORT to 8055
- Disable in production REFRESH_TOKEN_COOKIE_DOMAIN, SESSION_COOKIE_DOMAIN
- Generate Frontend Client, Server tokens DIRECTUS_SERVER_TOKEN, DIRECTUS_ADMIN_TOKEN

## Apply Template

npx directus-template-cli@latest apply

## Directus Init Template (PostGIS) - Using Frontend PNPM + Nextjs Error: Cannot find module 'styled-jsx/package.json'

Create or edit file:
<!-- ./npmrc -->
```bash
shamefully-hoist=true
node-linker=hoisted
```

```bash
# --- reinstall ---
rm -rf node_modules && pnpm install && pnpm dev
```

## Snapshot - Database Transfer / Migration

- Snashop volume must be created at directus service in docker
- Clean the database dropping if it fails:

Generate in LOCALHOST:

```bash
sudo docker exec -it directus-cms-i18n-starter-directus-1 npx directus schema snapshot ./snapshots/version-1.yaml
```

> Drop in Production

```bash
sudo docker exec -it newsapp-server-jjokyl-database-1 psql -U directus -c "DROP SCHEMA public CASCADE; CREATE SCHEMA public;"
```

After sent to VM/VPS with scp or FPT COPY and APPLY:

```bash
sudo docker cp ./version-1.yaml newsapp-server-jjokyl-directus-1:/directus/version-1.yaml

# In Production
sudo docker exec -it newsapp-server-jjokyl-directus-1 npx directus schema apply /directus/version-1.yaml
```

## Apply via PSQL

```bash
cat news_directus_adminer.sql | sudo docker exec -i newsapp-server-jjokyl-database-1 psql -U directus -d directus
```

## May need force change PASSWORD in PRODUCTION

```bash
# Then again Bootstrap
sudo docker exec -it newsapp-server-jjokyl-directus-1 npx directus bootstrap
```

```bash
> Troubleshoot login with
sudo docker exec -it newsapp-server-jjokyl-directus-1 npx directus users passwd --email admin@example.com --password d1r3ctu5
```

## Redis fix

`WARNING Memory overcommit must be enabled! Without it, a background save or replication may fail under low memory condition. Being disabled, it can also cause failures without low memory condition, see https://github.com/jemalloc/jemalloc/issues/1328. To fix this issue add 'vm.overcommit_memory = 1' to /etc/sysctl.conf and then reboot or run the command 'sysctl vm.overcommit_memory=1' for this to take effect.`

```bash
vm.overcommit_memory = 1
ubuntu@instance-20260314-0310:~$ echo 'vm.overcommit_memory = 1' | sudo tee -a /etc/sysctl.conf
vm.overcommit_memory = 1
ubuntu@instance-20260314-0310:~$ sudo docker exec -it newsapp-server-jjokyl-cache-1 redis-cli flushall
```

## Folder authorization

> Main folder
sudo chown -R 1000:1000 /etc/dokploy/compose
sudo chmod -R 777 /etc/dokploy/compose
----
> By Container
sudo docker exec -u root newsapp-server-jjokyl-directus-1 chown -R node:node /directus/database /directus/extensions /directus/uploads

## Fix Collection permission problems in production

Ex: [FORBIDDEN] You don't have permission to access this.
![1776683495449](image/Directus/1776683495449.png)

> Go to Settings  > Access Policies
Add the collection to Editor Roles to Users like 'Administrator' and or 'Content Manage' if not fixed Add Users to Roles, and the Collection to it

## Fix VPS local UPLOAD problems in production

Ex: Service Unavailable [SERVICE_UNAVAILABLE] Service "files" is unavailable. Couldn't save file f4ae2f9e-dd9e-42f5-99e8-ded0648e465c.jpg.

```bash
docker exec -u root newsapp-server-jjokyl-directus-1 chown -R node:node /directus/database /directus/extensions /directus/uploads
```
