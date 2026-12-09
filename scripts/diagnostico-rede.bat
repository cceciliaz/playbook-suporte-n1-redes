@echo off
chcp 65001 > nul
title Diagnostico Rapido de Rede - Suporte N1
set "ARQUIVO=%USERPROFILE%\Desktop\diagnostico_rede.txt"

echo ================================================== > "%ARQUIVO%"
echo RELATORIO DE DIAGNOSTICO DE REDE >> "%ARQUIVO%"
echo Data/Hora: %DATE% %TIME% >> "%ARQUIVO%"
echo Computador: %COMPUTERNAME% | Usuario: %USERNAME% >> "%ARQUIVO%"
echo ================================================== >> "%ARQUIVO%"
echo. >> "%ARQUIVO%"

echo [1/4] Coletando configuracoes de IP...
echo [1. CONFIGURACOES DE IP E DNS] >> "%ARQUIVO%"
ipconfig /all >> "%ARQUIVO%"
echo. >> "%ARQUIVO%"

echo [2/4] Testando conectividade externa (Ping IP)...
echo [2. TESTE DE CONECTIVIDADE EXTERNA - 8.8.8.8] >> "%ARQUIVO%"
ping -n 4 8.8.8.8 >> "%ARQUIVO%"
echo. >> "%ARQUIVO%"

echo [3/4] Testando resolucao de nomes (DNS)...
echo [3. TESTE DE RESOLUCAO DNS - google.com] >> "%ARQUIVO%"
nslookup google.com >> "%ARQUIVO%"
echo. >> "%ARQUIVO%"

echo [4/4] Verificando rotas ativas...
echo [4. TABELA DE ROTEAMENTO] >> "%ARQUIVO%"
route print -4 >> "%ARQUIVO%"

echo.
echo Concluido! O arquivo "diagnostico_rede.txt" foi salvo na Area de Trabalho.
pause
