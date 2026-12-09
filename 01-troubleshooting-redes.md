# Guia de Troubleshooting de Redes (Camada por Camada)

Para evitar perda de tempo durante um atendimento, o diagnóstico deve seguir uma ordem lógica, partindo do dispositivo local até a rede externa.

## Fluxo de Diagnóstico

### Passo 1: Verificação Física e Interface
* Verificar se o cabo de rede está conectado (LEDs da placa de rede acesos) ou se o Wi-Fi está ativado.
* Verificar se o modo avião está desativado.

### Passo 2: Endereçamento IP Local (`ipconfig /all`)
* **O que verificar:** Se a máquina recebeu um endereço IP válido da rede interna via DHCP.
* **Sintoma de falha (APIPA):** Se o IP começar com `169.254.x.x`, o computador não conseguiu contato com o servidor DHCP.
* **Ação:** Executar `ipconfig /release` seguido de `ipconfig /renew`.

### Passo 3: Comunicação com o Gateway (`ping <IP_DO_GATEWAY>`)
* **O que verificar:** Se o computador consegue alcançar o roteador/firewall da rede local.
* **Sintoma de falha:** *Esgotado o tempo limite do pedido* ou *Host de destino inacessível*.
* **Ação:** Verificar cabos, switch do andar ou conflito de IP na rede.

### Passo 4: Conectividade Externa (`ping 8.8.8.8`)
* **O que verificar:** Se a rede interna possui saída para a internet, ignorando problemas de nomes de domínio.
* **Sintoma de falha:** O ping funciona até o Gateway, mas falha para `8.8.8.8`.
* **Ação:** Problema no link do provedor (ISP), modem ou regra de bloqueio no firewall de borda.

### Passo 5: Resolução de Nomes - DNS (`nslookup google.com`)
* **O que verificar:** Se o servidor DNS está traduzindo domínios em endereços IP.
* **Sintoma de falha:** O `ping 8.8.8.8` responde normalmente, mas sites e sistemas web não abrem no navegador.
* **Ação:** Limpar o cache DNS (`ipconfig /flushdns`) e testar a alteração para um DNS secundário (ex: `1.1.1.1` ou `8.8.8.8`).

### Passo 6: Verificação de Portas e Serviços (`netstat -ano` / `tracert`)
* **O que verificar:** Se um sistema específico (como um ERP ou servidor interno) está acessível na porta esperada ou onde o pacote está parando no trajeto.
