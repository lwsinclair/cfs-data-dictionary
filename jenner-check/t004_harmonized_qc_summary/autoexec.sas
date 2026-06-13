options obs=100;

*******************************************************************************;
* Bundle setup for t004_harmonized_qc_summary
*-----------------------------------------------------------------------------;
* After building cfs_visit5_harmonized, the upstream program checks it for
* extreme and out-of-range values with PROC MEANS, PROC UNIVARIATE and PROC
* FREQ (scripts/prepare-cfs-for-nsrr.sas, lines 888-927). This bundle stands
* up a small mock of the harmonized record set, with the same nsrr_* column
* names and types those QC procedures read, and runs the MEANS and FREQ
* checks verbatim against it. The QC code itself is unchanged.
*******************************************************************************;

data cfs_visit5_harmonized;
  length nsrr_age_gt89 $10 nsrr_sex $10 nsrr_race $100 nsrr_ethnicity $100
         nsrr_current_smoker $100 nsrr_ever_smoker $100 nsrr_flag_spsw $100;
  infile datalines dsd truncover;
  input nsrrid nsrr_age nsrr_bmi nsrr_bp_systolic nsrr_bp_diastolic
        nsrr_ahi_hp3u nsrr_ahi_hp3r_aasm15 nsrr_ahi_hp4u_aasm15 nsrr_ahi_hp4r
        nsrr_ttldursp_f1 nsrr_phrnumar_f1
        nsrr_age_gt89 $ nsrr_sex $ nsrr_race $ nsrr_ethnicity $
        nsrr_current_smoker $ nsrr_ever_smoker $ nsrr_flag_spsw $;
  datalines;
800101,54,28.4,128,82,5.41,4.63,4.49,3.78,388.5,14.2,no,male,white,not hispanic or latino,yes,yes,full scoring
800102,8,17.9,104,66,0.60,0.45,0.45,0.30,402.0,3.1,no,female,black or african american,hispanic or latino,no,no,sleep/wake only
800103,71,31.2,142,90,14.37,11.32,12.34,9.97,355.0,22.7,no,male,black or african american,not hispanic or latino,no,no,full scoring
800104,33,24.0,118,74,2.19,1.75,1.90,1.46,410.5,6.0,no,female,multiple,not hispanic or latino,no,no,unknown
800105,90,26.7,150,88,8.00,6.67,6.67,5.50,360.0,30.5,yes,male,white,hispanic or latino,yes,yes,full scoring
;
run;
