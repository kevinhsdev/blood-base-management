<div align="center">
<img src="https://capsule-render.vercel.app/api?type=waving&height=200&color=gradient&customColorList=6,11,20&text=Sistema%20Hemocentro&fontColor=fff&fontSize=36&fontAlignY=35&desc=Gerenciamento%20de%20doadores%2C%20doa%C3%A7%C3%B5es%20e%20estoque%20sangu%C3%ADneo&descAlignY=55&descSize=16"/>
<br/>

<img src="https://skillicons.dev/icons?i=java,maven,mysql,html,css,git,figma" />
  
[![Status](https://img.shields.io/badge/status-conclu%C3%ADdo-brightgreen?style=for-the-badge)]()
 
<br/>

> Projeto acadêmico desenvolvido para a disciplina de **Programação Orientada a Objetos com JDBC**
> Universidade de Mogi das Cruzes — UMC, 2026
 
</div>

---
 
## 📌 Sobre o projeto

O **Sistema Hemocentro** é uma aplicação web em Java que simula o dia a dia de um banco de sangue: cadastro de doadores, registro de doações, estoque por tipo sanguíneo e busca de doadores compatíveis com um paciente.

O estoque é mantido **pelo próprio banco de dados**, com triggers no MySQL. O Java só grava a doação.

![Tela de estoque, com uma bolsa de sangue para cada tipo](docs/estoque.webp)

| Doadores | Quem pode doar |
|---|---|
| ![Tela de doadores](docs/doadores.webp) | ![Tela de compatibilidade](docs/compatibilidade.webp) |

<sub>Os dados das imagens são fictícios.</sub>

---

## ✨ Funcionalidades

- Cadastro, consulta, edição e exclusão de **doadores** e de **doações**
- **Estoque por tipo sanguíneo** atualizado por trigger ao registrar, corrigir ou excluir uma doação
- **Teste de compatibilidade**: escolha o tipo do paciente e veja quem pode doar
- **Busca** por nome ou ID
- **Tema claro e escuro**, conforme o sistema, e telas que funcionam no celular e no teclado
- Validação no formulário, no Java e no banco, com mensagens claras

---

## 🛠️ Tecnologias

| Tecnologia | Uso |
|---|---|
| Java 17 | Regras de negócio e controles |
| Jakarta Servlet e JSP | Telas web |
| JDBC e padrão DAO | Acesso a dados, sem ORM |
| MySQL 8 | Tabelas, restrições e triggers |
| Maven e JUnit | Build e testes |

---

## 🗂️ Estrutura do projeto

```
database/hemocentro.sql      tabelas e triggers
src/main/java/
  Controller/                um servlet por tela (o que é comum fica em Controle)
  DAO/                       DoadorDAO, DoacaoDAO e EstoqueDAO
  Model/                     Doador, Doacao, Estoque e Compatibilidade
  Util/ConnectionFactory     conexão com o banco
src/main/webapp/
  WEB-INF/telas/             uma JSP por tela
  WEB-INF/tags/              partes comuns: página, menu e bolsas do estoque
  style/hemocentro.css       todo o visual
src/test/java/               testes
```

---

## ▶️ Como executar

Você precisa do **JDK 17 ou mais novo** e do **MySQL 8.0.16 ou mais novo**. O Maven vem com o projeto.

**1. Baixe o projeto**

```bash
git clone https://github.com/kevinhsdev/blood-base-management.git
cd blood-base-management
```

**2. Crie o banco**

```bash
mysql -u root -p -e "source database/hemocentro.sql"
```

Se preferir, abra o arquivo no MySQL Workbench e execute.

**3. Informe a senha do MySQL e ligue o sistema**

Windows (PowerShell):

```powershell
$env:HEMOCENTRO_DB_SENHA = "sua_senha"
.\mvnw.cmd jetty:run
```

Linux ou macOS:

```bash
export HEMOCENTRO_DB_SENHA="sua_senha"
sh mvnw jetty:run
```

**4. Abra** http://localhost:8080 num navegador atualizado.

| Variável | Padrão |
|---|---|
| `HEMOCENTRO_DB_URL` | `jdbc:mysql://localhost:3306/hemocentro_chaps` |
| `HEMOCENTRO_DB_USUARIO` | `root` |
| `HEMOCENTRO_DB_SENHA` | vazia |

Para usar um servidor próprio, como o Tomcat 10.1, rode `mvnw package` e publique o `target/hemocentro.war`.

> O sistema é um trabalho de estudo e não tem login. Não use com dados reais de pessoas.

---

## 🧪 Testes

```bash
sh mvnw test
```

- **Compatibilidade:** confere as 64 combinações de doador e paciente.
- **Triggers:** rodam num MySQL de verdade quando a variável `HEMOCENTRO_TESTAR_BANCO` vale `sim`. O teste desfaz tudo no fim e não deixa dados no banco.

---

## ⚡ Diferencial técnico

Quatro triggers mantêm a tabela `ESTOQUE`:

| Quando | O que acontece |
|---|---|
| Uma doação é registrada | Soma no tipo sanguíneo do doador |
| Uma doação é corrigida | Tira a quantidade antiga e soma a nova, mesmo que o doador mude |
| Uma doação é excluída | Devolve a quantidade |
| O tipo sanguíneo do doador é corrigido | Move as doações dele para a linha certa |

Um doador com doações não pode ser excluído. A exclusão em cascata do MySQL não dispara triggers, e o estoque ficaria errado.

---

## 👥 Equipe

<div align="center">

| | | |
|:---:|:---:|:---:|
| <img src="https://avatars.githubusercontent.com/kevinhsdev" width="80" style="border-radius:50%"/> | <img src="https://avatars.githubusercontent.com/JuliaRosa07" width="80" style="border-radius:50%"/> | <img src="https://avatars.githubusercontent.com/Biancabarsil" width="80" style="border-radius:50%"/> |
| **Kevin Henrique da Silva** | **Julia Cavalcante da Rosa** | **Bianca Barbosa Silva** |
| Desenvolvimento Java · Github | Documentação UML · HTML/CSS · JavaScript | Database MySQL · Figma |

</div>

---
 
<div align="center">

© 2026 **CHAPS** — Todos os direitos reservados.

</div>
