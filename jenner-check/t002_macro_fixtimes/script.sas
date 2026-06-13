*******************************************************************************;
* Source: scripts/prepare-cfs-for-nsrr.sas (verbatim).
*   fixtimes macro definition is lines 553-562.
*   callers are weekday DAYSLP and DAYWAKE (lines 604-605) and weekend
*   ENDSLP and ENDWAKE (lines 634-635), invoked here in one DATA step.
* The macro converts a 24-hour clock time collected as a plain integer
* such as 2230 for half past ten at night into a SAS time value.
*******************************************************************************;
%macro fixtimes(varin,varout);
        if &varin >=0 then do;
                 &varin.c = trim(left(put(&varin, 8. )));
                 &varout = input(substr(trim(left(reverse(substr(trim(left(reverse(&varin.c)!! '0000' )), 1 , 4 )))), 1 , 2 )
                                   !! ':' !! substr(trim(left(reverse(substr(trim(left(reverse(&varin.c)!! '0000' )), 1 , 4 )))), 3 , 2 ), time5. );
        end;
        format &varout time5. ;
        drop &varin.c;
%mend ;

data selfreport_times_fixed;
  set selfreport_times;
  %fixtimes(DAYSLP ,DAYSLP_time);
  %fixtimes(DAYWAKE ,DAYWAKE_time);
  %fixtimes(ENDSLP ,ENDSLP_time);
  %fixtimes(ENDWAKE ,ENDWAKE_time);
run;

proc print data=selfreport_times_fixed;
  var nsrrid DAYSLP DAYSLP_time DAYWAKE DAYWAKE_time ENDSLP ENDSLP_time ENDWAKE ENDWAKE_time;
run;
