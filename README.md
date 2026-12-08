# 📊 Análise Operacional e Gestão de Inscritos — OCIT (SQL)

## 🎯 Contexto do Projeto
Durante a organização da **Olimpíada de Ciência de Itapeva (OCIT - UNESP)**, estruturei este banco de dados relacional e consultas em **SQL** para apoiar a frente de Gestão de Operações no acompanhamento de inscrições, eficiência de canais de comunicação e geração de listas de contato para participantes pendentes.

## 📂 Estrutura do Repositório
* `01_schema_ocit.sql`: Criação das tabelas relacionais (`escolas` e `inscricoes_ocit`) e carga de dados estruturados.
* `02_queries_operacionais.sql`: Consultas analíticas para monitoramento de KPIs e extração de mailings operacionais.

## 🔍 Principais Análises Desenvolvidas
1. **Taxa de Conversão e Pendências:** Cálculo percentual de confirmações vs. inscrições em aberto.
2. **Eficiência por Canal de Contato:** Comparação de conversão entre WhatsApp, E-mail e contato direto com escolas.
3. **Segmentação por Instituição:** Cruzamento (`JOIN`) entre escolas públicas/privadas e volume de pendências.
4. **Lista Operacional de Disparo:** Ordenação priorizada de alunos pendentes para acionamento ativo da equipe.
