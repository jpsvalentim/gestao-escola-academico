# Sistema de Gestão Escolar – SQL e NoSQL

## 📖 Sobre o Projeto

Este projeto foi desenvolvido como atividade prática da disciplina de Banco de Dados, com o objetivo de comparar duas abordagens de armazenamento de dados:

* Banco de Dados Relacional (SQL)
* Banco de Dados Não Relacional (NoSQL)

O cenário escolhido foi um **Sistema de Gestão Escolar**, responsável pelo gerenciamento de alunos, professores, turmas, disciplinas e notas.

O projeto demonstra como a mesma regra de negócio pode ser modelada utilizando diferentes paradigmas de banco de dados, evidenciando suas características, vantagens e limitações.

---

## 🎯 Objetivos

* Aplicar conceitos de modelagem relacional.
* Implementar um banco de dados utilizando SQL.
* Aplicar conceitos de modelagem documental.
* Implementar um banco de dados utilizando MongoDB.
* Comparar as abordagens SQL e NoSQL.
* Analisar vantagens e desvantagens de cada solução.

---

# 📚 Cenário do Projeto

O sistema de gestão escolar permite armazenar informações relacionadas ao ambiente acadêmico, incluindo:

* Alunos
* Professores
* Disciplinas
* Turmas
* Matrículas
* Notas

Cada aluno pode estar matriculado em uma ou mais turmas, enquanto cada turma possui um professor responsável e uma disciplina associada.

---

# 🗄️ Implementação Relacional (SQL)

## Tecnologia Utilizada

* MySQL

## Estrutura do Banco

O modelo relacional foi organizado em tabelas independentes, conectadas por meio de chaves primárias e chaves estrangeiras.

### Tabelas

* alunos
* professores
* disciplinas
* turmas
* matriculas
* notas

### Recursos Utilizados

* CREATE DATABASE
* CREATE TABLE
* PRIMARY KEY
* FOREIGN KEY
* INSERT INTO
* SELECT
* JOIN

### Principais Características

* Estrutura rígida e organizada.
* Integridade referencial garantida.
* Menor redundância de dados.
* Ideal para sistemas com muitos relacionamentos.

---

# 🍃 Implementação Não Relacional (NoSQL)

## Tecnologia Utilizada

* MongoDB

## Estrutura do Banco

No modelo NoSQL os dados foram organizados em coleções contendo documentos JSON.

### Coleções

* aluno
* professor
* turma

### Exemplo de Documento

```json
{
  "_id": 3,
  "nome": "João Silva",
  "email": "joao@email.com",
  "turma": {
    "codigo": "BD-2026",
    "disciplina": "Banco de Dados",
    "professor": "Ana Costa"
  },
  "notas": [
    {
      "disciplina": "Banco de Dados",
      "nota": 8.5
    }
  ]
}
```

### Principais Características

* Estrutura flexível.
* Dados armazenados em documentos JSON.
* Facilidade para adaptação de requisitos.
* Menor necessidade de relacionamentos.

---

# 🔍 Consultas Implementadas

## SQL

Exemplos de consultas realizadas:

* Listagem de alunos matriculados.
* Consulta de notas dos alunos.
* Consulta de professores e disciplinas.
* Consultas utilizando JOIN entre tabelas.

## MongoDB

Exemplos de consultas realizadas:

```javascript
db.aluno.find();
```

```javascript
db.aluno.find({
  nome: "João Silva"
});
```

```javascript
db.aluno.find({
  "turma.disciplina": "Banco de Dados"
});
```

```javascript
db.aluno.find({
  "notas.nota": { $gte: 8.5 }
});
```

---

# ⚖️ Comparação entre SQL e NoSQL

| SQL                                   | NoSQL                                   |
| ------------------------------------- | --------------------------------------- |
| Utiliza tabelas                       | Utiliza documentos JSON                 |
| Estrutura rígida                      | Estrutura flexível                      |
| Relacionamentos através de chaves     | Dados agrupados em documentos           |
| Maior integridade dos dados           | Maior flexibilidade                     |
| Excelente para sistemas transacionais | Excelente para grandes volumes de dados |

---

# ✅ Vantagens do SQL

* Integridade dos dados.
* Consistência das informações.
* Facilidade para consultas relacionais complexas.
* Controle de relacionamentos através de chaves.

## ❌ Desvantagens do SQL

* Menor flexibilidade estrutural.
* Alterações de modelo podem exigir mudanças em várias tabelas.

---

# ✅ Vantagens do NoSQL

* Estrutura flexível.
* Facilidade de escalabilidade.
* Adaptação rápida a novos requisitos.
* Armazenamento natural de documentos JSON.

## ❌ Desvantagens do NoSQL

* Maior possibilidade de duplicação de dados.
* Menor controle de integridade.
* Relacionamentos mais difíceis de gerenciar.

---

# 🚀 Modelo Recomendado para Produção

Para o cenário de Gestão Escolar, o modelo relacional (SQL) é a opção mais adequada.

A justificativa técnica está relacionada à grande quantidade de relacionamentos entre alunos, professores, disciplinas, turmas e notas. O uso de chaves primárias e estrangeiras garante maior integridade, consistência e confiabilidade das informações armazenadas.

---

# 📁 Estrutura do Projeto

```text
gestao_escolar/
│
├── sql/
│   ├── create.sql
│   ├── inserts.sql
│   └── consultas.sql
│
├── nosql/
│   ├── aluno.json
│   ├── professor.json
│   ├── turma.json
│   └── consultas.mongodb
│
├── relatorio.pdf
│
└── README.md
```

---

## 👨‍💻 Autor

João Pedro Silva Valentim

Projeto desenvolvido para fins acadêmicos na disciplina de Banco de Dados, com foco na comparação entre modelos Relacionais (SQL) e Não Relacionais (NoSQL).
