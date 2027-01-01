-- 1
SELECT nome, ano_ingresso
FROM alunos
WHERE curso = 'Ciência da Computação'
ORDER BY ano_ingresso DESC;
-- 4 alunos, eduarda melo entrou por ultimo (2024)

-- 2
SELECT COUNT(DISTINCT curso) AS total_cursos
FROM alunos
WHERE ano_ingresso >= 2023;