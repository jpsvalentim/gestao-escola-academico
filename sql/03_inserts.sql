-- 1. Inserts na tabela ALUNO
INSERT INTO aluno (nome_aluno, dtnsc_aluno, email_aluno) VALUES
('Carlos Silva', '2005-03-15', 'carlos.silva@email.com'),
('Ana Beatriz', '2004-07-22', 'ana.beatriz@email.com'),
('Marcos Oliveira', '2006-01-10', 'marcos.oli@email.com'),
('Julia Costa', '2005-11-05', 'julia.costa@email.com'),
('Lucas Mendes', '2004-09-18', 'lucas.mendes@email.com');

-- 2. Inserts na tabela PROFESSOR
INSERT INTO professor (nome_professor, dtnsc_professor, email_professor, especialidade_professor) VALUES
('Roberto Almeida', '1980-05-20', 'roberto.almeida@escola.com', 'Matemática'),
('Fernanda Souza', '1985-12-14', 'fernanda.souza@escola.com', 'História'),
('Ricardo Santos', '1978-08-02', 'ricardo.santos@escola.com', 'Física'),
('Camila Lima', '1988-03-25', 'camila.lima@escola.com', 'Química'),
('Marcelo Vieira', '1982-10-30', 'marcelo.vieira@escola.com', 'Geografia');

-- 3. Inserts na tabela DISCIPLINA
INSERT INTO disciplina (nome_disciplina, carga_horaria_disciplina) VALUES
('Cálculo I', 80),
('História do Brasil', 60),
('Física Mecânica', 80),
('Química Orgânica', 60),
('Geopolítica', 40);

-- 4. Inserts na tabela TURMA (Depende de Professor e Disciplina)
INSERT INTO turma (nome_turma, id_professor, id_disciplina) VALUES
('Turma Materiais. F', 1, 1), -- Prof Roberto, Cálculo I
('Turma tech G', 1, 1), -- Prof Fernanda, História
('Turma Ed.Fisica H', 1, 1), -- Prof Ricardo, Física
('Turma Fisica I', 1, 1), -- Prof Camila, Química
('Turma Elementar logica J', 1, 1); -- Prof Marcelo, Geopolítica


-- 5. Inserts na tabela MATRICULA (Depende de Aluno e Turma)
INSERT INTO matricula (id_aluno, id_turma, data_matricula) VALUES
(1, 1, '2026-02-10'), -- Carlos na Turma A
(2, 2, '2026-02-11'), -- Ana na Turma B
(3, 3, '2026-02-12'), -- Marcos na Turma C
(4, 4, '2026-02-12'), -- Julia na Turma D
(5, 5, '2026-02-13'); -- Lucas na Turma E

-- 6. Inserts na tabela NOTAS (Depende de Matricula e Disciplina)
INSERT INTO notas (id_matricula, nota_aluno, id_disciplina) VALUES
(1, 8.50, 1), -- Nota do Carlos em Cálculo I
(2, 9.00, 2), -- Nota da Ana em História
(3, 7.25, 3), -- Nota do Marcos em Física
(4, 6.80, 4), -- Nota da Julia em Química
(5, 9.50, 5); -- Nota do Lucas em Geopolítica

-- comentarios adicionais para compreenssão do código: 