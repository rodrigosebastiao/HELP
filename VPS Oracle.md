# Oracle VM

## Initial Configuration for IPv6

- Go to Oracle Network
- Create VNIC with WIZARD
- Enable IPv6 in this VCN
- Enable 'IPv6 prefixes'
- Configure public subnet > '+ Another IP address type' > Choose 'Oracle allocated IPv6 prefix' > Insert Hexa 00 for 'Oracle allocated GUA'
- Then create VNIC

## Open the 50-cloud-init.yaml (or similar name). Add the line dhcp6: true exactly as below

>sudo nano /etc/netplan/50-cloud-init.yaml

YAML
network:
    version: 2
    ethernets:
        enp0s6:
            dhcp4: true
            dhcp6: true  # <---ADD THIS LINE
            set-name: enp0s6

> Save the edited file and apply...
sudo netplan apply

## Test the configured IPv6

> Check and find IPv6
ip -6 addr show enp0s6
> also ping response
ping6 -c 4 google.com

## Allow ports in Panel (Mandatory 1)

Network > Virtual Cloud Networks > Click VNC > Security
> Change Both (I think):
    security list for private subnet-VCN IPv6
    Default Security List for VCN IPv6

Add Ingress Rules:
CIDR: 10.0.0.0/24
IP Protocol: TCP/IP
Ports: 22,80,443,1337,3000-3010

✅ 1️⃣ Script simples rodando em loop (CPU leve)
Esse método gera um pequeno uso de CPU constantemente.

while true
do
  echo "keep-alive $(date)" > /dev/null
  sleep 300
done

Isto:

- roda a cada 5 minutos
- usa CPU mínima
- evita que a VM fique 100% ociosa.

>Você pode rodar com:
nohup bash keepalive.sh &

✅ 2️⃣ Ping periódico para gerar tráfego de rede

Outro método é gerar tráfego de rede.
Exemplo:

while true
do
  ping -c 3 google.com
  sleep 300
done

✅ 3️⃣ Usar cron (mais elegante)

Em vez de loop infinito, use cron.

Abra:
crontab -e
Adicione:
*/5 * * * * curl -s https://google.com > /dev/null

Isso faz uma requisição a cada 5 minutos.


✅ 4️⃣ Rodar algum serviço real

A melhor forma é rodar algo útil, por exemplo:

- servidor Docker
- API
- bot
- site
- banco de dados
- VPN
- servidor de arquivos
Mesmo um pequeno servidor web já mantém a VM ativa.
