libname adamdata (work);

data adamdata.TRIND1;
  length USUBJID $4 PARCAT1 PARCAT2 $10 ORGAN AVISIT AREGION AEVAL $20;
  input USUBJID $ TRTSDT :date9. PARCAT1 $ PARCAT2 $ AEVAL $ AREGION $ ADT :date9. AVISITN AVAL ORGAN $ ;
  AVISIT=cats('Visit ',AVISITN);
  format TRTSDT ADT date9.;
  datalines;
S01 01JAN2020 TARGET LESIONS INV BRAIN 10JAN2020 1 10 LIVER
S01 01JAN2020 TARGET LESIONS INV BRAIN 12JAN2020 1 5 LUNG
S01 01JAN2020 TARGET LESIONS INV BRAIN 10FEB2020 2 8 LIVER
S01 01JAN2020 TARGET LESIONS INV BRAIN 11FEB2020 2 4 LYMPH_NODE
S02 05JAN2020 TARGET LESIONS INV BODY 15JAN2020 1 7 LIVER
;
run;

 Proc SQL;
  Create table work.SUMLD_3a as
  Select distinct
      USUBJID
    , TRTSDT
    , PARCAT1
    , "DERIVED" as PARCAT2 /* same as paracat2=derived*/ 
    , AEVAL
    , AREGION
    , "SUMLD3" as PARAMCD
    , "Sum of Lesion Diameters (mm) Base = Baseline without Lymph Nodes" as PARAM
    , adt as odt /*same as odt =adt */
    , max(ADT) as ADT format=date9. /* max date across visit*/ 
    , calculated ADT - TRTSDT + (calculated ADT >= TRTSDT) as ADY /* calculate ady within the date */ 
    , AVISIT
    , AVISITN
    , sum(AVAL) as AVAL
  From adamdata.TRIND1 /*12788 and 30 vars*/ 
  Where PARCAT1 = "TARGET" and PARCAT2 = "LESIONS" and index(ORGAN,"LYMPH NODE") = 0 /*subsets to 6303*/ 
  Group by USUBJID, AEVAL, AREGION, AVISITN
  ;
Quit;

proc print data=work.SUMLD_3a;
run;
