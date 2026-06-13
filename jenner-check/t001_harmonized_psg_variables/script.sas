*******************************************************************************;
* create harmonized datasets ;
* Source: scripts/prepare-cfs-for-nsrr.sas, lines 735-880 (verbatim).
*******************************************************************************;
data cfs_visit5_harmonized;
  set alldata_obfclean_all_final;
  *create rectype variable for Spout to use for graph generation;
    rectype = 5;
*demographics;
*age;
*use age;
  format nsrr_age 8.2;
  nsrr_age = age;

*age_gt89;
*use age $100;
  format nsrr_age_gt89 $10.;
  if age gt 89 then nsrr_age_gt89= 'yes';
  else if age le 89 then nsrr_age_gt89= 'no';

*sex;
*use male;
  format nsrr_sex $10.;
  if male = '01' then nsrr_sex = 'male';
  else if male = '00' then nsrr_sex = 'female';
  else if male = '.' then nsrr_sex = 'not reported';

*race;
*use race;
    format nsrr_race $100.;
    if race = '01' then nsrr_race = 'white';
    else if race = '02' then nsrr_race = 'black or african american';
    else if race = '03' then nsrr_race = 'multiple';
  else if race = '.' then nsrr_race = 'not reported';

*ethnicity;
*use ethnicity;
  format nsrr_ethnicity $100.;
    if ethnicity = '01' then nsrr_ethnicity = 'hispanic or latino';
    else if ethnicity = '00' then nsrr_ethnicity = 'not hispanic or latino';
  else if ethnicity = '.' then nsrr_ethnicity = 'not reported';

*anthropometry;
*bmi;
*use bmi;
  format nsrr_bmi 10.9;
  nsrr_bmi = bmi;

*clinical data/vital signs
*bp_systolic;
*use sbp;
  format nsrr_bp_systolic 8.2;
  nsrr_bp_systolic = sbp;

*bp_diastolic;
*use dbp;
  format nsrr_bp_diastolic 8.2;
  nsrr_bp_diastolic = dbp;

*lifestyle and behavioral health;
*current_smoker;
*use monsmoke and nowsmoke;
  format nsrr_current_smoker $100.;
*set nsrr_current_smoker = yes if never smoked;
  if smoked = 0 then nsrr_current_smoker = 'no';
  else do;
*if monsmoke=1 and nowsmoke>0 then nsrr_current_smoker = yes;
  if monsmoke = 1 && nowsmoke gt 0 then nsrr_current_smoker = 'yes';
*if nowsmoke is missing or <0 use monsmoke to determine nsrr_current_smoker;
  if monsmoke = 1 && nowsmoke = '.' then nsrr_current_smoker = 'yes';
  if monsmoke = 1 && nowsmoke le 0 then nsrr_current_smoker = 'yes';
  if monsmoke = 0 && nowsmoke = '.' then nsrr_current_smoker = 'no';
  if monsmoke = 0 && nowsmoke le 0 then nsrr_current_smoker = 'no';
*if monsoke missing, then use nowsmoke to determine nsrr_current_smoker;
  if monsmoke = '.' && nowsmoke gt 0 then nsrr_current_smoker = 'yes';
  if monsmoke = '.' && nowsmoke le 0 then nsrr_current_smoker = 'no';
*if monsmoke and nowsmoke both missing then nsrr_current_smoker = not reported;
  if nowsmoke = '.' && monsmoke = '.' then nsrr_current_smoker = 'not reported';
  end;



*ever_smoker;
*use smoked;
  format nsrr_ever_smoker $100.;
  if smoked = 1 then nsrr_ever_smoker = 'yes';
  else if smoked = 0 then nsrr_ever_smoker = 'no';
  else if smoked = . then nsrr_ever_smoker = 'not reported';

*polysomnography;
*nsrr_ahi_hp3u;
*use ahi_a0h3;
  format nsrr_ahi_hp3u 8.2;
  nsrr_ahi_hp3u = ahi_a0h3;

*nsrr_ahi_hp3r_aasm15;
*use ahi_a0h3a;
  format nsrr_ahi_hp3r_aasm15 8.2;
  nsrr_ahi_hp3r_aasm15 = ahi_a0h3a;

*nsrr_ahi_hp4u_aasm15;
*use ahi_a0h4;
  format nsrr_ahi_hp4u_aasm15 8.2;
  nsrr_ahi_hp4u_aasm15 = ahi_a0h4;

*nsrr_ahi_hp4r;
*use ahi_a0h4a;
  format nsrr_ahi_hp4r 8.2;
  nsrr_ahi_hp4r = ahi_a0h4a;

*nsrr_ttldursp_f1;
*use slpprdp;
  format nsrr_ttldursp_f1 8.2;
  nsrr_ttldursp_f1 = slpprdp;

*nsrr_phrnumar_f1;
*use ai_all;
  format nsrr_phrnumar_f1 8.2;
  nsrr_phrnumar_f1 = ai_all;

*nsrr_flag_spsw;
*use slewake;
  format nsrr_flag_spsw $100.;
    if slewake = 1 then nsrr_flag_spsw = 'sleep/wake only';
    else if slewake = 0 then nsrr_flag_spsw = 'full scoring';
    else if slewake = 8 then nsrr_flag_spsw = 'unknown';
  else if slewake = . then nsrr_flag_spsw = 'unknown';

  keep
    nsrrid
    rectype
    nsrr_age
    nsrr_age_gt89
    nsrr_sex
    nsrr_race
    nsrr_ethnicity
    nsrr_bmi
    nsrr_bp_systolic
    nsrr_bp_diastolic
    nsrr_current_smoker
    nsrr_ever_smoker
	nsrr_ahi_hp3u
	nsrr_ahi_hp3r_aasm15
	nsrr_ahi_hp4u_aasm15
	nsrr_ahi_hp4r
	nsrr_ttldursp_f1
	nsrr_phrnumar_f1
	nsrr_flag_spsw
    ;
run;

proc print data=cfs_visit5_harmonized;
  var nsrrid nsrr_age nsrr_sex nsrr_race nsrr_ethnicity nsrr_current_smoker
      nsrr_ever_smoker nsrr_flag_spsw nsrr_ahi_hp3u nsrr_ttldursp_f1;
run;
