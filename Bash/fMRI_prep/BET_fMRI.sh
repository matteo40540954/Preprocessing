#!/bin/bash


base=/home/matteo/Documents/python/Scripts/FSL_prep/data_prep
out=$base/3Brain_extraction                 

bold=$base/2slice_time_correction/sub-pixar123_bold_mc_st.nii.gz

# BET on the 4D fMRI  

bet $bold $out/sub-pixar123_bold_mc_st_brain -F -m 


bold_brain=$out/sub-pixar123_bold_mc_st_brain
bold_mask=$out/sub-pixar123_bold_mc_st_brain_mask


# mean images 

fslmaths $bold       -Tmean $out/bold_mean          # before BET
fslmaths $bold_brain -Tmean $out/bold_brain_mean    # after BET

# what was removed?

fslmaths $bold_mask -binv -mul $out/bold_mean $out/bold_removed

 
fsleyes $out/bold_mean $out/bold_brain_mean &                  
fsleyes $out/bold_mean $out/bold_removed -cm red -a 70 &      
