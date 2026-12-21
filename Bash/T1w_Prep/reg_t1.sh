#!/bin/bash
 
base=/home/matteo/Documents/python/Scripts/FSL_prep/data_prep
out=$base/5T1w_Registration                 

t1_head=$base/ds000228/sub-pixar123/anat/sub-pixar123_T1w.nii.gz        # whole head
t1_brain=$base/4T1w_Segmentation/sub-pixar123_T1w_restore.nii.gz        # brain only

std=/home/matteo/Documents/python/fsl/data/standard                      
mni_brain=$std/MNI152_T1_2mm_brain.nii.gz
mni_head=$std/MNI152_T1_2mm.nii.gz
mni_mask=$std/MNI152_T1_2mm_brain_mask_dil.nii.gz

# FLIRT: linear (12 DOF), brain to brain 

flirt -in $t1_brain -ref $mni_brain -dof 12 \
      -omat $out/T1_to_MNI_linear.mat \
      -out  $out/T1_to_MNI_linear

cat $out/T1_to_MNI_linear.mat               

# FNIRT: non-linear, whole head 

fnirt --in=$t1_head --ref=$mni_head \
      --aff=$out/T1_to_MNI_linear.mat \
      --refmask=$mni_mask \
      --config=T1_2_MNI152_2mm \
      --cout=$out/T1_to_MNI_warp \
      --iout=$out/T1_to_MNI_nonlinear \
      --logout=$out/fnirt_log.txt

# applywarp: put the T1 brain into MNI space 

applywarp --in=$t1_brain --ref=$mni_head \
          --warp=$out/T1_to_MNI_warp \
          --out=$out/T1_brain_in_MNI

 
# how similar to the template?  

fslcc $out/T1_to_MNI_linear $mni_brain      
fslcc $out/T1_brain_in_MNI  $mni_brain        
 
fsleyes $mni_brain $out/T1_brain_in_MNI -cm red -a 40 &
