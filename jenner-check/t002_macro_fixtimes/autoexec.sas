options obs=100;

*******************************************************************************;
* Bundle setup for t002_macro_fixtimes
*-----------------------------------------------------------------------------;
* The upstream %fixtimes macro (scripts/prepare-cfs-for-nsrr.sas, lines
* 553-562) converts 24-hour clock times that were collected as plain integers
* (e.g. 2230 for 10:30 PM) into SAS time values. In the upstream program it is
* called inside the final cleaning step against the BWH network-share source.
* This bundle exercises the macro on a small mock of those integer time
* columns, with the same variable names the upstream callers use (DAYSLP,
* DAYWAKE, ENDSLP, ENDWAKE). The macro definition itself is unchanged.
*******************************************************************************;

data selfreport_times;
  infile datalines dsd truncover;
  input nsrrid DAYSLP DAYWAKE ENDSLP ENDWAKE;
  datalines;
800101,2230,630,2315,800
800102,2300,700,30,915
800103,2130,600,2200,730
800104,5,815,2245,645
800105,2345,545,2330,700
;
run;
