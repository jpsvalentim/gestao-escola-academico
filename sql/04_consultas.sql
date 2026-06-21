-- Active: 1781977423143@@127.0.0.1@3306@gestao_escolar
-- consultar quais alunos estão com média acima de 8.0 em suas disciplinas
select a.nome_aluno, d.nome_disciplina, n.nota_aluno
from aluno a
join matricula m on a.id_aluno = m.id_aluno
join turma t on m.id_turma = t.id_turma
join disciplina d on t.id_disciplina = d.id_disciplina
join notas n on m.id_matricula = n.id_matricula 
and n.nota_aluno >8.0;

-- exibindo nomes dos professores e suas espcialidade 
select nome_professor, especialidade_professor from professor;
-- exibindo os alunos matriculados em cada turma
select t.nome_turma as Turma, a.nome_aluno as Aluno
from turma t
join matricula m on t.id_turma = m.id_turma
join aluno a on m.id_aluno = a.id_aluno
order by t.nome_turma;

-- exibir a qdt de alunos por turma
select t.nome_turma as Turma, count(a.id_aluno) as Qtd_aluno_por_turma
from turma t
join matricula m on t.id_turma = m.id_turma
join aluno a on m.id_aluno = a.id_aluno
group by t.nome_turma;

select * from turma;

-- quantidade total de alunos gerenciados pela escola
select count(a.id_aluno) as quantidade_aluno_geral
from aluno a;

-- quantidade total de professores atuando na escola
select count(id_professor) as quantidade_professor_geral
from professor;

select * from professor;

-- quantidade de turmas oferecidas pela escola
select count(id_turma) as quantidade_turma_geral
from turma;

-- quais alunos acima da média geral da escola
select a.nome_aluno as Nome, n.nota_aluno as Nota
from aluno a
join matricula m on a.id_aluno = m.id_aluno
join notas n on m.id_matricula = n.id_matricula
where n.nota_aluno > (select avg(nota_aluno) from notas);

-- por curso, exibir a média geral dos alunos
select d.nome_disciplina as Disciplina, avg(format(n.nota_aluno, 2)) as Media_geral
from disciplina d       
join turma t on d.id_disciplina = t.id_disciplina
join matricula m on t.id_turma = m.id_turma         
join notas n on m.id_matricula = n.id_matricula
group by d.nome_disciplina;
