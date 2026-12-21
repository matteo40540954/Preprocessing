#!/bin/bash


base=/home/matteo/Documents/python/Scripts/FSL_prep/data_prep
t1=$base/ds000228/sub-pixar123/anat/sub-pixar123_T1w.nii.gz
out=$base/3Brain_extraction                     

# BET: remove skull, eyes, neck (-R = robust centre, -m = also saves the mask used) 

bet $t1 $out/sub-pixar123_T1w_brain -R -m

# what was removed 

fslmaths $out/sub-pixar123_T1w_brain_mask -binv -mul $t1 $out/T1w_removed
 

# look: before vs after, and removed parts in red

fsleyes $t1 $out/sub-pixar123_T1w_brain &
fsleyes $t1 $out/T1w_removed -cm red -a 70 &
