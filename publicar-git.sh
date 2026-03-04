#!/bin/bash
# Script para publicar o módulo Terraform no Git

set -e

echo "🚀 Publicando Módulo Terraform no Git"
echo ""

# Verificar se está em um repositório Git
if [ ! -d .git ]; then
    echo "📦 Inicializando repositório Git..."
    git init
    echo "✅ Repositório Git inicializado"
    echo ""
fi

# Verificar status
echo "📋 Status atual do repositório:"
git status --short
echo ""

# Adicionar arquivos
echo "➕ Adicionando arquivos ao Git..."
git add .
echo "✅ Arquivos adicionados"
echo ""

# Verificar se há mudanças para commitar
if git diff --cached --quiet; then
    echo "⚠️  Nenhuma mudança para commitar"
else
    echo "💾 Fazendo commit..."
    git commit -m "feat: módulo Terraform para VM Ubuntu na AWS

- Módulo network para VPC e Security Groups
- Módulo EC2 para instâncias Ubuntu
- Módulo vm-ubuntu que combina network + ec2
- Exemplos de uso
- Documentação completa"
    echo "✅ Commit realizado"
    echo ""
fi

# Verificar se há remote configurado
if git remote | grep -q origin; then
    REMOTE_URL=$(git remote get-url origin)
    echo "🔗 Remote já configurado: $REMOTE_URL"
    echo ""
    read -p "Deseja fazer push? (s/n) " -n 1 -r
    echo
    if [[ $REPLY =~ ^[Ss]$ ]]; then
        echo "📤 Fazendo push para origin..."
        git branch -M main 2>/dev/null || true
        git push -u origin main
        echo "✅ Push realizado com sucesso!"
    fi
else
    echo "⚠️  Nenhum remote 'origin' configurado"
    echo ""
    echo "Para configurar o remote, execute:"
    echo "  git remote add origin https://github.com/SEU_USUARIO/NOME_REPO.git"
    echo "  ou"
    echo "  git remote add origin git@github.com:SEU_USUARIO/NOME_REPO.git"
    echo ""
    read -p "Deseja configurar o remote agora? (s/n) " -n 1 -r
    echo
    if [[ $REPLY =~ ^[Ss]$ ]]; then
        read -p "Digite a URL do repositório: " REPO_URL
        git remote add origin "$REPO_URL"
        echo "✅ Remote configurado: $REPO_URL"
        echo ""
        read -p "Deseja fazer push agora? (s/n) " -n 1 -r
        echo
        if [[ $REPLY =~ ^[Ss]$ ]]; then
            git branch -M main 2>/dev/null || true
            git push -u origin main
            echo "✅ Push realizado com sucesso!"
        fi
    fi
fi

echo ""
echo "📝 Próximos passos:"
echo "1. Crie uma tag para versão: git tag -a v1.0.0 -m 'Versão inicial'"
echo "2. Faça push da tag: git push origin v1.0.0"
echo ""
echo "📖 Para usar o módulo:"
echo "   source = \"git::https://github.com/SEU_USUARIO/NOME_REPO.git//modules/vm-ubuntu?ref=main\""
echo ""

