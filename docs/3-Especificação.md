
# 3. Especificações do Projeto
---
# 3.1 Requisitos Funcionais
---
## Tabela de Requisitos Funcionais

| ID    | Descrição do Requisito | Prioridade |
|-------|------------------------|------------|
|RF-001| Realizar cadastro |    ALTA    | 
|RF-002| Disponibilizar jogos simples, intuitivos e objetivos  |    ALTA   |
|RF-003| Utilizar cores mais leves  |    MÉDIA   |
|RF-004| Salvar a progressão do aluno  |    ALTA   |
|RF-005| Atualizar as recompensas na medida que sobe de nível  |    ALTA   |
|RF-006| Apresentar mensagens de erro ou sucesso, com mensagens encorajadoras   |    MÉDIA   |
|RF-007| Apresentar atividades que ajudem na alfabetização   |    ALTA   |
|RF-008| Permitir que o usuário recupere a senha  |    MÉDIA   |
|RF-009| Adicionar novos alunos no perfil do profissional |    ALTA   |
|RF-010| Disponibilizar relatórios dos alunos no perfil do profissional |    ALTA   |
|RF-011| Poder atualizar foto e outras informações do perfil |    MÉDIA   |
|RF-012| Disponibilizar gravação para que o aluno possa responder por aúdio |    ALTA   |
|RF-013 | Funcional | Permitir autenticação do usuário por Face ID|    ALTA    | 
|RF-014 | Funcional | Permitir a conversão em texto do áudio emitido pelo aluno nas atividades de voz|    ALTA    | 

# 3.2 Requisitos Não Funcionais
---
## Tabela de Requisitos Não Funcionais

| ID     | Descrição do Requisito | Prioridade |
|--------|------------------------|------------|
|RNF-001| O sistema deve ser responsivo para rodar em dispositivos moveis e desktops. |    ALTA  | 
|RNF-002| Deve processar requisições do usuário em no máximo 3s.            |    ALTA  | 
|RNF-003| O sistema deve seguir a LGPD para proteção dos Dados.            |    ALTA  | 
|RNF-004| O sistema deve ser bem documentado para facilitar manutenções.             |    MÉDIA  | 
|RNF-005| Deve ser devensolvido em código limpo e com boas práticas de desenvolvimento.          |    MÉDIA  | 
|RNF-006| O sistema deve oferecer uma interface amigável e intuitiva para os usuários.            |    ALTA  | 
|RNF-007| O sistema deve ser compatível com diferentes navegadores e sistemas operacionais.           |    BAIXA  | 
|RNF-008| O sistema deve ser inclusivo, disponibilizando audio nas atividades e descrições           |    ALTA  | 
|RNF-009| O sistema deve estar hospedado e ser acessível por qualquer rede ou dispositivo.           |    ALTA  | 
|RNF-010| O sistema deve possuir um banco de dados em nuvem acessível.           |    ALTA  | 

---
# 3.1 Requisitos Adicionais
---
## Tabela de Requisitos Adicionais

| ID    | Tipo do Requisito | Descrição do Requisito | Prioridade | 
|-------|-------------------| -----------------------|------------|
|RF-012 | Funcional | Disponibilizar gravação para que o aluno possa responder por aúdio |    ALTA    | 
|RF-013 | Funcional | Permitir autenticação do usuário por Face ID|    ALTA    | 
|RF-014 | Funcional | Permitir a conversão em texto do áudio emitido pelo aluno nas atividades de voz|    ALTA    | 
|RNF-009| Não Funcional | O sistema deve estar hospedado e ser acessível por qualquer rede ou dispositivo.           |    ALTA  | 
|RNF-010| Não Funcional | O sistema deve possuir um banco de dados em nuvem acessível.           |    ALTA  | 

---
# 3.3 Restrições do Projeto
---
## Tabela de Restrições

| ID  | Restrição |
|-----|-----------|
|01| O software deve ser compatível com Windows e Linux.     |
|02| O sistema deve ser desenvolvido utilizando React e MySQL.|
|03| Implementação de sistema de pontos, recompensas e ranking.|
|04| O conteúdo deve ser desenvolvido por especialistas para garantir precisão gramatical e contextual.|
|05| Evitar vieses culturais e oferecer exemplos que representem diferentes realidades.|
|06| Não utilizar materiais protegidos sem  permissão.|
|07| Simplicidade para que usuários possam utilizar sem dificuldade.|
|08| Evitar que os usuários desistam ao longo do aprendizado.|
|09| Proteção contra fraudes e vazamentos de dados.|
|10| Custos com hospedagem e manutenção da plataforma.|
|11| O sistema deve disponibilizar audio e gravação de audio para inclusão.|
|12| O sistema não pode estar disponivel apenas localmente.|

---
## 3.4 Regras de Negócio
---

|ID    | Regra de Negócio                                                       |
|------|-----------------------------------------------------------------------|
|RN-01 | Se o usuário for uma criança, então o cadastro deve ser realizado obrigatoriamente por um responsável ou profissional. |
|RN-02 | Ao realizar o cadastro, obrigatoriamente deverá informar dados válidos (nome, e-mail e senha e comprovante do responsavel/profissional). |
|RN-03 | Se o usuário concluir uma atividade corretamente, então o sistema deve liberar recompensas e avançar o nível.          |
|RN-04 | Se o usuário errar uma atividade, então o sistema deve exibir uma mensagem encorajadora e permitir nova tentativa.      |
|RN-05 | Se o usuário concluir atividades ou níveis, então o sistema deve registrar seu desempenho e atualizar seu progresso. |
|RN-06 | Se o responsável/profissional acessar o perfil do aluno, então o sistema deve exibir o progresso e desempenho nas atividades.  |
|RN-07 | Se o usuário atingir determinado número de acertos, então novas atividades ou níveis devem ser desbloqueados.            |
|RN-08 | Se o usuário utilizar comandos de voz, então o sistema deve interpretar e executar a ação correspondente.            |
|RN-09 | Se um novo aluno for cadastrado por um profissional, então o sistema deve criar um perfil individual com armazenamento de progresso. |

---
# 3.5 Histórias de Usuário
---

|EU COMO... `PERSONA`| QUERO/PRECISO ... `FUNCIONALIDADE` |PARA ... `MOTIVO/VALOR`                 |Vinculado ... `RF`                 |
|--------------------|------------------------------------|----------------------------------------|----------------------------------------|
|Lucas, 10 anos  | Identificar sentimentos          | Entender e aceitar melhor meus sentimentos               | RF 2 e 6           |
|Jessica, 32 anos       | Auxiliar minha filha na educação escolar                | Reforçar a introdução ao aprendizado da educação básica | RF 2, 4 e 7               |
|  Mateus, 26 anos             | Ajudar meus pacientes a identificar sentimentos           | Auxiliar no entendimento de sentimentos               | RF 2, 9 e 10             |
|  Sofia, 7 anos              | Manter o foco nas atividades e aprender brincando                 | Melhorar a concentração | RF 2, 3 e 5              |
|  Rafael, 9 anos            | Aprender com jogos interativos e coloridos                 | Aprender ler e escrever | RF  2 e 7             |
|  Ana Clara, 27 anos             | Aprender brincando com jogos interativos                | tornar o aprendizado mais dinâmico | RF 2 e 5            |
|  Marcos, 7 anos           | Encontrar atividades tranquilas e divertidas                | Ajudar no foco e aprendizado | RF 2 e 3               |
|  Mariana, 24 anos             | Auxiliar com jogos de maneira lúdica e envolvente                | Estimular o desenvolvimento da fala  |RF 2 e 6              |
| Pedro, 11 anos             | Praticar e melhorar minha comunicação                | Interagir socialmente e entender emoções  | RF 2 e 6              |
|  Fernanda, 36 anos              | Explorar com minha filha novas habilidades                 | Desenvolver sua autonomia de maneira divertida | RF 2, 4 e 5            |
|  João, 6 anos              | Melhorar a dicção                 | Desenvolver sua dicção de maneira fácil e tranquila | RF 12            |
|  Cida, 46 anos              | Acompanhar o desenvolvimento do seu filho                  | Acompanhar as atividades que a terapeuta recomendou de casa | RNF 09 e 10            |
|  Barbara, 32 anos              | Cadastrar e auxiliar os alunos sobre o face id                | Faciliar o login no sistema dos alunos de casos graves | RNF 13          |

---
💡 **Dica:** Explique sempre o motivo ou impacto da regra no sistema.

---
> **Links Úteis**:
> - [O que são Requisitos Funcionais e Requisitos Não Funcionais?](https://codificar.com.br/requisitos-funcionais-nao-funcionais/)
> - [O que são requisitos funcionais e requisitos não funcionais?](https://analisederequisitos.com.br/requisitos-funcionais-e-requisitos-nao-funcionais-o-que-sao/)
