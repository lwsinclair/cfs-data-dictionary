*******************************************************************************;
* checking harmonized datasets ;
* Source: scripts/prepare-cfs-for-nsrr.sas, lines 882-927 (verbatim).
*******************************************************************************;

/* Checking for extreme values for continuous variables */

proc means data=cfs_visit5_harmonized;
VAR   nsrr_age
    nsrr_bmi
    nsrr_bp_systolic
    nsrr_bp_diastolic
	nsrr_ahi_hp3u
	nsrr_ahi_hp3r_aasm15
	nsrr_ahi_hp4u_aasm15
	nsrr_ahi_hp4r
	nsrr_ttldursp_f1
	nsrr_phrnumar_f1
	;
run;

/* Checking categorical variables */

proc freq data=cfs_visit5_harmonized;
table   nsrr_age_gt89
    nsrr_sex
    nsrr_race
    nsrr_ethnicity
    nsrr_current_smoker
    nsrr_ever_smoker
	nsrr_flag_spsw;
run;
