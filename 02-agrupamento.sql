-- 4
SELECT disciplina_id, COUNT(DISTINCT aluno_id) AS qtd_alunos
FROM matriculas
WHERE nota >= 7
GROUP BY disciplina_id
HAVING COUNT(DISTINCT aluno_id) >= 2
ORDER BY qtd_alunos DESC;
-- confere no resultado (tem mais paginas em matriculas)

-- 6
SELECT a.curso, ROUND(AVG(m.nota), 2) AS media_notas
FROM alunos a
JOIN matriculas m ON m.aluno_id = a.id
GROUP BY a.curso
ORDER BY media_notas DESC;
-- engenharia eletrica com 7.62 (confere se nao mudou na pagina 2)
