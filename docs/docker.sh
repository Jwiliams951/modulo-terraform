#!/bin/bash

# Atualizar sistema
apt update -y
apt install -y ca-certificates curl gnupg lsb-release

# Criar diretório para chaves
install -m 0755 -d /etc/apt/keyrings

# Baixar e adicionar chave GPG do Docker
curl -fsSL https://download.docker.com/linux/ubuntu/gpg -o /etc/apt/keyrings/docker.asc
chmod a+r /etc/apt/keyrings/docker.asc

# Adicionar repositório do Docker
echo \
  "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.asc] https://download.docker.com/linux/ubuntu \
  $(. /etc/os-release && echo "$VERSION_CODENAME") stable" | \
  tee /etc/apt/sources.list.d/docker.list > /dev/null

# Atualizar e instalar Docker
apt update -y
apt install -y docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin

# Iniciar e habilitar Docker
systemctl start docker
systemctl enable docker

# Adicionar usuário ubuntu ao grupo docker (para usar sem sudo)
usermod -aG docker ubuntu

# Ajustar permissões do socket do Docker para o grupo docker
# Isso garante que usuários do grupo docker possam acessar
chown root:docker /var/run/docker.sock 2>/dev/null || true
chmod 660 /var/run/docker.sock 2>/dev/null || true

# Verificar instalação
docker --version
docker compose version

echo "Docker instalado e configurado com sucesso!" > /tmp/docker-installed.txt
echo "" >> /tmp/docker-installed.txt
echo "NOTA: Para usar Docker sem sudo, você precisa fazer logout/login da sessão SSH" >> /tmp/docker-installed.txt
echo "ou executar: newgrp docker" >> /tmp/docker-installed.txt