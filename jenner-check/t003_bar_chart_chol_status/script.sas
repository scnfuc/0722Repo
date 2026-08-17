/* -------------------------------------------------------------------
   Adapted from 条线图和条形图.egp — SAS Enterprise Guide "条形图 2"
   (bar chart 2 / bar chart wizard) task, generated 2021-03-25 by the
   repo owner.

   Original source: BASE01.'HEARTCT_中文数据'n (a SAS-Studio-hosted
   heart-CT dataset, not present in the repo as a flat file). Jenner
   bundles are self-contained, so this bundle substitutes a small
   inline mock dataset — WORK.HEARTCT — with the two columns the
   original task selects: Chol_Status, Systolic. Everything from
   PROC SQL onward is the task's own generated code, apart from the
   FROM= source swap from BASE01.'HEARTCT_中文数据'n to WORK.HEARTCT.
   ------------------------------------------------------------------- */

data HEARTCT;
  length Chol_Status $10;
  input Chol_Status $ Systolic;
  datalines;
High 142
Normal 128
High 168
Normal 150
Normal 118
High 135
High 155
Normal 122
High 172
Normal 140
;
run;

/* -------------------------------------------------------------------
   对数据集 HEARTCT 排序
   ------------------------------------------------------------------- */

PROC SQL;
	CREATE VIEW WORK.SORTTempTableSorted AS
		SELECT T.Chol_Status, T.Systolic
	FROM WORK.HEARTCT as T
;
QUIT;
Axis1
	STYLE=1
	WIDTH=1
	MINOR=
	(NUMBER=1
	)


;
Axis2
	STYLE=1
	WIDTH=1


;
TITLE;
TITLE1 "条形图向导";
FOOTNOTE;
FOOTNOTE2 "通过条形图向导创建的图形";
PROC GCHART DATA=WORK.SORTTempTableSorted
;
	VBAR
	 Chol_Status
 /
	SUMVAR=Systolic
	CLIPREF
FRAME	TYPE=SUM
	COUTLINE=BLACK
	RAXIS=AXIS1
	MAXIS=AXIS2
;
/* -------------------------------------------------------------------
   任务代码的结尾
   ------------------------------------------------------------------- */
RUN; QUIT;
TITLE; FOOTNOTE;
