
# 4. Projeto da Solução

---

## 4.1 Arquitetura da Solução 

A arquitetura da aplicação Neuroplay inicia-se quando o usuário acessa a aplicação por meio de uma URL, com o site hospedado na Vercel. Na página de acesso, o usuário insere seu login e senha ou realiza a autenticação por reconhecimento facial utilizando a API Face-api.js. Em seguida, a aplicação envia requisições ao servidor, que realiza a comunicação com o banco de dados Oracle, responsável por validar o usuário, a senha, as perguntas e as atividades armazenadas no sistema.

Nas atividades de fala, a aplicação se comunica com a Web Speech API, que converte a fala em texto (string), permitindo que o back-end realize a comparação e retorne o resultado ao front-end.


Diagrama de Arquitetura:


<img width="1530" height="1020" alt="Arquitetura_Neuroplay_2 0 (2)" src="https://github.com/user-attachments/assets/f2aba705-a4c2-4a46-bd52-75f2d25c69cd" />


---

## 4.2 Tecnologias Utilizadas 

As tecnologias selecionadas para o projeto visam atender à necessidade de uma implementação ágil e escalável, priorizando uma pilha moderna que garanta alta performance e segurança. 

Para a persistência de dados, utiliza-se o Oracle Database, um sistema de gerenciamento de banco de dados relacional que oferece confiabilidade e escalabilidade imediata por meio de uma infraestrutura de Backend-as-a-Service. 

No desenvolvimento do back-end, emprega-se o Node.js em conjunto com o TypeScript, o que permite a construção de uma API robusta e tipada, garantindo a detecção precoce de erros e facilitando a manutenção de fluxos assíncronos complexos. A interface do usuário é construída com React e Next.js, aproveitando recursos avançados como renderização do lado do servidor e otimização de performance para criar uma experiência fluida e responsiva, também sob a segurança do TypeScript. A interatividade é potencializada pela integração com a Web Speech API, que fornece recursos nativos de reconhecimento e síntese de voz diretamente no navegador, além da utilização da Face-api.js, responsável pelas funcionalidades de reconhecimento facial e autenticação por Face ID presentes na aplicação.

Toda a infraestrutura de hospedagem e deploy é realizada pela Vercel, garantindo um ciclo de entrega contínua onde cada atualização é publicada automaticamente em um ambiente de alta disponibilidade. Por fim, a gestão do código e do fluxo de trabalho é centralizada no GitHub, utilizando o Git para versionamento e o GitHub Projects com metodologia Kanban para o monitoramento de tarefas e organização das entregas de forma integrada e transparente.

| Dimensão | Tecnologia Escolhida |
|----------|----------------------|
| Banco de Dados SGBD | Oracle |
| Back-end | Node.js + TypeScript |
| Front-end | React + Next.js + TypeScript |
| Hospedagem / Deploy | Vercel |
| Gestão e Versionamento | GitHub e GitHub Projects (Kanban) |
| Api Externa | Web Speech API |
| Api Externa | Face-api.js |

---

##  4.3 Wireframes ou Mockups 

--- Wireframe antigo - Figma

[Wireframes Antigo.](https://www.figma.com/design/6XlrwMVRBARnI8rGhep71O/NeuroPlay?node-id=1-2&p=f&t=2nquBSnr8zGU9smO-0)

--- Wireframe com as novas e antigas telas (completo) - Figma

[Wireframes Novo](https://www.figma.com/design/QzfnopfuNH6H80ZxsNWpPS/NeuroPlay-2.0?node-id=1-2&p=f&t=ZB39usBeCHm60Fvj-0)

--- Wireframe com apenas as telas novas - Figma

[Wireframes Novo](https://www.figma.com/design/hURO2bQvm6gGA7eTXcewI9/NeuroPlay-2.0--Copy-?node-id=1-2&m=dev&t=fDCT7bUq7Wji2wO6-1)

---

## 4.4 Modelagem de Dados

Deseja-se criar um banco de dados para a aplicação inovadora, para armazenar as informações dos usuários assim como seu progresso, as atividdaes para que possam ser apresentadas na tela assim como os selos vinculados a cada usuário. Utilizando um Modelo Mysql com um modelo Relacional.

---

### 4.4.1 Script Físico


-- Criação do banco de Dados
```
create database neuro_play;
```


-- Utilizando o Banco para as querys seguintes
```
use neuro_play;
```


-- Criação da tabela Profissional
```
CREATE TABLE Profissional(
pro_id INT PRIMARY KEY NOT NULL auto_increment,
pro_nome VARCHAR(100),
pro_usuário VARCHAR(30) UNIQUE NOT NULL,
pro_senha VARCHAR(30) NOT NULL,
pro_email VARCHAR(30) UNIQUE,
pro_tipo VARCHAR(30) CHECK ( pro_tipo in ('Terapeuta', 'Professor')),
pro_face_id VARCHAR(100)
);
```

-- Criação da tabela Criança
```
CREATE TABLE Crianca (
cri_id INT PRIMARY KEY NOT NULL auto_increment,
cri_nome VARCHAR(100),
cri_senha VARCHAR(30) NOT NULL,
cri_usuário VARCHAR(30) UNIQUE NOT NULL,
cri_idade INT,
cri_pro_id INT,
cri_necessidade VARCHAR(30) CHECK(cri_necessidade in('Dislexia', 'TDAH', 'TEA', 'Outro')),
cri_face_id VARCHAR(100),
foreign key (cri_pro_id) REFERENCES Profissional (pro_id)
);
```

-- Criação da tabela Animal
```
CREATE TABLE Animal (
an_id INT PRIMARY KEY NOT NULL auto_increment,
an_descricao VARCHAR(255),
an_nome VARCHAR(100),
an_foto VARCHAR(255)
);
```

-- Criação da tabela Selo
```
CREATE TABLE Selo (
se_id INT PRIMARY KEY NOT NULL auto_increment,
se_nome VARCHAR(100),
se_foto VARCHAR(255)
);
```

-- Criação da tabela Nivel
```
CREATE TABLE Nivel (
ni_id INT PRIMARY KEY NOT NULL auto_increment,
ni_nome VARCHAR(30),
ni_descricao VARCHAR(30),
ni_dificuldade INT,
ni_id_an INT,
ni_id_se INT,
foreign key (ni_id_an) REFERENCES Animal (an_id),
foreign key (ni_id_se) REFERENCES Selo (se_id)
);
```

-- Criação Tabela Atividade
```
CREATE TABLE Atividade (
at_id INT NOT NULL auto_increment,
at_ni_id INT,
at_pergunta VARCHAR(255),
at_opcaoa VARCHAR(255),
at_opcaob VARCHAR(255),
at_opcaoc VARCHAR(255),
at_opcaod VARCHAR(255),
at_resposta VARCHAR(255),
PRIMARY KEY (at_id, at_ni_id),
foreign key (at_ni_id) REFERENCES Nivel (ni_id)
);
```

-- Criação da Tabela Progresso
```
CREATE TABLE Progresso(
pro_id INT PRIMARY KEY NOT NULL auto_increment,
pro_cri_id INT,
pro_ni_id INT,
pro_data DATE,
foreign key (pro_cri_id) REFERENCES Crianca (cri_id),
foreign key (pro_ni_id) REFERENCES Nivel (ni_id),
);
```

-- Criação da Tabela Progresso dos selo
```
CREATE TABLE Progresso_selo(
prose_id INT PRIMARY KEY NOT NULL auto_increment,
prose_pro_id INT,
prose_se_id INT,
prose_data DATE,
foreign key (prose_pro_id) REFERENCES Progresso (pro_id),
foreign key (prose_se_id) REFERENCES Selo (se_id)
);
```

-- Criação da Tabela Progresso dos Animais
```
CREATE TABLE Progresso_animal(
proan_id INT PRIMARY KEY NOT NULL auto_increment,
proan_pro_id INT,
proan_an_id INT,
proan_data DATE,
foreign key (proan_pro_id) REFERENCES Progresso (pro_id),
foreign key (proan_an_id) REFERENCES Animal (an_id)
);
```
 
---
### 4.4.2 Representação do Modelo Físico de Dados


#### 4.4.2.1 Diagrama Entidade Relacionamento

![Diagrama de Entidade Relacionamento](./images/DER_Neuro.png)

#### 4.4.2.2 Esquema Relacional

![Esquema Relacional](./images/Esquema.png.jpeg)

#### 4.4.2.3 Diagrama de classe

![Diagrama de classe](./images/diagramaClasse.png)
