/* -------------------------------------------------------------------
   Adapted from 条线图和条形图.egp — SAS Enterprise Guide "条形图 1"
   (bar chart 1) task, generated 2021-03-25 by the repo owner.

   Original source: BASE01.'HEARTCT_中文数据'n (a SAS-Studio-hosted
   heart-CT dataset, not present in the repo as a flat file). Jenner
   bundles are self-contained, so this bundle substitutes a small
   inline mock dataset — WORK.HEARTCT — with the two columns the
   original task selects: DeathCause, Smoking. Everything from
   PROC SQL onward is the task's own generated code, apart from the
   FROM= source swap from BASE01.'HEARTCT_中文数据'n to WORK.HEARTCT.
   ------------------------------------------------------------------- */

data HEARTCT;
  length DeathCause $12;
  input DeathCause $ Smoking;
  datalines;
Cardiac 1
Cardiac 0
Stroke 1
Stroke 0
Cancer 0
Cancer 1
Cardiac 1
Other 0
Stroke 1
Other 1
;
run;

/* -------------------------------------------------------------------
   对数据集 HEARTCT 排序
   ------------------------------------------------------------------- */

PROC SQL;
	CREATE VIEW WORK.SORTTempTableSorted AS
		SELECT T.DeathCause, T.Smoking
	FROM WORK.HEARTCT as T
;
QUIT;
Axis1
	STYLE=1
	WIDTH=1
	MINOR=NONE


;
Axis2
	STYLE=1
	WIDTH=1


;




;
TITLE;
TITLE1 "条形图";
FOOTNOTE;
PROC GCHART DATA=WORK.SORTTempTableSorted
;
	VBAR
	 DeathCause
 /
	GROUP=Smoking
	CLIPREF
		SPACE=0
FRAME	TYPE=FREQ
	COUTLINE=BLACK
	RAXIS=AXIS1
	MAXIS=AXIS2
PATTERNID=MIDPOINT
;
/* -------------------------------------------------------------------
   任务代码的结尾
   ------------------------------------------------------------------- */
RUN; QUIT;
TITLE; FOOTNOTE;
