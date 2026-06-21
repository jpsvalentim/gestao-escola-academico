-- aluno
create table aluno(
    id_aluno int primary key auto_increment,
    nome_aluno VARCHAR(100) not null,
    dtnsc_aluno DATE not null,
    email_aluno VARCHAR(100) not null
);

-- professor
create table professor(
    id_professor int primary key auto_increment,
    nome_professor VARCHAR(100) not null,
    dtnsc_professor DATE not null,
    email_professor VARCHAR(100) not null,
    especialidade_professor VARCHAR(100) not null
);

-- disciplina
create table disciplina(
    id_disciplina int primary key auto_increment,
    nome_disciplina VARCHAR(100) not null,
    carga_horaria_disciplina int not null

); 

-- turmas - um professor para uma turma
create table turma(
    id_turma int primary key auto_increment,
    nome_turma VARCHAR(100) not null,
    id_professor int not null,
    id_disciplina int not null,
    foreign key (id_professor) references professor(id_professor),
    foreign key (id_disciplina) references disciplina(id_disciplina)

);

-- matiricula - n para n
create table matricula(

    id_matricula int primary key auto_increment,
    id_aluno int not null,
    id_turma int not null,  
    data_matricula DATE not null,
    foreign key (id_aluno) references aluno(id_aluno),
    foreign key (id_turma) references turma(id_turma)

);

-- notas -- dependente da matricula
create table notas(
    id_nota int primary key auto_increment,
    id_matricula int not null,
    nota_aluno DECIMAL(5,2),
    id_disciplina int not null,
    foreign key (id_matricula) references matricula(id_matricula),
    foreign key (id_disciplina) references disciplina(id_disciplina)
);

