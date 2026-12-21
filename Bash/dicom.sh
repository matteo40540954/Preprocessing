#!/bin/bash


RAW=/home/matteo/Documents/python/Scripts/FSL_prep/data_prep/DICOM/raw/sub-01
OUT=/home/matteo/Documents/python/Scripts/FSL_prep/data_prep/DICOM/converted   # already exists

# look at the raw DICOMs 

 
for i in 1 2 3 4 5 6 7 8; do
    files=( $RAW/$(printf %04d $i)_*.dcm )          # all files of series i, e.g. 0002_*.dcm
    n=${#files[@]}                                   
    mid=${files[$((n/2))]}                           
    echo "series $i: $n files"
    dcmdump +P SeriesDescription +P Rows +P Columns $mid
done

# convert DICOM -> NIfTI 

dcm2niix -z y -b y -w 1 -f %s_%d -o $OUT $RAW
 
 
fsleyes $OUT/2_T1w_MPRAGE_1mm.nii.gz &
