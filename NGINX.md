# INSTALL NGINX #For reinstall
sudo apt install curl gnupg2 ca-certificates lsb-release ubuntu-keyring
sudo apt install nginx

## REMOVE A SYMLINK
  sudo rm /etc/fullpath/link_name


## Let's Encrypt (Certbot) help -> https://certbot.eff.org/lets-encrypt/ubuntufocal-nginx

`Remove beferore install - make cleanup`
  sudo apt-get purge certbot
>OR
  sudo certbot delete
>OR
  sudo snap remove certbot

## Install Certbot
  sudo snap install --classic certbot
    > BACKEND ONLY
      sudo certbot --nginx -d api.descobrirnomes.com.br

    > OR FRONT + BACK:
      sudo certbot --nginx -d descobrirnomes.com.br -d www.descobrirnomes.com.br
    > OR JUST BACKEND
      sudo certbot --nginx -d api.descobrirnomes.com.br
    > MULTIPLE BACKENDS
      sudo certbot --nginx -d api.descobrirnomes.com.br -d api.listadeacoes.com.br

## Remove nginx / Uninstall nginx
sudo apt remove nginx nginx-common nginx-core -y

  

## CERTBOT Validations

- HTTPS Test
    curl -I https://api.listadeacoes.com.br/
- Certification exist in server
    sudo ls -l /etc/letsencrypt/live/api.listadeacoes.com.br/
- NGINX is serving domain
  grep -R "api.listadeacoes.com.br" -n /etc/nginx
- Test intern backend
  curl -I http://127.0.0.1:1338/
  
  sudo systemctl reload nginx
  sudo service nginx start

## Test NGINX
  service nginx configtest
  sudo nginx -t

## Restart if modified or needed
  sudo service nginx restart

## Check Available server_name

sudo nginx -T | grep server_name -n

## Check Errors
  journalctl -xe


## Test Automatic RENEW CertBot
    sudo certbot renew --dry-run


## STRAPI
  Should remove default sites-enabled (REMOVE default FROM sites-enabled, if need copy from sites-available)
  sudo rm /etc/nginx/sites-enabled/default

## STEP 1 Strapi server
  sudo nano /etc/nginx/conf.d/upstream.conf

  upstream strapi {
      server 127.0.0.1:1337;
  }

## Step 2 - Strapi Redirect HTTP to HTTPS
  sudo nano /etc/nginx/sites-available/strapi.conf

  server {
      # Listen HTTP
      listen 80;
      listen [::]:80;
      server_name api.descobrirnomes.com.br;

      # Redirect HTTP to HTTPS
      return 301 https://$host$request_uri;
  }

  server {
      # Listen HTTPS
      listen 443 ssl;
      listen [::]:443;
      server_name api.descobrirnomes.com.br;

      # SSL config
      # ssl_certificate /etc/letsencrypt/live/certificate/file;
      # ssl_certificate_key /etc/letsencrypt/live/certificate/key;

      ssl_certificate /etc/letsencrypt/live/api.descobrirnomes.com.br/fullchain.pem;
      ssl_certificate_key /etc/letsencrypt/live/api.descobrirnomes.com.br/privkey.pem;


      # Proxy Config
      location / {
          proxy_pass http://strapi;
          proxy_http_version 1.1;
          proxy_set_header X-Forwarded-Host $host;
          proxy_set_header X-Forwarded-Server $host;
          proxy_set_header X-Real-IP $remote_addr;
          proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
          proxy_set_header X-Forwarded-Proto $scheme;
          proxy_set_header Host $http_host;
          proxy_set_header Upgrade $http_upgrade;
          proxy_set_header Connection "Upgrade";
          proxy_pass_request_headers on;
      }
  }

# SYMLINK / Activation / Create
    sudo ln -s /etc/nginx/sites-available/strapi.conf /etc/nginx/sites-enabled

# Remove default conf to avoid conflict
sudo rm /etc/nginx/sites-enabled/default






# FRONTEND SERVER OPTIONAL STEPS
  $ sudo nano /etc/nginx/sites-available/descobrirnomes.com.br
  >OR if use using default
  $ sudo nano /etc/nginx/sites-available/default

    # NEXTJS
    server {
        listen 80;
        server_name descobrirnomes.com.br www.descobrirnomes.com.br;
        location / {
            proxy_pass http://localhost:3000;
            proxy_http_version 1.1;
            proxy_set_header Upgrade $http_upgrade;
            proxy_set_header Connection 'upgrade';
            proxy_set_header Host $host;
            proxy_cache_bypass $http_upgrade;
        }
    }

  > ADD SYMBOL LINK FOR FRONTEND
  $ sudo ln -s /etc/nginx/sites-enabled/descobrirnomes.com.br /etc/nginx/sites-enabled/

# Remove apache
  sudo systemctl stop apache2
  sudo apt-get purge apache2 apache2-utils apache2-bin apache2.2-common
  sudo apt-get autoremove

# Sample Test ONLY

 root /var/www/html;

  # Add index.php to the list if you are using PHP
  index index.html index.htm index.nginx-debian.html;

  server_name descobrirnomes.com.br www.descobrirnomes.com.br;

  location / {
      # First attempt to serve request as file, then
      # as directory, then fall back to displaying a 404.
      proxy_pass http://localhost:3000;
      proxy_http_version 1.1;
      proxy_set_header Upgrade $http_upgrade;
      proxy_set_header Connection 'upgrade';
      proxy_set_header Host $host;
      proxy_cache_bypass $http_upgrade;
  }


server {
        listen 80;
        server_name descobrirnomes.com.br www.descobrirnomes.com.br;
        location / {
            proxy_pass http://localhost:3000;
            proxy_http_version 1.1;
            proxy_set_header Upgrade $http_upgrade;
            proxy_set_header Connection 'upgrade';
            proxy_set_header Host $host;
            proxy_cache_bypass $http_upgrade;
        }
  }