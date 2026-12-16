\set ON_ERROR_STOP on
\echo 'Starting PostgreSQL migration script...'

\encoding UTF8

\i development/MS/tools/database/MS/CONST/POSTGRESQL/FCM_CONST_NM_INS_MS_MC.sql
\i development/MS/tools/database/MS/CONST/POSTGRESQL/FCM_CONST_NM_INS_MS_MC_en_US.sql
\i development/MS/tools/database/MS/CONST/POSTGRESQL/FCM_CONST_NM_INS_MS_PJ.sql
\i development/MS/tools/database/MS/CONST/POSTGRESQL/FCM_CONST_NM_INS_MS_PJ_en_US.sql

\i development/MS/tools/database/MS/CONST/POSTGRESQL/MSC_APRV_DRAW_TYP.sql
\i development/MS/tools/database/MS/CONST/POSTGRESQL/MSC_COMP_DRAW_TYP.sql
\i development/MS/tools/database/MS/CONST/POSTGRESQL/MSC_CONST_DRAW_TYP.sql
\i development/MS/tools/database/MS/CONST/POSTGRESQL/MSC_CONS_DRAW_TYP.sql
\i development/MS/tools/database/MS/CONST/POSTGRESQL/MSC_EQUIP_TYP.sql
\i development/MS/tools/database/MS/CONST/POSTGRESQL/MSC_INSP_REP_TYP.sql
\i development/MS/tools/database/MS/CONST/POSTGRESQL/MSC_INST_MANUAL_TYP.sql
\i development/MS/tools/database/MS/CONST/POSTGRESQL/MSC_JIP_SLO_TYP.sql
\i development/MS/tools/database/MS/CONST/POSTGRESQL/MSC_MODEL_JP_EN_TYP.sql
\i development/MS/tools/database/MS/CONST/POSTGRESQL/MSC_SALES_COND_TYP.sql
\i development/MS/tools/database/MS/CONST/POSTGRESQL/MSC_SHIP_SP_INSTR_TYP.sql
\i development/MS/tools/database/MS/CONST/POSTGRESQL/MSC_SLO_NUM_TYP.sql
\i development/MS/tools/database/MS/CONST/POSTGRESQL/MSC_SPEC_DLV_NOTE_TYP.sql
\i development/MS/tools/database/MS/CONST/POSTGRESQL/MSC_SPEC_DOC_TYP.sql
\i development/MS/tools/database/MS/CONST/POSTGRESQL/MSC_WIT_INSP_TYP.sql


COMMIT;
\echo 'PostgreSQL migration script completed successfully.'
