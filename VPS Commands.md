# VPS Commands

## Connect to SSH
ssh root@193.46.198.246

## Create and allow user
		sudo adduser deploy
		sudo usermod -aG sudo deploy

## ALTER PASSWORD FOR USER
  sudo passwd deploy

## Change/Switch user 
  su - deploy
  OR
  sudo su deploy


## REDUCE DIGITAL OCEAN PASSWORD COMPLEXITY | RULES | LENGTH | MIN
  sudo nano /etc/pam.d/common-password

## SSH VPN vs Github
  ssh-keygen -t ed25519 -C "rodrigodanielss@gmail.com"
## OR
  ssh-keygen -t rsa -b 4096 -C "rodrigodanielss@gmail.com"

## SYSTEM CONFIG
  sudo
  `Needs Restart`
  sudo apt update
  sudo apt-get install build-essential
    # OR
  sudo apt-get install libglu1 ca-certificates fonts-liberation libappindicator3-1 libasound2 libatk-bridge2.0-0 libatk1.0-0 libc6 libcairo2 libcups2 libdbus-1-3 libexpat1 libfontconfig1 libgbm1 libgcc1 libglib2.0-0 libgtk-3-0 libnspr4 libnss3 libpango-1.0-0 libpangocairo-1.0-0 libstdc++6 libx11-6 libx11-xcb1 libxcb1 libxcomposite1 libxcursor1 libxdamage1 libxext6 libxfixes3 libxi6 libxrandr2 libxrender1 libxss1 libxtst6 lsb-release wget xdg-utils
    # AND MIGHT NEED (fix 'error while loading shared libraries: libnss3.so')
      sudo apt-get install libnss3-dev

  sudo apt-get install python2.7
  sudo ln -s /usr/bin/python2.7 /usr/bin/python

'## Install and Check NVM
  curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.40.4/install.sh | bash
 ' > Watch for export instructions

  See NVM doc
  sudo apt install npm
  sudo apt install git
  npm i -g pm2
    # sudo apt install nodejs

## Uninstall/Remove nodejs case conflicting
    sudo apt-get purge --auto-remove nodejs
    OR
    sudo apt-get purge nodejs

## Folder Auth
		sudo chmod -R 777 .

	Check Port | PID | PROCESS:
    sudo lsof -t -i:1337
    sudo lsof -i -P -n | grep LISTEN
    sudo netstat -tulpn | grep LISTEN
    sudo ss -tulpn | grep LISTEN
    sudo lsof -i:22 ## see a specific port such as 22 ##
    sudo nmap -sTU -O IP-address-Here

  ## Allow Port:
    sudo ufw allow 22,80,443/tcp # 22 Keeps SSH Active
    sudo ufw enable
    sudo ufw status

  ## Delete
    sudo ufw status numbered
    sudo ufw delete 2
    
    sudo ufw reload
    
  ## Kill Port:
    sudo lsof -t -iTCP:80 -sTCP:LISTEN
    sudo kill -9 {{PID}}
    sudo kill -9 $(lsof -ti:{{PORT}})

    Kill all remaining Nginx processes
      sudo pkill nginx
    Or more aggressive:
      sudo killall -9 nginx

    Now check if any processes remain:
      ps aux | grep nginx
 
  # SSH CONFIG [OS TIME | TIMEOUT]
    $ sudo nano /etc/ssh/sshd_config
    ClientAliveInterval 30
    TCPKeepAlive yes
    ClientAliveCountMax 99999
    $ service sshd restart

  SEARCH ANY PACKAGE
    sudo dpkg -l *certbot* (regex)

# Strapi BUILD low memory - no RAM limit memory
  yarn build --no-optimization
  - I also can confirm. On my 1GB Cloud VM, npm run build --no-optimization fails at 92%, while yarn build --no-optimization works.

# Fix Python
  sudo apt install python-is-python3
  alias python='python3'

# Python pip
  sudo apt install python3-pip

# Switch Ubuntu Python Version
  update-alternatives --install /usr/bin/python python /usr/bin/python3 10

# Fix for Python Translate 
  pip install googletrans==4.0.0-rc1

# Fix for pip 
  pip install --upgrade pip

  
# GET PRIVATE KEY
  cat ~/.ssh/id_rsa

# GET PUBLIC KEY
  cat /home/deploy/.ssh/id_rsa.pub
  # OR
  cat ~/.ssh/id_rsa.pub
  # OR
  cat /home/deploy/.ssh/id_ed25519.pub

# Auth Key in Case of Problems
  cat ~/.ssh/id_ed25519.pub >> ~/.ssh/authorized_keys
  

## Disable a service - Even after boot
sudo systemctl disable postgresql


## 🔹 Copy files between machines (VPS)
> It will ask to connect to host and be added to list of known hosts
> scp deploy@OLD_VPS_IP_ADDRESS:~/names_database.dump .
scp deploy@191.96.251.241:~/names_database.dump .

> With private key
scp -i D:/Meus Arquivos/Documents/Vault/oracle/ssh-key-2026-03-14.key filename.zip username@remote_server_ip:/path/to/destination


## Disk Space
df -h

## System Informations [HD, RAM, CPU]
landscape-sysinfo