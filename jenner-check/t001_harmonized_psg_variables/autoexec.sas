options obs=100;

*******************************************************************************;
* Bundle setup for t001_harmonized_psg_variables
*-----------------------------------------------------------------------------;
* The upstream harmonization step (scripts/prepare-cfs-for-nsrr.sas, lines
* 735-880) reads a fully cleaned visit-5 record set produced by roughly 900
* lines of prior cleaning against the Cleveland Family Study source on a BWH
* network share. That share is not part of this repository, so this bundle
* stands up a small mock of the source columns the harmonization step reads,
* using the same column names and types the upstream code expects: character
* codes for male, race, ethnicity and slewake, numeric for the measurements.
* The harmonization logic itself is unchanged.
*******************************************************************************;

data alldata_obfclean_all_final;
  length nsrrid 8 male $2 race $2 ethnicity $2;
  infile datalines dsd truncover;
  input nsrrid age bmi sbp dbp smoked monsmoke nowsmoke
        ahi_a0h3 ahi_a0h3a ahi_a0h4 ahi_a0h4a slpprdp ai_all
        male $ race $ ethnicity $ slewake;
  datalines;
800101,54,28.4,128,82,1,1,5,12.3,9.8,7.1,5.4,388.5,14.2,01,01,00,0
800102,8,17.9,104,66,0,0,0,2.1,1.5,1.0,0.7,402.0,3.1,00,02,01,1
800103,71,31.2,142,90,1,0,0,28.6,24.1,19.9,16.0,355.0,22.7,01,02,00,0
800104,33,24.0,118,74,0,.,.,4.4,3.2,2.6,1.9,410.5,6.0,00,01,00,8
800105,90,26.7,150,88,1,1,12,33.0,29.4,25.1,21.0,360.0,30.5,01,03,01,0
;
run;
