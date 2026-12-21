#!/bin/bash


base=/home/matteo/Documents/python/Scripts/FSL_prep/data_prep
in=$base/7fMRI_Smoothing/bold_smooth.nii.gz
out=$base/8fMRI_filter

# high-pass filter: 100 s cutoff = 100 / (2 x TR 2 s) = 25 volumes; -1 = no low-pass


fslmaths $in -Tmean $out/bold_mean
fslmaths $in -bptf 25 -1 -add $out/bold_mean $out/bold_smooth_hp
 

# look at one voxel over time 


fsleyes $out/bold_smooth_hp $in &
