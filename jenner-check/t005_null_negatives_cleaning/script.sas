*******************************************************************************;
* systematic cleaning: null out negative sentinel values.
* Source: scripts/prepare-cfs-for-nsrr.sas, lines 391-411 (verbatim).
*******************************************************************************;
data alldata_obf_all_systclean;
  set alldata_obf_all;

  array null_negatives[*] &null_negative_list;
  do i = 1 to dim(null_negatives);
    if null_negatives[i] < 0 then null_negatives[i] = .;
  end;
  drop i;

  array null_negatives_charray[*] &null_negative_chars;
  do i = 1 to dim(null_negatives_charray);
    if null_negatives_charray[i] in ("-1", "-2", "-8", "-9","-333", "-999","-1010") then null_negatives_charray[i] = "";
  end;
  drop i;

  array null_negative1_array[*] &negative1_null_list;
  do i = 1 to dim(null_negative1_array);
    if null_negative1_array[i] = -1 then null_negative1_array[i] = .;
  end;
  drop i;
run;

proc print data=alldata_obf_all_systclean;
  var nsrrid nowsmoke moncigs monsnor whenpsg nodrinks actplay dochest;
run;
