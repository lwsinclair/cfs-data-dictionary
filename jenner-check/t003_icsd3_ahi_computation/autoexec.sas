options obs=100;

*******************************************************************************;
* Bundle setup for t003_icsd3_ahi_computation
*-----------------------------------------------------------------------------;
* The upstream final cleaning step (scripts/prepare-cfs-for-nsrr.sas, lines
* 581-600) recodes race and computes the ICSD3 apnea-hypopnea index variables
* from scored polysomnography event counts and total sleep period. Those
* event-count columns come from the BWH network-share source, which is not in
* this repository, so this bundle stands up a small mock with the same column
* names the upstream formulas reference. The derivation logic is unchanged.
*******************************************************************************;

data alldata_obf_all_moreclean;
  infile datalines dsd truncover;
  input nsrrid age race
        hrembp3 hrembp4 hrop3 hrop4 hnrbp3 hnrbp4 hnrop3 hnrop4
        hremba3 hremba4 hroa3 hroa4 hnrba3 hnrba4 hnroa3 hnroa4
        carbp carop canbp canop oarbp oarop oanbp oanop
        carba caroa canba canoa oarba oaroa oanba oanoa
        slpprdp;
  datalines;
800101,54,1,8,6,4,3,2,1,3,2,7,5,4,2,3,1,2,1,1,0,1,2,5,4,3,2,1,0,1,2,4,3,2,1,388.5
800102,8,2,1,1,0,0,1,0,0,0,1,1,0,0,1,0,0,0,0,0,0,0,1,1,0,0,0,0,0,0,1,1,0,0,402.0
800103,71,2,20,15,9,6,8,5,4,3,18,12,8,5,7,4,3,2,6,4,5,3,9,7,6,4,5,3,4,2,8,6,5,3,355.0
800104,33,4,3,2,1,1,2,1,1,1,3,2,1,1,2,1,1,1,1,0,1,1,2,1,1,1,1,0,1,0,2,1,1,1,410.5
800105,90,1,12,9,6,4,5,3,2,1,11,8,5,3,4,2,2,1,3,2,2,1,6,4,3,2,2,1,2,1,5,3,3,1,360.0
;
run;
