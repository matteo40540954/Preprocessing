#!/bin/bash
 
base=/home/matteo/Documents/python/Scripts/FSL_prep/data_prep
out=$base/6fMRI_Registration                 

bold_brain=$base/3Brain_extraction/sub-pixar123_bold_mc_st_brain.nii.gz   # brain only
t1_head=$base/ds000228/sub-pixar123/anat/sub-pixar123_T1w.nii.gz          # whole-head T1
t1_brain=$base/3Brain_extraction/sub-pixar123_T1w_brain.nii.gz            # brain-only T1
t1_wm=$base/4T1w_Segmentation/sub-pixar123_T1w_seg_2.nii.gz               # white matter (FAST)
t1_to_mni_warp=$base/5T1w_Registration/T1_to_MNI_warp.nii.gz              # from T1 registration

mni=/home/matteo/Documents/python/fsl/data/standard/MNI152_T1_2mm_brain.nii.gz

# mean fMRI 

fslmaths $bold_brain -Tmean $out/bold_mean

# epi_reg: fMRI -> T1 (6 DOF + white-matter boundary) 

epi_reg --epi=$out/bold_mean \
        --t1=$t1_head \
        --t1brain=$t1_brain \
        --wmseg=$t1_wm \
        --out=$out/func2T1
         

cat $out/func2T1.mat

# convertwarp: join fMRI->T1 and T1->MNI into one warp 

convertwarp --ref=$mni \
            --premat=$out/func2T1.mat \
            --warp1=$t1_to_mni_warp \
            --out=$out/func2MNI_warp

# applywarp: move the whole 4D fMRI into MNI 

applywarp --in=$bold_brain \
          --ref=$mni \
          --warp=$out/func2MNI_warp \
          --out=$out/sub-pixar123_bold_MNI

 
# sizes: bold_mean in fMRI grid, func2T1 in T1 grid, final in MNI grid

fslinfo $out/bold_mean | grep -E "^dim[1-3]|^pixdim[1-3]"
fslinfo $out/func2T1   | grep -E "^dim[1-3]|^pixdim[1-3]"
fslinfo $out/sub-pixar123_bold_MNI | grep -E "^dim[1-4]|^pixdim[1-4]"    

# fMRI->T1: white-matter outline (red) on the fMRI in T1 space

fsleyes $out/func2T1 $out/func2T1_fast_wmedge -cm red &

# fMRI->MNI: mean of the final fMRI (colour) on the MNI template (grey)

fslmaths $out/sub-pixar123_bold_MNI -Tmean $out/bold_MNI_mean
fsleyes $mni $out/bold_MNI_mean -cm hot -a 50 &
