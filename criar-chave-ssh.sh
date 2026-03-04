#!/bin/bash
# Script para criar uma chave SSH e importá-la para a AWS

KEY_NAME="terraform-ubuntu-key"
REGION="us-east-2"

echo "Criando par de chaves SSH..."
ssh-keygen -t rsa -b 4096 -f ~/.ssh/${KEY_NAME} -N "" -C "terraform-ubuntu-key"

echo "Importando chave pública para AWS..."
aws ec2 import-key-pair \
  --key-name ${KEY_NAME} \
  --public-key-material fileb://~/.ssh/${KEY_NAME}.pub \
  --region ${REGION}

echo ""
echo "Chave SSH criada e importada com sucesso!"
echo "Nome da chave na AWS: ${KEY_NAME}"
echo "Chave privada: ~/.ssh/${KEY_NAME}"
echo ""
echo "Adicione ao terraform.tfvars:"
echo "key_name = \"${KEY_NAME}\""
echo ""
echo "Para conectar via SSH:"
echo "ssh -i ~/.ssh/${KEY_NAME} ubuntu@<IP_PUBLICO>"

