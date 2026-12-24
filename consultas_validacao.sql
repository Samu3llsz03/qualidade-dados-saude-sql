-- Conferir internados.
select * from censo_diario where status_paciente = 'Internado';

-- Verificar conflito.
select * from  censo_diario where id_leito = 301;

-- Checar pendências de identificação física.
select * from identificacao_fisica WHERE pulseira_ok = 'NAO' or etiqueta_leito_ok = 'NAO';

-- Atualizar status de alta pelo prontuário PRONT-007
UPDATE censo_diario 
set  status_paciente = 'Alta'
WHERE prontuario = 'PRONT-007';

-- Remover registro de teste
DELETE from censo_diario WHERE prontuario = 'PRONT-005';