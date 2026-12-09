# Fluxo de Triagem de Incidentes (ITSM / ITIL)

Padronização para classificação e escalonamento de chamados no suporte Nível 1.

## Matriz de Prioridade (Impacto x Urgência)

| Impacto \ Urgência | Alta (Parada total / Prazo crítico) | Média (Degradação / Contorno possível) | Baixa (Dúvida / Melhoria) |
| :--- | :--- | :--- | :--- |
| **Alto (Toda a empresa / Setor crítico)** | **P1 - Crítica** | **P2 - Alta** | **P3 - Média** |
| **Médio (Grupo de usuários)** | **P2 - Alta** | **P3 - Média** | **P4 - Baixa** |
| **Baixo (Usuário individual)** | **P3 - Média** | **P4 - Baixa** | **P4 - Baixa** |

## Exemplos Práticos de Classificação
* **P1 (Crítica):** Link principal de internet fora do ar ou sistema ERP inacessível para toda a operação.
* **P2 (Alta):** Impressora fiscal do faturamento parada sem equipamento substituto.
* **P3 (Média):** Lentidão pontual no acesso a pastas compartilhadas de um usuário (com acesso alternativo funcionando).
* **P4 (Baixa):** Solicitação de instalação de software padrão ou troca de periférico reserva.

## Template Padrão de Registro de Chamado

```text
[RESUMO DO PROBLEMA]
Ex: Sem acesso ao sistema ERP na estação FIN-04

[DADOS DO SOLICITANTE]
- Nome / Setor:
- Patrimônio / Hostname da Máquina:
- Telefone / Ramal para contato:

[DESCRIÇÃO TÉCNICA E TESTES REALIZADOS (N1)]
- Início do problema:
- Afeta outros usuários? (Sim/Não):
- IP da máquina:
- Teste de Ping Gateway: (OK / Falha)
- Teste de DNS: (OK / Falha)
- Ações já executadas:

[STATUS / ENCAMINHAMENTO]
( ) Resolvido no N1  |  ( ) Escalado para Infraestrutura / N2
