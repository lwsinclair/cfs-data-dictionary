options obs=100;

*******************************************************************************;
* Bundle setup for t005_null_negatives_cleaning
*-----------------------------------------------------------------------------;
* The upstream systematic-cleaning step (scripts/prepare-cfs-for-nsrr.sas,
* lines 391-411) nulls out negative sentinel values across three groups of
* variables: numeric "null negatives", character "null negatives", and a
* "negative-1 only" group. Upstream the variable lists are read from a
* cleaning-spec CSV on the BWH network share and via a long literal %let.
* This bundle stands up a small mock dataset with representative columns
* drawn from the upstream lists, defines the three macro-variable lists with
* %let (using the same variable names the program uses), and applies the
* three cleaning arrays verbatim. The cleaning logic itself is unchanged.
*******************************************************************************;

%let null_negative_list = nowsmoke moncigs monsnor;
%let null_negative_chars = whenpsg;
%let negative1_null_list = nodrinks actplay dochest;

data alldata_obf_all;
  length whenpsg $8;
  infile datalines dsd truncover;
  input nsrrid nowsmoke moncigs monsnor nodrinks actplay dochest whenpsg $;
  datalines;
800101,5,10,2,3,1,1,1998
800102,-9,-1,0,-1,2,-2,-1
800103,0,20,-2,1,-1,1,2005
800104,-1,-1,-1,0,0,0,-999
800105,12,15,3,2,1,2,2001
;
run;
