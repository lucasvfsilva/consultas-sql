-- 5
SELECT a.nome AS aluno, d.nome AS disciplina, m.nota
FROM matriculas m
JOIN alunos a ON a.id = m.aluno_id
JOIN disciplinas d ON d.id = m.disciplina_id
WHERE a.curso = 'Engenharia Elétrica'
ORDER BY m.nota DESC;
-- confere total de linhas e o 1o lugar no resultado

-- 8
SELECT DISTINCT a.nome
FROM alunos a
JOIN matriculas m ON m.aluno_id = a.id
WHERE m.nota > (
    SELECT MAX(nota)
    FROM matriculas
    WHERE aluno_id = 2
);
-- eduarda melo aparece na 1a pagina (10.0 > 9.0), confere o resto nas outras paginas