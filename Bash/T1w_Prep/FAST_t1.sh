#!/bin/bash


base=/home/matteo/Documents/python/Scripts/FSL_prep/data_prep
in=$base/3Brain_extraction/sub-pixar123_T1w_brain.nii.gz
out=$base/4T1w_Segmentation                    

# FAST: split the brain into CSF / grey matter / white matter

fast -t 1 -n 3 -B -g -o $out/sub-pixar123_T1w $in
 

# look: bias-corrected T1, then each tissue map


fsleyes $out/sub-pixar123_T1w_restore $out/sub-pixar123_T1w_seg -cm hot -dr 0 3 -a 50 &
fsleyes $out/sub-pixar123_T1w_restore \
        $out/sub-pixar123_T1w_pve_0 -cm blue -dr 0 1 -a 60 \
        $out/sub-pixar123_T1w_pve_1 -cm green -dr 0 1 -a 60 \
        $out/sub-pixar123_T1w_pve_2 -cm red -dr 0 1 -a 60 &
