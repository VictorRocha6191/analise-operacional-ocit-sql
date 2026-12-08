-- 1. Taxa de Conversão e Pendências Gerais (Acompanhamento de KPIs)
SELECT 
    COUNT(*) AS total_inscritos,
    SUM(CASE WHEN status_confirmacao = 'Confirmado' THEN 1 ELSE 0 END) AS confirmados,
    SUM(CASE WHEN status_confirmacao = 'Pendente' THEN 1 ELSE 0 END) AS pendentes,
    ROUND(SUM(CASE WHEN status_confirmacao = 'Confirmado' THEN 1.0 ELSE 0 END) / COUNT(*) * 100, 2) AS taxa_confirmacao_pct
FROM inscricoes_ocit;

-- 2. Eficiência dos Canais de Comunicação na Recuperação de Pendências
SELECT 
    canal_contato,
    COUNT(*) AS total_acionados,
    SUM(CASE WHEN status_confirmacao = 'Confirmado' THEN 1 ELSE 0 END) AS convertidos,
    ROUND(SUM(CASE WHEN status_confirmacao = 'Confirmado' THEN 1.0 ELSE 0 END) / COUNT(*) * 100, 2) AS taxa_sucesso_pct
FROM inscricoes_ocit
GROUP BY canal_contato
ORDER BY taxa_sucesso_pct DESC;

-- 3. Engajamento por Escola e Rede de Ensino (Estudo Quantitativo)
SELECT 
    e.nome_escola,
    e.tipo_rede,
    COUNT(i.id_inscricao) AS total_alunos,
    SUM(CASE WHEN i.status_confirmacao = 'Pendente' THEN 1 ELSE 0 END) AS pendencias_abertas
FROM escolas e
JOIN inscricoes_ocit i ON e.id_escola = i.id_escola
GROUP BY e.nome_escola, e.tipo_rede
ORDER BY pendencias_abertas DESC;

-- 4. Geração de Lista Operacional para Disparo Ativo (Mailing de Pendências)
SELECT 
    i.id_inscricao,
    i.nome_aluno,
    e.nome_escola,
    i.data_inscricao,
    i.canal_contato AS ultimo_canal,
    COALESCE(CAST(i.data_ultimo_contato AS VARCHAR), 'Nunca contatado') AS status_contato
FROM inscricoes_ocit i
JOIN escolas e ON i.id_escola = e.id_escola
WHERE i.status_confirmacao = 'Pendente'
ORDER BY i.data_inscricao ASC;
