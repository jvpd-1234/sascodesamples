
%MACRO FRET  (DIN,INP,wh,tin);

proc freq data=&DIN;
tables &INP /list nocol nocum nopercent norow  missing;
&wh ;
&tin ;
run;
title"";
%MEND;

data work.cls;
  set sashelp.class;
run;

%FRET(work.cls, sex*age, , title "FRET on sashelp.class");
