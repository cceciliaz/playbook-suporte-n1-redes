# Checklist de Segurança Básica para Estações de Trabalho

Lista de verificação obrigatória antes de liberar um computador novo ou formatado para uso corporativo.

## 1. Contas e Controle de Acesso
- [ ] Criar conta de **Administrador Local** exclusiva da equipe de TI com senha forte.
- [ ] Configurar a conta do colaborador com privilégios de **Usuário Padrão** (evita instalação não autorizada de softwares e reduz impacto de malwares).
- [ ] Configurar bloqueio automático de tela após 5 a 10 minutos de inatividade.

## 2. Sistema Operacional e Softwares
- [ ] Aplicar todas as atualizações críticas do sistema operacional (Windows Update / `apt upgrade`).
- [ ] Remover programas pré-instalados desnecessários (*bloatwares*).
- [ ] Instalar apenas softwares homologados pela empresa a partir de fontes oficiais.

## 3. Proteção de Rede e Endpoint
- [ ] Confirmar que o **Firewall do sistema** está ativo para todos os perfis de rede (Domínio, Privado e Público).
- [ ] Verificar se o antivírus/EDR corporativo está instalado, ativo e com a base de assinaturas atualizada.
- [ ] Desativar compartilhamentos administrativos ou pastas públicas desnecessárias na rede.
- [ ] Verificar se a criptografia de disco (BitLocker / LUKS) está ativa, especialmente em notebooks.
