# 2. Planejamento do Projeto

Esta seção apresenta como o grupo organizará o trabalho ao longo do semestre.  
O projeto adota uma metodologia ágil, simulando o ambiente de uma Software House.

---

### 🚨 Regra de Ouro: 

> ❗Não existe divisão entre “quem faz documento”, “quem faz Front-end” e “quem faz Back-end”.

<br>Todos os integrantes são **Desenvolvedores Full-Stack** e devem implementar **Fatias Verticais (Vertical Slices)**.

✔️ Cada membro deve entregar a funcionalidade completa:  
**Banco de Dados → API → Tela**

---

# 2.1 Sprints do Projeto

O projeto será realizado em **4 Sprints**, com entregas contínuas de código e documentação.

---

## 📅 Visão Geral

### 🟢 Sprint 1 – Setup, Hello World e Visão do Produto
- README com descrição do projeto
- ODS escolhida
- Backlog macro
- Repositório criado
- Banco de dados instanciado (vazio)
- Tela "Hello World" conectada à API

---

### 🟡 Sprint 2 – MVP (Primeira Fatia Vertical)
- Requisitos Funcionais documentados
- Script do Banco de Dados
- 1ª funcionalidade completa funcionando
- Dados sendo salvos no banco

⚠️ Se não salvar no banco, não pontua.

---

### 🔵 Sprint 3 – Core e Regras de Negócio
- Implementação das regras de negócio
- Validações no backend
- DER atualizado via Engenharia Reversa
- Diagrama de Classes atualizado

---

### 🔴 Sprint 4 – Finalização e Deploy
- Correção de bugs
- Testes finais ponta a ponta
- Documentação final consolidada
- Relatório preenchido no APC
- Sistema pronto para Arguição

---

# 👥 Papéis de Gestão

Todos programam.  
Os papéis abaixo são apenas para organização do time.

- 👨‍💻 **Tech Lead (Git Master)**  
  Responsável pelo repositório e merge.

- 🗄️ **Arquiteto de Dados (DBA Guard)**  
  Responsável pela modelagem e padronização do banco.

- 🧪 **Gerente de Qualidade (QA & Code Reviewer)**  
  Responsável por revisar código e validar testes.

- 📋 **Facilitador Ágil (PO / Scrum Master)**  
  Responsável por prazos, Kanban e priorização do backlog.

---

##  Definição dos Papéis – Sprint 1

- 👨‍💻 Tech Lead: Gabrielle
- 🗄️ Arquiteto de Dados: Ludmilla
- 🧪 Gerente de Qualidade: Ingrid
- 📋 Facilitador Ágil: Henrique

> Caso os papéis mudem nas próximas Sprints, atualizar neste documento.

---

# 2.2 Execução e Controle

## 🗂️ Kanban (OBRIGATÓRIO)

O projeto deve utilizar a aba **Projects** do GitHub.

### Estrutura obrigatória do Board:

- A Fazer
- Desenvolver
- Fila para Teste
- Teste
- Feito

### Regras

- Cada cartão deve representar uma Fatia Vertical.
- Todo cartão deve conter:
  - Responsável
  - Descrição
  - Prazo
- A avaliação individual considerará:
  - Histórico de commits
  - Movimentação no Kanban

⚠️ Se não está no Git, não foi feito.

---

# 📋 Acompanhamento das Sprints

## Legenda de Status

- [x] ✔️ Concluído
- [ ] 📝 Em andamento
- [ ] ⌛ Atrasado
- [ ] ❌ Não iniciado

---

# 🟢 Sprint 1 – Introdução - Definição da ideia

| Responsável | Papel | Tarefa | Início | Prazo | Status |
|-------------|--------|--------|--------|--------|--------|
|       Ingrid      |        | Introdução | 25/03 | 25/03 | ✔️ |
|        Henrique     |        | Contextualização | 25/03 | 30/03 | ✔️ |
|      Ludmilla       |        | Problema | 12/03 | 18/03 | ✔️ |
|         Gabrielle    |        | Objetivo Geral | 15/03 | 20/03 | ✔️ |
|         Sara    |        | Objetivo Especifico | 15/03 | 20/03 | ✔️ |
|         Gabriel    |        | Justificativas | 15/03 | 20/03 | ✔️ |
|         Ludmilla    |        | Participantes do Processo | 15/03 | 20/03 | ✔️ |

---

# 🟡 Sprint 2 – Projeto da Solução - Especificação dos requisitos

| Responsável | Papel | Tarefa | Início | Prazo | Status |
|-------------|--------|--------|--------|--------|--------|
|   Gabrielle          |        | Requisitos Funcionais | 08/04 | 08/04 | ✔️ |
|    Ingrid         |        | Histórias dos Usuários | 08/04 | 08/04 | ✔️ |
|      Gabrielle       |        | Requisitos Não Funcionais | 08/04 | 08/04 | ✔️ |
|      Gabrielle       |        | Restrições do Projeto | 08/04 | 08/04 | ✔️ |
|      Ludmilla       |        | Regras de Negócio | 08/04 | 08/04 | ✔️ |


---

# 🔵 Sprint 3 – Core

| Responsável | Papel | Tarefa | Início | Prazo | Status |
|-------------|--------|--------|--------|--------|--------|
|    Ludmilla     |        | Arquitetura da Solução     | 08/04 | 21/04 | ✔️ |
|      Gabriel       |        | Protótipo | 08/04  | 21/04 | ✔️ |
|        Sara     |        | Diagrama de Classes | 08/04  | 21/04 | ✔️ |
|      Ingrid       |        |Banco de Dados | 08/04  | 21/04 | ✔️ |
|       Ingrid      |        | DER | 08/04  | 21/04 | 📝 |
|       Ludmilla      |        | Esquema Relacional | 08/04  |21/04 | ✔️ |
|      Henrique       |        | Modelo Físico do BD | 08/04  | 21/04 | ✔️|

---

# 🔴 Sprint 4 – Interface

| Responsável | Papel | Tarefa | Início | Prazo | Status |
|-------------|--------|--------|--------|--------|--------|
|      Gabrielle       |        | Tecnologias Utilizadas | 08/04 | 06/05  | ✔️ |
|             |        | Acompanhamento das interfaces do sistema | 21/04 | 06/05 | ❌ |
|             |        | Registro Visual das Telas | 21/04 | 06/05 | ❌ |
|             |        | Teste da interface | 21/04 | 06/05 | ❌ |

# 🟣 Sprint 5 – Implementação

| Responsável | Papel | Tarefa | Início | Prazo | Status |
|-------------|--------|--------|--------|--------|--------|
|      Gabrielle       |        | Tecnologias Utilizadas | 22/05 | 05/06 | ✔️ |
|             |        | Acompanhamento das interfaces do sistema | 01/06 | 15/06 | ❌ |
|             |        | Registro Visual das Telas | 10/06 | 20/06 | ❌ |
|             |        | Teste da interface | 15/06 | 25/06 | ❌ |


# 🟠 Sprint 6 – Finalização

| Responsável | Papel | Tarefa | Início | Prazo | Status |
|-------------|--------|--------|--------|--------|--------|
|      Gabrielle       |        | Tecnologias Utilizadas | 22/05 | 05/06 | ❌ |
|             |        | Acompanhamento das interfaces do sistema | 01/06 | 15/06 | ❌ |
|             |        | Registro Visual das Telas | 10/06 | 20/06 | ❌ |
|             |        | Teste da interface | 15/06 | 25/06 | ❌ |

---
