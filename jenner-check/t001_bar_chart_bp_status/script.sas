/* -------------------------------------------------------------------
   Adapted from 条线图和条形图.egp — SAS Enterprise Guide "条形图"
   (bar chart) task, generated 2021-03-25 by the repo owner.

   Original source: BASE01.'HEARTCT_中文数据'n (a SAS-Studio-hosted
   heart-CT dataset, not present in the repo as a flat file). Jenner
   bundles are self-contained, so this bundle substitutes a small
   inline mock dataset — WORK.HEARTCT — with the three columns the
   original task selects: DeathCause, Cholesterol, BP_Status.
   Everything from PROC SORT onward is the task's own generated code,
   apart from the DATA= source swap from BASE01.'HEARTCT_中文数据'n
   to WORK.HEARTCT.
   ------------------------------------------------------------------- */

data HEARTCT;
  length DeathCause $12 BP_Status $10;
  input DeathCause $ Cholesterol BP_Status $;
  datalines;
Cardiac 210 High
Cardiac 195 Normal
Stroke 240 High
Stroke 220 Normal
Cancer 180 Normal
Cancer 205 High
Cardiac 230 High
Other 175 Normal
Stroke 250 High
Other 200 Normal
;
run;

/* -------------------------------------------------------------------
   对数据集 HEARTCT 排序
   ------------------------------------------------------------------- */
PROC SORT
	DATA=WORK.HEARTCT(KEEP=DeathCause Cholesterol BP_Status)
	OUT=WORK.SORTTempTableSorted
	;
	BY BP_Status;
RUN;
Axis1
	STYLE=1
	WIDTH=1
	MINOR=NONE


;
Axis2
	STYLE=1
	WIDTH=1


;
TITLE;
TITLE1 "条形图";
FOOTNOTE;
PROC GCHART DATA=WORK.SORTTempTableSorted
;
	VBAR
	 DeathCause
 /
	SUMVAR=Cholesterol
	CLIPREF
FRAME	TYPE=SUM
	NOLEGEND
	COUTLINE=BLACK
	RAXIS=AXIS1
	MAXIS=AXIS2
PATTERNID=MIDPOINT
;
	BY BP_Status;
/* -------------------------------------------------------------------
   任务代码的结尾
   ------------------------------------------------------------------- */
RUN; QUIT;
TITLE; FOOTNOTE;
