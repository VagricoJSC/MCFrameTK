\set ON_ERROR_STOP on
\echo 'Starting PostgreSQL migration script...'

\encoding UTF8

BEGIN;

DROP TABLE IF EXISTS MAM_STD_SLS_UPRI_ALL_BAK CASCADE;
DROP TABLE IF EXISTS MAM_STD_SLS_UPRI_APL_ALL_BAK CASCADE;
DROP TABLE IF EXISTS MAM_CST_SLS_UPRI_APL_ALL_BAK CASCADE;
DROP TABLE IF EXISTS MAM_CST_SLS_UPRI_ALL_BAK CASCADE;

CREATE TABLE MAM_STD_SLS_UPRI_ALL_BAK AS SELECT * FROM MAM_STD_SLS_UPRI_ALL;
CREATE TABLE MAM_STD_SLS_UPRI_APL_ALL_BAK AS SELECT * FROM MAM_STD_SLS_UPRI_APL_ALL;
CREATE TABLE MAM_CST_SLS_UPRI_APL_ALL_BAK AS SELECT * FROM MAM_CST_SLS_UPRI_APL_ALL;
CREATE TABLE MAM_CST_SLS_UPRI_ALL_BAK AS SELECT * FROM MAM_CST_SLS_UPRI_ALL;

DROP TABLE IF EXISTS MAM_STD_SLS_UPRI_ALL CASCADE;
DROP TABLE IF EXISTS MAM_STD_SLS_UPRI_APL_ALL CASCADE;
DROP TABLE IF EXISTS MAM_CST_SLS_UPRI_APL_ALL CASCADE;
DROP TABLE IF EXISTS MAM_CST_SLS_UPRI_ALL CASCADE;

DROP TABLE IF EXISTS MAM_STD_SLS_UPRI_ALL_R CASCADE;
DROP TABLE IF EXISTS MAM_STD_SLS_UPRI_APL_ALL_R CASCADE;
DROP TABLE IF EXISTS MAM_CST_SLS_UPRI_APL_ALL_R CASCADE;
DROP TABLE IF EXISTS MAM_CST_SLS_UPRI_ALL_R CASCADE;

DELETE FROM FCM_HISTORY_TABLE WHERE 
TABLE_NAME = 'mam_std_sls_upri_all'
OR TABLE_NAME = 'mam_std_sls_upri_apl_all'
OR TABLE_NAME = 'mam_cst_sls_upri_apl_all'
OR TABLE_NAME = 'mam_cst_sls_upri_all'
	;
	
\i development/MA/tools/database/MABS/postgresql_sqlfile/OBJECT/MAM_STD_SLS_UPRI_ALL.sql
--\i development/MA/tools/database/MABS/postgresql_sqlfile/OBJECT/MAM_STD_SLS_UPRI.sql
--\i development/MA/tools/database/MABS/postgresql_sqlfile/OBJECT/MAM_STD_SLS_UPRI_@S.sql
\i development/MA/tools/database/MABS/postgresql_sqlfile/OBJECT/MAM_STD_SLS_UPRI_@U.sql
\i development/MA/tools/database/MABS/postgresql_sqlfile/CO_VT/MAM_STD_SLS_UPRI_ALL_TR_K.sql
\i development/MA/tools/database/MABS/postgresql_sqlfile/HST_TAB/MAM_STD_SLS_UPRI_ALL_R.sql
\i development/MA/tools/database/MABS/postgresql_sqlfile/HST_TR/MAM_STD_SLS_UPRI_ALL_TR_R.sql
\i development/MA/tools/database/MABS/postgresql_sqlfile/other/MAM_STD_SLS_UPRI.sql
\i development/MA/tools/database/MABS/postgresql_sqlfile/other/MAM_STD_SLS_UPRI_.sql
\i development/MA/tools/database/MABS/postgresql_sqlfile/other/MAVM_STD_SLS_UPRI.sql
\i development/MA/tools/database/MABS/postgresql_sqlfile/PLSQL/MAPA_SLS_UPRI.sql
\i development/MA/tools/database/MABS/postgresql_sqlfile/U_TR/MAM_STD_SLS_UPRI_ALL_TR_U.sql
\i development/MA/tools/database/MABS/postgresql_sqlfile/CHECK/MAM_STD_SLS_UPRI_ALL_CK01.sql
\i development/MA/tools/database/MABS/postgresql_sqlfile/CHECK/MAM_STD_SLS_UPRI_ALL_CK02.sql
\i development/MA/tools/database/MABS/postgresql_sqlfile/COMMENT/MAM_STD_SLS_UPRI_ALL_comment.sql
\i development/MA/tools/database/MABS/postgresql_sqlfile/COMMENT/MAM_STD_SLS_UPRI_comment.sql
\i development/MA/tools/database/MABS/postgresql_sqlfile/COMMENT/MAM_STD_SLS_UPRI__comment.sql


\i development/MA/tools/database/MABS/postgresql_sqlfile/OBJECT/MAM_STD_SLS_UPRI_APL_ALL.sql
\i development/MA/tools/database/MABS/postgresql_sqlfile/OBJECT/MAM_STD_SLS_UPRI_APL.sql
\i development/MA/tools/database/MABS/postgresql_sqlfile/OBJECT/MAM_STD_SLS_UPRI_APL_@S.sql
\i development/MA/tools/database/MABS/postgresql_sqlfile/OBJECT/MAM_STD_SLS_UPRI_APL_@U.sql
\i development/MA/tools/database/MABS/postgresql_sqlfile/CO_VT/MAM_STD_SLS_UPRI_APL_ALL_TR_K.sql
\i development/MA/tools/database/MABS/postgresql_sqlfile/HST_TAB/MAM_STD_SLS_UPRI_APL_ALL_R.sql
\i development/MA/tools/database/MABS/postgresql_sqlfile/HST_TR/MAM_STD_SLS_UPRI_APL_ALL_TR_R.sql
\i development/MA/tools/database/MABS/postgresql_sqlfile/U_TR/MAM_STD_SLS_UPRI_APL_ALL_TR_U.sql
\i development/MA/tools/database/MABS/postgresql_sqlfile/CHECK/MAM_STD_SLS_UPRI_APL_ALL_CK01.sql
\i development/MA/tools/database/MABS/postgresql_sqlfile/CHECK/MAM_STD_SLS_UPRI_APL_ALL_CK02.sql
\i development/MA/tools/database/MABS/postgresql_sqlfile/CHECK/MAM_STD_SLS_UPRI_APL_ALL_CK03.sql
\i development/MA/tools/database/MABS/postgresql_sqlfile/COMMENT/MAM_STD_SLS_UPRI_APL_ALL_comment.sql
\i development/MA/tools/database/MABS/postgresql_sqlfile/COMMENT/MAM_STD_SLS_UPRI_APL_comment.sql


\i development/MA/tools/database/MABS/postgresql_sqlfile/OBJECT/MAM_CST_SLS_UPRI_APL_ALL.sql
\i development/MA/tools/database/MABS/postgresql_sqlfile/OBJECT/MAM_CST_SLS_UPRI_APL.sql
\i development/MA/tools/database/MABS/postgresql_sqlfile/OBJECT/MAM_CST_SLS_UPRI_APL_@S.sql
\i development/MA/tools/database/MABS/postgresql_sqlfile/OBJECT/MAM_CST_SLS_UPRI_APL_@U.sql
\i development/MA/tools/database/MABS/postgresql_sqlfile/CO_VT/MAM_CST_SLS_UPRI_APL_ALL_TR_K.sql
\i development/MA/tools/database/MABS/postgresql_sqlfile/HST_TAB/MAM_CST_SLS_UPRI_APL_ALL_R.sql
\i development/MA/tools/database/MABS/postgresql_sqlfile/HST_TR/MAM_CST_SLS_UPRI_APL_ALL_TR_R.sql
\i development/MA/tools/database/MABS/postgresql_sqlfile/U_TR/MAM_CST_SLS_UPRI_APL_ALL_TR_U.sql
\i development/MA/tools/database/MABS/postgresql_sqlfile/CHECK/MAM_CST_SLS_UPRI_APL_ALL_CK01.sql
\i development/MA/tools/database/MABS/postgresql_sqlfile/CHECK/MAM_CST_SLS_UPRI_APL_ALL_CK02.sql
\i development/MA/tools/database/MABS/postgresql_sqlfile/CHECK/MAM_CST_SLS_UPRI_APL_ALL_CK03.sql
\i development/MA/tools/database/MABS/postgresql_sqlfile/CHECK/MAM_CST_SLS_UPRI_APL_ALL_CK04.sql
\i development/MA/tools/database/MABS/postgresql_sqlfile/COMMENT/MAM_CST_SLS_UPRI_APL_ALL_comment.sql
\i development/MA/tools/database/MABS/postgresql_sqlfile/COMMENT/MAM_CST_SLS_UPRI_APL_comment.sql



\i development/MA/tools/database/MABS/postgresql_sqlfile/OBJECT/MAM_CST_SLS_UPRI_ALL.sql
--\i development/MA/tools/database/MABS/postgresql_sqlfile/OBJECT/MAM_CST_SLS_UPRI.sql
--\i development/MA/tools/database/MABS/postgresql_sqlfile/OBJECT/MAM_CST_SLS_UPRI_@S.sql
\i development/MA/tools/database/MABS/postgresql_sqlfile/OBJECT/MAM_CST_SLS_UPRI_@U.sql
\i development/MA/tools/database/MABS/postgresql_sqlfile/CO_VT/MAM_CST_SLS_UPRI_ALL_TR_K.sql
\i development/MA/tools/database/MABS/postgresql_sqlfile/HST_TAB/MAM_CST_SLS_UPRI_ALL_R.sql
\i development/MA/tools/database/MABS/postgresql_sqlfile/HST_TR/MAM_CST_SLS_UPRI_ALL_TR_R.sql
\i development/MA/tools/database/MABS/postgresql_sqlfile/other/MAM_CST_SLS_UPRI.sql
\i development/MA/tools/database/MABS/postgresql_sqlfile/other/MAM_CST_SLS_UPRI_.sql
\i development/MA/tools/database/MABS/postgresql_sqlfile/other/MAVM_CST_SLS_UPRI.sql
\i development/MA/tools/database/MABS/postgresql_sqlfile/U_TR/MAM_CST_SLS_UPRI_ALL_TR_U.sql
\i development/MA/tools/database/MABS/postgresql_sqlfile/CHECK/MAM_CST_SLS_UPRI_ALL_CK01.sql
\i development/MA/tools/database/MABS/postgresql_sqlfile/CHECK/MAM_CST_SLS_UPRI_ALL_CK02.sql
\i development/MA/tools/database/MABS/postgresql_sqlfile/CHECK/MAM_CST_SLS_UPRI_ALL_CK03.sql
\i development/MA/tools/database/MABS/postgresql_sqlfile/COMMENT/MAM_CST_SLS_UPRI_ALL_comment.sql
\i development/MA/tools/database/MABS/postgresql_sqlfile/COMMENT/MAM_CST_SLS_UPRI_comment.sql
\i development/MA/tools/database/MABS/postgresql_sqlfile/COMMENT/MAM_CST_SLS_UPRI__comment.sql


--MAM_STD_SLS_UPRI_ALL
INSERT INTO MAM_STD_SLS_UPRI_ALL (
itm_cd
, itm_sub1
, itm_sub2
, itm_sub3
, unit_cd
, lot_qty
, cur_cd
, wg_cd
, st_dt
, co_cd
, end_dt
, upri
, upri_bf
, sub_upri1
, sub_upri2
, sub_upri3
, not_cost_flg
, memo1
, memo2
, memo3
, del_flg
, del_usr_id
, del_usr_nm
, del_ts
, ins_usr_id
, ins_usr_nm
, ins_ts
, ins_func_id
, upd_cntr
, upd_usr_id
, upd_usr_nm
, upd_ts
, upd_func_id
, upd_srv_req_no
)
SELECT
itm_cd
, itm_sub1
, itm_sub2
, itm_sub3
, unit_cd
, lot_qty
, cur_cd
, wg_cd
, st_dt
, co_cd
, end_dt
, upri
, upri_bf
, sub_upri1
, sub_upri2
, sub_upri3
, not_cost_flg
, memo1
, memo2
, memo3
, del_flg
, del_usr_id
, del_usr_nm
, del_ts
, ins_usr_id
, ins_usr_nm
, ins_ts
, ins_func_id
, upd_cntr
, upd_usr_id
, upd_usr_nm
, upd_ts
, upd_func_id
, upd_srv_req_no
FROM MAM_STD_SLS_UPRI_ALL_BAK;

--MAM_STD_SLS_UPRI_APL_ALL
INSERT INTO MAM_STD_SLS_UPRI_APL_ALL (
itm_cd
, itm_sub1
, itm_sub2
, itm_sub3
, unit_cd
, lot_qty
, cur_cd
, wg_cd
, st_dt
, co_cd
, end_dt
, upri
, upri_bf
, sub_upri1
, sub_upri2
, sub_upri3
, not_cost_flg
, memo1
, memo2
, memo3
, del_flg
, del_usr_id
, del_usr_nm
, del_ts
, ins_usr_id
, ins_usr_nm
, ins_ts
, ins_func_id
, upd_cntr
, upd_usr_id
, upd_usr_nm
, upd_ts
, upd_func_id
, upd_srv_req_no
, apl_no
, st_dt_bf
, aprv_no
, ref_flg
, mst_apl_memo
)
SELECT
itm_cd
, itm_sub1
, itm_sub2
, itm_sub3
, unit_cd
, lot_qty
, cur_cd
, wg_cd
, st_dt
, co_cd
, end_dt
, upri
, upri_bf
, sub_upri1
, sub_upri2
, sub_upri3
, not_cost_flg
, memo1
, memo2
, memo3
, del_flg
, del_usr_id
, del_usr_nm
, del_ts
, ins_usr_id
, ins_usr_nm
, ins_ts
, ins_func_id
, upd_cntr
, upd_usr_id
, upd_usr_nm
, upd_ts
, upd_func_id
, upd_srv_req_no
, apl_no
, st_dt_bf
, aprv_no
, ref_flg
, mst_apl_memo
FROM MAM_STD_SLS_UPRI_APL_ALL_BAK;


--MAM_CST_SLS_UPRI_APL_ALL
INSERT INTO MAM_CST_SLS_UPRI_APL_ALL (
cst_cd
, dlv_cd
, dest_cd1
, dest_cd2
, dest_cd3
, sls_upri_grp_cd
, itm_cd
, itm_sub1
, itm_sub2
, itm_sub3
, unit_cd
, lot_qty
, cur_cd
, wg_cd
, st_dt
, co_cd
, end_dt
, upri
, upri_bf
, interim_flg
, upri_rate
, upri_rate_bf
, sub_upri1
, sub_upri2
, sub_upri3
, not_cost_flg
, memo1
, memo2
, memo3
, del_flg
, del_usr_id
, del_usr_nm
, del_ts
, ins_usr_id
, ins_usr_nm
, ins_ts
, ins_func_id
, upd_cntr
, upd_usr_id
, upd_usr_nm
, upd_ts
, upd_func_id
, upd_srv_req_no
, apl_no
, st_dt_bf
, aprv_no
, ref_flg
, mst_apl_memo
)
SELECT
cst_cd
, dlv_cd
, dest_cd1
, dest_cd2
, dest_cd3
, sls_upri_grp_cd
, itm_cd
, itm_sub1
, itm_sub2
, itm_sub3
, unit_cd
, lot_qty
, cur_cd
, wg_cd
, st_dt
, co_cd
, end_dt
, upri
, upri_bf
, interim_flg
, upri_rate
, upri_rate_bf
, sub_upri1
, sub_upri2
, sub_upri3
, not_cost_flg
, memo1
, memo2
, memo3
, del_flg
, del_usr_id
, del_usr_nm
, del_ts
, ins_usr_id
, ins_usr_nm
, ins_ts
, ins_func_id
, upd_cntr
, upd_usr_id
, upd_usr_nm
, upd_ts
, upd_func_id
, upd_srv_req_no
, apl_no
, st_dt_bf
, aprv_no
, ref_flg
, mst_apl_memo
FROM MAM_CST_SLS_UPRI_APL_ALL_BAK;

--MAM_CST_SLS_UPRI_ALL
INSERT INTO MAM_CST_SLS_UPRI_ALL (
cst_cd
, dlv_cd
, dest_cd1
, dest_cd2
, dest_cd3
, sls_upri_grp_cd
, itm_cd
, itm_sub1
, itm_sub2
, itm_sub3
, unit_cd
, lot_qty
, cur_cd
, wg_cd
, st_dt
, co_cd
, end_dt
, upri
, upri_bf
, interim_flg
, upri_rate
, upri_rate_bf
, sub_upri1
, sub_upri2
, sub_upri3
, not_cost_flg
, memo1
, memo2
, memo3
, del_flg
, del_usr_id
, del_usr_nm
, del_ts
, ins_usr_id
, ins_usr_nm
, ins_ts
, ins_func_id
, upd_cntr
, upd_usr_id
, upd_usr_nm
, upd_ts
, upd_func_id
, upd_srv_req_no
)
SELECT
cst_cd
, dlv_cd
, dest_cd1
, dest_cd2
, dest_cd3
, sls_upri_grp_cd
, itm_cd
, itm_sub1
, itm_sub2
, itm_sub3
, unit_cd
, lot_qty
, cur_cd
, wg_cd
, st_dt
, co_cd
, end_dt
, upri
, upri_bf
, interim_flg
, upri_rate
, upri_rate_bf
, sub_upri1
, sub_upri2
, sub_upri3
, not_cost_flg
, memo1
, memo2
, memo3
, del_flg
, del_usr_id
, del_usr_nm
, del_ts
, ins_usr_id
, ins_usr_nm
, ins_ts
, ins_func_id
, upd_cntr
, upd_usr_id
, upd_usr_nm
, upd_ts
, upd_func_id
, upd_srv_req_no
FROM MAM_CST_SLS_UPRI_ALL_BAK;


COMMIT;
\echo 'PostgreSQL migration script completed successfully.'
