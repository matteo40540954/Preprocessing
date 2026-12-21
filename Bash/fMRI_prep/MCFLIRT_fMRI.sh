#!/bin/bash

base=/home/matteo/Documents/python/Scripts/FSL_prep/data_prep
out=$base/1Motion_correction                                              

raw=$base/ds000228/sub-pixar123/func/sub-pixar123_task-pixar_bold.nii.gz   
prep=$base/development_fmri/development_fmri/sub-pixar123_task-pixar_space-MNI152NLin2009cAsym_desc-preproc_bold.nii.gz   
conf=$base/development_fmri/development_fmri/sub-pixar123_task-pixar_desc-reducedConfounds_regressors.tsv                  

 

# motion correction (MCFLIRT) 

mcflirt -in $raw -out $out/sub-pixar123_bold_mc.nii.gz -plots -rmsrel -rmsabs 


 
# look at it: raw vs corrected   

fsleyes $raw $out/sub-pixar123_bold_mc.nii.gz &
