#!/usr/bin/env bash

cat << 'EOF'
════════════════════════════════════════════════════════════════════
                    GHOST DOCKER HELP & COMMANDS
════════════════════════════════════════════════════════════════════
  
CONFIG:
  sudo usermod -aG docker $USER     # Add docker user group to avoid sudo everytime
  newgrp docker                     # Log out log in back

COMMON COMMANDS:
  sudo docker start pg-docker       # Start existing container
  docker compose ps                 # Check service status
  docker compose down               # Stop all services
  docker compose build --no-cache   # Build git project
  docker compose -f docker-compose.yml build --no-cache # build with file and no cache
  docker compose up -d              # Start all services
  docker compose up -d name1 name2  # Start specifict service
  docker compose up --force-recreate  # Force start
  docker docker compose stop        # Stops but keep the container
  docker stop pg-docker             # Stop named container
  docker rm docker-stocks-backend-1 # Stop specific
  docker ps -a                      # List All containers
  docker rm -f $(docker ps -aq)        # Remove All containers
  docker compose --env-file ./.env.dev up # Change env file

  docker compose restart ghost      # Restart Ghost container
  sudo docker rm -f pg-docker       # Remove/delete container by name
  >logs
  docker logs name1                 # Simple logs of project
  docker logs -f name1              # Simple logs of project
  docker compose logs -f ghost      # View real-time / active listening for task
  docker compose logs -f            # Real time for compose
  docker compose logs stocks-backend | head -n 50 # begeninf of log
  docker logs stocks-backend | less # fewer logs
  docker logs stocks-backend > log.txt # transfer logs to file
  docker logs --tail 100 stocks-backend # last 100
  >status
  docker ps -a | grep nextjs-standalone
  docker compose down -v --rmi all --remove-orphans # Clean current folder container + image + volume
  docker volume prune -f
  docker system prune -a -f --volumes


TROUBLESHOOTING:
  docker compose config # Validate or test the .yml
  docker compose exec strapi-test sh # Access strapi container shell
  docker exec -it strapi-test sh    # Access strapi container shell
  docker compose logs --tail=100    # View last 100 log lines
  docker stats                      # Monitor resource usage
  docker system prune -af --volumes # Periodically clean up volumes

    # Sequence of clean up:
      sudo docker system prune -a
      sudo docker builder prune -a
      sudo docker image prune -a

  systemctl is-enabled docker       # Check if active after restart
  sudo systemctl enable docker      # Enable active after restart

  > Quick restart in 2nd terminal
  docker compose restart nextjs-standalone

  NODE_ENV=production docker compose up -d # Production simple
  docker build --build-arg NODE_ENV=production -f Dockerfile.prod . # Production
  docker build --build-arg NODE_ENV=production -t mystrapiapp:latest -f Dockerfile.prod . # Production with container name
  NODE_ENV=production docker compose up --build # Select to Compose for production or development

DATABASE ACCESS:
  docker exec -it postgres17 psql -U strapi_db_user -d strapi

  docker exec -it pg-docker psql -U [database_user] [COMMAND] # exceute any database command after
  
  # Use the DATABASE_ROOT_PASSWORD from your .env file
  docker compose exec mysql mysql -u root -p

  # Access/connect postgres database
  docker exec -it postgres17 psql -U postgres

  # Restore with priveleges
  > clean, create and force
  docker exec -i postgres17 pg_restore -U strapi_db_user -C --clean --if-exists --no-owner --no-privileges -d postgres < "./names_database.dump"
  > Restore with docker inside VM
  docker exec -i postgres17 pg_restore -U strapi_db_user -d names_database < names_database.dump
  > All Privileges
  docker exec -it postgres17 psql -U strapi_db_user -c "GRANT ALL PRIVILEGES ON DATABASE names_database TO strapi_db_user;" # Permissions

  > Change owner
  docker exec -it postgres17 psql -U postgres -c "ALTER DATABASE names_database OWNER TO strapi_db_user;"
  
  # Restore database
  ## Drop/Create/Restore Dump at Once
  docker exec -i postgres17 psql -U strapi_db_user -d postgres -c "DROP DATABASE IF EXISTS names_database;" && \
  docker exec -i postgres17 psql -U strapi_db_user -d postgres -c "CREATE DATABASE names_database;" && \
  docker exec -i postgres17 pg_restore -U strapi_db_user -d names_database --no-owner < names_database.dump

  > 1º Copy the db inside docker cotainer
  sudo docker cp names_database.dump container_name:/names_database.dump
  > 2º If database exists
  sudo docker exec -it postgres17 pg_restore -U strapi_db_user -d names_database /names_database.dump
  > OR
  sudo docker exec -it postgres17 psql -U strapi_db_user -d postgres -c "CREATE DATABASE names_database" # 2º If database not exists

- DIRESCTUS IMPORT CONTAINER
cat news_directus_adminer.sql | sudo docker exec -i newsapp-server-uq4oll-database-1 psql -U directus -d directus


DOCKER DUMP (IF NEEDED):
> backup inside docker
sudo docker exec postgres17 pg_dump -U strapi_db_user -d names_database -F c --no-owner --no-privileges -f /tmp/names_database.dump
> erase before create
pg_restore -U postgres -d names_database --no-owner --no-privileges --clean --if-exists -F c /tmp/names_database.dump
> copy from inside docker container to outside
sudo docker cp postgres17:/tmp/names_database.dump ~/names_database.dump



UPGRADES:
  docker pull                       # Pull latest updates
  docker compose pull               # Get latest container images
  docker compose up -d              # Upgrade to the latest version

ACCES SYSTEM FOLDER SSH:
sudo docker exec -it names-backend ls /etc/nginx
OR
sudo docker exec -it names-backend sh             # Container name is mandatory
OR
sudo docker exec -it names-backend bash

NETWORK:
  docker network create web-apps                        # Create netowork
  docker inspect postgres17 | grep NetworkMode          # Which network for image
  docker network ls                                     # All networks
  docker network rm $(docker network ls -q)             # Remove all netowkrs
  sudo docker network rm -f $(docker network ls -q)     # Remove forced
  docker network inspect dokploy-network                # Show details
  docker network prune -f                               # Remove unused netowkrs
  sudo docker service rm $(sudo docker service ls -q)   # Stronger Removal for swarm persistent
  docker ps --format "table {{.Names}}\t{{.Networks}}"  # Cotainer + Network
  docker network connect web-apps postgres17            # Connect to network
  ping postgres17 #test                                 # Test
  sudo docker network disconnect -f coolify strapi-pfy5h7ll7v3lkz2qyse7sjhg-213311640451 # Disconnect


COPY FILES FROM LOCALHOST INTO DOCKER REMOTE
cat ./uploads | ssh -i "D:/Meus Arquivos/Documents/Vault/oracle/ssh-key-2026-03-14.key" ubuntu@147.15.49.31 "docker exec -i newsapp-server-uq4oll-directus-1 sh -c 'cat > /directus/uploads'"
scp -i "D:/Meus Arquivos/Documents/Vault/oracle/ssh-key-2026-03-14.key" -r "./uploads/" ubuntu@147.15.49.31:/home/ubuntu/directus/uploads

FREE SPACE
docker system prune -af --volumes

> Periodically Using crontab
crontab -e
```
```
0 3 * * * docker system prune -af --volumes

> Only last 2 for swarm
docker swarm update --task-history-limit=2


SWARM
  sudo docker swarm leave --force       # Clean persistent swarm
  sudo docker network rm dokploy-network 2>/dev/null 