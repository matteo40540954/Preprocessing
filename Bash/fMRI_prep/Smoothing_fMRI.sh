#!/bin/bash


base=/home/matteo/Documents/python/Scripts/FSL_prep/data_prep
in=$base/6fMRI_Registration/sub-pixar123_bold_MNI.nii.gz
out=$base/7fMRI_Smoothing
mask=$FSLDIR/data/standard/MNI152_T1_2mm_brain_mask.nii.gz


# smooth 5 mm FWHM (FSL uses sigma: 5 / 2.3548 = 2.123 mm), then mask out the outside the brain to 0

fslmaths $in -s 2.123 -mas $mask $out/bold_smooth

 
# look: before vs after 

fsleyes $in $out/bold_smooth &
