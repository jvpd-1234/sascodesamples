data cttrind12;
  input usubjid $ AEVAL $ AREGION $ PARAMCD $ AVISITN CUM aval;
  datalines;
S01 INV BODY SUMLD 1 4 20
S01 INV BODY SUMLD 2 5 25
S01 INV BRAIN SUMLD 1 2 10
S01 INV BRAIN SUMLD 2 3 12
S01 INV BRAIN SUMLD 3 1 9
S02 INV BRAIN SUMLD 1 1 7
S02 INV BRAIN SUMLD 2 2 8
;
run;


DATA  cttrind1;
SET  cttrind12;
by  usubjid AEVAL AREGION  PARAMCD AVISITN ;
 RETAIN CUM3 AVALT; 
  
  IF FIRST.parAMCD THEN CUM3=CUM ;
  ELSE CUM3= CUM3 + CUM ;* cum3  + CUM2  ;

  
  IF FIRST.parAMCD THEN avalt=aval ;
  ELSE avalt= avalt + aval;* cum3  + CUM2  ;
 
 retain counter;
 
 if first.parAMCD then counter = 1;
 else counter = counter + 1;

run;

proc print data=cttrind1;
run;
