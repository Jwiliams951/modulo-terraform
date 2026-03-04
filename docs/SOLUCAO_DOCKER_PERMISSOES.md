# Solução para Permissões do Docker

## Problema

Após instalar o Docker via `user_data`, ao tentar usar `docker` sem `sudo`, você pode receber o erro:

```
permission denied while trying to connect to the docker API at unix:///var/run/docker.sock
```

## Causa

O usuário foi adicionado ao grupo `docker` pelo script, mas a sessão SSH atual não refletiu essa mudança. Mudanças de grupo só têm efeito após logout/login.

## Soluções

### Solução 1: Fazer Logout/Login (Recomendado)

1. Faça logout da sessão SSH: `exit`
2. Conecte novamente: `ssh -i ~/.ssh/terraform-ubuntu-key ubuntu@<IP>`
3. Agora o Docker funcionará sem sudo

### Solução 2: Usar newgrp (Temporário)

Na sessão atual, execute:
```bash
newgrp docker
```

Depois disso, o Docker funcionará sem sudo nesta sessão.

### Solução 3: Usar sudo (Temporário)

Enquanto não fizer logout/login, use:
```bash
sudo docker run hello-world
```

## Verificação

Após fazer logout/login, teste:
```bash
docker run hello-world
docker ps
docker compose version
```

Se funcionar sem `sudo`, está tudo certo!

## Nota Técnica

O script `docker.sh` já configura:
- Usuário `ubuntu` adicionado ao grupo `docker`
- Permissões corretas do socket Docker (`chmod 660` e `chown root:docker`)

Apenas é necessário fazer logout/login uma vez para que as mudanças de grupo tenham efeito.

