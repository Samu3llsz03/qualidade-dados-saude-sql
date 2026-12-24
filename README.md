# qualidade-dados-saude-sql
Projeto prático em SQLite para validação de censo diário e identificação física (dados fictícios).

# Qualidade de Dados em Saúde (SQL / SQLite)

Projeto prático focado em validação de censo diário e identificação física de pacientes, utilizando **SQLite** e comandos básicos de manipulação e consulta de dados (`SELECT`, `WHERE`, `UPDATE` e `DELETE`, sem uso de `JOIN`).

> **Aviso:** Todos os dados que utilizei aqui neste repositório são **100% fictícios** e foram criados por mim para fins de estudo e portfólio.

## Estrutura do Projeto
- `schema.sql`: criação das tabelas (`setores`, `leitos`, `censo_diario` e `identificacao_fisica`) e integração dos registros fictícios.
- `consultas_validacao.sql`: conjunto de consultas para auditoria e saneamento dos dados.

## O que foi validado
1. **Conferência de internados:** listagem de pacientes com status `'Internado'`.
2. **Conflito de ocupação:** verificação de registros vinculados ao leito `301`.
3. **Pendências de identificação física:** checagem de pulseira ou etiqueta de leito marcada como `'NAO'`.
4. **Atualização de status (`UPDATE`):** registro de alta para o prontuário `PRONT-007`.
5. **Limpeza de teste (`DELETE`):** remoção do registro de teste `PRONT-005`.

## Próximos passos
- Evoluir as consultas com `JOIN` para cruzar censo e identificação física em uma única view.
- Incluir agregações (`COUNT`, `GROUP BY`) para gerar indicadores de ocupação por setor.
