# Playbook de Operações de Suporte Técnico (N1) & Troubleshooting de Redes

Repositório criado para documentar procedimentos operacionais padrão (POP), fluxos de triagem baseados em ITIL, checklists de segurança para estações de trabalho e ferramentas de diagnóstico rápido para atendimento de suporte técnico.

## Estrutura do Repositório

* **[01-troubleshooting-redes.md](./01-troubleshooting-redes.md):** Metodologia passo a passo para isolamento e resolução de falhas de conectividade TCP/IP.
* **[02-triagem-incidentes-itil.md](./02-triagem-incidentes-itil.md):** Matriz de priorização (Impacto x Urgência), definição de SLAs e template padrão de registro de chamados.
* **[03-checklist-seguranca-pc.md](./03-checklist-seguranca-pc.md):** Padrão de configuração e hardening básico antes da entrega de máquinas a colaboradores.
* **[scripts/diagnostico-rede.bat](./scripts/diagnostico-rede.bat):** Script automatizado para coleta de informações de rede em ambientes Windows durante atendimentos remotos.

## Tecnologias e Conceitos Aplicados
* Redes TCP/IP (Endereçamento IPv4, DHCP, DNS, Roteamento)
* Diagnóstico via CLI (`ipconfig`, `ping`, `tracert`, `nslookup`, `netstat`)
* Gestão de Serviços de TI (ITSM / Boas práticas ITIL)
* Segurança da Informação (Hardening básico de endpoints)
