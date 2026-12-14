// FMSE PANEL_EI
package mcframe.clientMSBB.MSBBPA0020;

import java.awt.*;
import java.util.ArrayList;
import java.util.List;
import mcframe.clientCore.beans.action.*;
import mcframe.clientCore.beans.combobox.*;
import mcframe.clientCore.beans.*;
import mcframe.clientCore.event.*;
import mcframe.commonCore.lang.*;
import mcframe.commonCore.notice.*;
import mcframe.commonCore.container.*;
import mcframe.commonCore.container.MCRow.Status;
import mcframe.commonCore.container.MCList.SortType;
import mcframe.clientCore.beans.table.*;
import mcframe.clientCore.beans.tree.*;
import mcframe.clientCore.container.MCConstRow;
import mcframe.clientCore.beans.list.MCLinkBeans;
import mcframe.commonCore.annotation.EI;
import mcframe.clientFXBA.FXBAP0130.*;
import mcframe.clientMAUB.MAUBP0030.*;
import mcframe.clientMAUB.MAUBP5030.*;

import mcframe.commonMA.constant.*;
import mcframe.commonMAUC.MAUCC2010.MAUCC_RowMapperWith;
import mcframe.clientMAUC.MAUCP0040.MAUCP_AppScreenOpener;
import mcframe.clientMAUD.MAUDP0080.MAUDP_CellConfig;
import static mcframe.commonMA.notice.MA_Msg.*;
import static mcframe.commonMAUA.MAUAC0010.MAUAC_List.*;
import static mcframe.commonMAUD.MAUDC0120.MAUDC_ListLogicBase.*;
import static mcframe.clientMAUC.MAUCP0010.MAUCP_MCDataUtil.*;
import static mcframe.clientMAUC.MAUCP0020.MAUCP_AppSys.*;
import mcframe.commonMB.constant.*;
import static mcframe.commonMB.notice.MB_Msg.*;
//import static mcframe.commonMBUA.MBUAC0010.MBUAC_List.*;
import static mcframe.commonMBUD.MBUDC0120.MBUDC_ListLogicBase.*;
import static mcframe.clientMBUC.MBUCP0010.MBUCP_MCDataUtil.*;
import mcframe.commonMS.constant.*;
import static mcframe.commonMS.notice.MS_Msg.*;
import static mcframe.commonMSUA.MSUAC0010.MSUAC_List.*;

//FMCB IMPORT START
import mcframe.clientMSBB.MSBBP1210.MSBBP_SloReg;
//FMCB IMPORT END

/**
 * 画面"MSBBPA_ShipItmCompSrch"パネルクラスです。<p>
 *
 * 実装仕様書から自動生成されるクラスです。
 */
@EI
public class MSBBPA_ShipItmCompSrch extends MSBBPA_ShipItmCompSrch_MC {

	/**
	 * コンストラクタです。通常の画面として作成するときに使用します。
	 */
	public MSBBPA_ShipItmCompSrch() {
		super();
	}

	/**
	 * コンストラクタです。埋込カラムとして作成するときに使用します。
	 *
	 * @param name 対応するInnerRow項目名
	 */
	public MSBBPA_ShipItmCompSrch(String name) {
		super(name);
	}

	public class MS_MSBBLA0020_Srch01Bridge extends MSBBPA_ShipItmCompSrch_MC.MS_MSBBLA0020_Srch01Bridge {
	}

//FMCB CUSTOM START
	protected MSBBP_SloReg sloRegPanel = null;
	
	private int sloHdrQty = 1;
	
	/**
	 * Panel[Btn]のボタン[select_all]の押下時の処理
	 */
	@Override
	public void doBtn_select_all(MCEventInfo info) {
		doSelectAll(RsltTable);
	}

	/**
	 * Panel[Btn]のボタン[deselect_all]の押下時の処理
	 */
	@Override
	public void doBtn_deselect_all(MCEventInfo info) {
		doDeselectAll(RsltTable);
	}

	/**
	 * Panel[Btn]のボタン[rgst]の押下時の処理
	 */
	@Override
	public void doBtn_rgst(MCEventInfo info) {
		MSBBP_SloReg sloRegPanel = getTargetPanel();
		if (sloRegPanel == null) {
			return;
		}
		
		// 受注登録の明細一覧を更新
		// MCTable<?> sloDtlTable = sloRegPanel.getDtlTable();
		// updateSloDtlTable(sloDtlTable);
		
		// 画面をクローズ
		statusClear();
		requestCloseWindow();
	}
	

	/**
	 * [MS_MSBBLA0020_Srch01]の定型処理のInnerClass
	 */
	protected class MS_MSBBLA0020_Srch01Caller<P extends MSBBPA_ShipItmCompSrch, B extends MS_MSBBLA0020_Srch01Bridge> extends mcframe.clientMAUD.MAUDP0010.MAUDP_Searcher<P, B> {

		protected MS_MSBBLA0020_Srch01Caller(P p, B b) {
			super(p, b);
		}
		
	}

	@Override
	protected void setCellConfig() {
		super.setCellConfig();
		RsltTable.setCellConfig(new RsltTableCellConfig());
	}
	
	/**
	 * Panel[Ctrl]のボタン[ctrl_Ope_srch]の押下時の処理
	 */
	@Override
	public void doCtrl_ctrl_Ope_srch(MCEventInfo info) {
		callMS_MSBBLA0020_Srch01();
	}
	
	/**
	 * 表示元画面を取得する。
	 *
	 * @return 表示元画面
	 */
	protected MSBBP_SloReg getTargetPanel() {
		if (sloRegPanel == null) {
			// 呼び出し元画面の取得
			MCRootPanel p = null;
			try {
				p = getParentPanel();
			}
			catch (Exception pe) {
				throw new MCAppException(pe, MSBEP0017, getModuleID(), getScreenID());
			}

			// 取得チェック
			if (p == null) {
				throw new MCAppException(MSBEP0017, getModuleID(), getScreenID());
			}
			else if (!(p instanceof MSBBP_SloReg)) {
				throw new MCAppException(MSBEP0018, getModuleID(), getScreenID(), p.getClass().getName());
			}
			else {
				sloRegPanel = (MSBBP_SloReg) p;
			}
		}

		return sloRegPanel;
	}
	
	/**
	 * 呼び元（受注登録）の明細テーブルにデータを反映
	 * @param sloDtlTable
	 */
	protected void updateSloDtlTable(MCTable<?> sloDtlTable) {
		// 品目
		MCList<RsltR> list = MCList.create(RsltR.class);
		RsltTable.getList().forEach(i -> {
			if (i.check()) {
				list.add(i);
			}
		});
		
		if (list.isEmpty()) {
			return;
		}
		
		MSBBP_SloReg sloRegPanel = getTargetPanel();
		
		// 現在のデータをクリア
		sloDtlTable.clear();
		
		addProdRowToSloDtlTable(sloDtlTable, list, sloRegPanel);
		addItmRowsToSloDtlTable(sloDtlTable, list, sloRegPanel);
		
		sloDtlTable.selectLeftmostColumn(0);
		sloDtlTable.fillSpace();
	}

	/**
	 * 構成品目に対応する行を受注明細テーブルに追加
	 * @param sloDtlTable
	 * @param list
	 * @param sloRegPanel
	 */
	private void addItmRowsToSloDtlTable(MCTable<?> sloDtlTable, MCList<RsltR> list, MSBBP_SloReg sloRegPanel) {
		// 構成品目（子品目）の行を追加
		for (int i = 0; i < list.size(); i ++) {
			if (sloDtlTable.getRow(i + 1) == null) {
				insertRow(sloDtlTable);
			}
			
			RsltR row = list.get(i);
			
			// 品目CD
			Comparable<?> obj = row.getValueNE("chd_itm_p");
			if (obj instanceof mcframe.clientMAUB.MAUBP5030.ItmR) {
				mcframe.clientMAUB.MAUBP5030.ItmR itmR = (mcframe.clientMAUB.MAUBP5030.ItmR)obj;
				String itmCd = itmR.itm_cd();
				sloRegPanel.setValueEx(sloRegPanel.columnDtl_itm_cd, i + 1, itmCd);
				sloRegPanel.setValueEx(sloRegPanel.columnDtl_itm_sub1, i + 1, itmR.itm_sub1());
				sloRegPanel.setValueEx(sloRegPanel.columnDtl_itm_sub2, i + 1, itmR.itm_sub2());
				sloRegPanel.setValueEx(sloRegPanel.columnDtl_itm_sub3, i + 1, itmR.itm_sub3());
			}
			
			// 数量
			sloRegPanel.setValueEx(sloRegPanel.columnDtl_trd_unit_qty, i + 1, row.qty().multiply(sloHdrQty));
			sloRegPanel.setValueEx(sloRegPanel.columnDtl_bill_crryovr_times, 0, MCNumber.ONE);
		}
	}

	/**
	 * 製品に対応する行を受注明細テーブルに追加
	 * @param sloDtlTable
	 * @param list
	 * @param sloRegPanel
	 */
	private void addProdRowToSloDtlTable(MCTable<?> sloDtlTable, MCList<RsltR> list, MSBBP_SloReg sloRegPanel) {
		// 製品の1行を追加
		if (sloDtlTable.getRow(0) == null) {
			insertRow(sloDtlTable);
		}
		RsltR firstRow = list.get(0);
		
		// 品目CD
		Comparable<?> parentItmObj = firstRow.getValueNE("par_itm_p");
		if (parentItmObj instanceof mcframe.clientMAUB.MAUBP5030.ItmR) {
			mcframe.clientMAUB.MAUBP5030.ItmR itmR = (mcframe.clientMAUB.MAUBP5030.ItmR)parentItmObj;
			String itmCd = itmR.itm_cd();
			sloRegPanel.setValueEx(sloRegPanel.columnDtl_itm_cd, 0, itmCd);
			sloRegPanel.setValueEx(sloRegPanel.columnDtl_itm_sub1, 0, itmR.itm_sub1());
			sloRegPanel.setValueEx(sloRegPanel.columnDtl_itm_sub2, 0, itmR.itm_sub2());
			sloRegPanel.setValueEx(sloRegPanel.columnDtl_itm_sub3, 0, itmR.itm_sub3());
			sloRegPanel.setValueEx(sloRegPanel.columnDtl_itm_sub3, 0, itmR.itm_sub3());
			sloRegPanel.setValueEx(sloRegPanel.columnDtl_bill_crryovr_times, 0, MCNumber.ONE);
		}

		// 数量
		sloRegPanel.setValueEx(sloRegPanel.columnDtl_trd_unit_qty, 0, MCNumber.ONE);
	}
	
	@Override
	protected void initByScreenParam(String openTyp, MCRow bind, Object... param) {
		super.initByScreenParam(openTyp, bind, param);

		if (T1 == openTyp) {
			Cnd_par_itm_cd.setValue(bind.getStringNE("par_itm_cd"));
			setValueEx(Cnd_par_itm_sub1, bind.getStringNE("par_itm_sub1"));
			setValueEx(Cnd_par_itm_sub2, bind.getStringNE("par_itm_sub2"));
			setValueEx(Cnd_par_itm_sub3, bind.getStringNE("par_itm_sub3"));
			setValueEx(Cnd_par_itm_nm, bind.getStringNE("par_itm_nm"));
			setValueEx(Cnd_surv_line_qty, bind.getValueNE("surv_line_qty"));
			setValueEx(Cnd_diameter, bind.getValueNE("diameter"));
			
			MCNumber hdrQty = bind.getNumberNE("hdr_qty");
			if (!isNull(hdrQty)) {
				sloHdrQty = hdrQty.intValue();
			}
			
			// 検索実行
			if (getTargetPanel().isSrch(openTyp, bind, param)) {
				addDoBehind(Ctrl_ctrl_PPanel.Ope_srch);
			}			
		}
	}
	
	/**
	 * 一覧表内セル制御
	 */
	protected class RsltTableCellConfig extends MAUDP_CellConfig {
		@Override
		public MCMode getPriorMode(int index, MCColumnConfig column, MCTable table) {
			if (column == columnRslt_check) {
				RsltR r = (RsltR) table.getBaseTable().getRow(index);
				if (r.body_flg()) {
					r.check(true);
					return MCMode.READ_ONLY;
				}
			}
			
			return super.getPriorMode(index, column, table);
		}
	}
	
	@Override
	public void setRsltL(MCList<RsltR> list) {
	    if (list != null) {
	        for (RsltR r : list) {
	            if (r.comp_flg()) {
	                r.check(true);
	            }
	        }
	    }

	    super.setRsltL(list);
	}
	
	
//FMCB CUSTOM END
}