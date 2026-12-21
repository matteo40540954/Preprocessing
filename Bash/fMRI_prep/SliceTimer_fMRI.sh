#!/bin/bash

base=/home/matteo/Documents/python/Scripts/FSL_prep/data_prep
in=$base/1Motion_correction/sub-pixar123_bold_mc.nii.gz
json=$base/ds000228/sub-pixar123/func/sub-pixar123_task-pixar_bold.json
out=$base/2slice_time_correction


# slice order from the JSON (slice numbers sorted by recording time, counting from 1)

python3 -c "import json,numpy as np; t=json.load(open('$json'))['SliceTiming']; print(*(np.argsort(t)+1), sep='\n')" > $out/slice_order.txt

# slice timing correction (TR = 2 s)

slicetimer -i $in -o $out/sub-pixar123_bold_mc_st.nii.gz -r 2 --ocustom=$out/slice_order.txt

# check: same size before and after (64 64 32 168)

fslinfo $in | grep ^dim; fslinfo $out/sub-pixar123_bold_mc_st.nii.gz | grep ^dim
