-- =============================================================================
-- Meta-script psql: instala o esquema completo do LabCD (ficheiros 01 a 07).
-- Requer que a tabela auth_user já exista (criada com `python manage.py migrate`).
-- ON_ERROR_STOP garante que a execução pára imediatamente se algum script falhar.
-- =============================================================================
\set ON_ERROR_STOP on
\ir 01a_tabelas_clinicas_pacientes_medicos.sql
\ir 01b_tabelas_catalogos_dentes.sql
\ir 01c_tabelas_encomendas_trabalhos.sql
\ir 01d_tabelas_grupos_dentes.sql
\ir 01e_tabelas_materiais_media.sql
\ir 01f_tabelas_auditoria.sql
\ir 02a_funcoes_pacientes_dentes.sql
\ir 02b_funcoes_encomendas.sql
\ir 02c_funcoes_producao.sql
\ir 02d_funcoes_etapas_cancelamento.sql
\ir 03a_trg_paciente_idade.sql
\ir 03b_trg_encomenda_datas.sql
\ir 03c_trg_encomenda_historico.sql
\ir 03d_trg_encomenda_no_delete.sql
\ir 04a_vw_producao_clinica.sql
\ir 04b_vw_encomendas.sql
\ir 04c_vw_producao_materiais.sql
\ir 04d_vw_encomendas_atrasadas.sql
\ir 05a_insercoes_tipos_trabalho.sql
\ir 05b_insercoes_materiais.sql
\ir 05c_insercoes_cores.sql
\ir 05d_insercoes_dentes_fdi.sql
\ir 06a_portal_auth_perfis_acesso.sql
\ir 06b_portal_auth_notas_notificacoes.sql
\ir 06c_portal_auth_solicitacoes_mensagens.sql
\ir 06d_requisitos_cliente_etapas_estados.sql
