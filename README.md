## Data

**DICOM to NIfTI conversion:** I used the raw DICOM files of one adult subject (T1w, T2w, resting-state fMRI, diffusion) from the [sub-01 dataset](https://github.com/dfsp-spirit/sub-01) to practise converting DICOM to NIfTI and to compare my output with the official NIfTI files.

> Schäfer, T., Mann, C., Bletsch, A., & Ecker, C. (2026). *MR scans of a human, adult brain at 3T in BIDS format. Includes DICOMS, preprocessed output of FreeSurfer, fmriprep and qsirecon* (Version v1) [Data set]. Zenodo. [https://doi.org/10.5281/zenodo.22697454](https://doi.org/10.5281/zenodo.22697454)

**fMRI and T1w preprocessing:** For every preprocessing step (motion correction, slice timing, brain extraction, segmentation, registration, smoothing, temporal filtering), I used the T1w and task fMRI of one adult (sub-pixar123) from [OpenNeuro ds000228](https://openneuro.org/datasets/ds000228), where participants watched the short film "Partly Cloudy".

> Richardson, H., Lisandrelli, G., Riobueno-Naylor, A., & Saxe, R. (2023). *MRI data of 3-12 year old children and adults during viewing of a short animated film* (Version 1.1.1) [Data set]. OpenNeuro. [https://doi.org/10.18112/openneuro.ds000228.v1.1.1](https://doi.org/10.18112/openneuro.ds000228.v1.1.1)
## Slides

The slides in [FSL_Slides](FSL_Slides). I downloaded them from the free materials of the [FSL Course](https://open.win.ox.ac.uk/pages/fslcourse/website/) (University of Oxford). See the [FSL website](https://fsl.fmrib.ox.ac.uk/fsl/docs/) for documentation.

| Slides | Main content |
|---|---|
| [FMRI 1, part 1](FSL_Slides/feat1_part1_2026%20-%20FMRI1_part1_2026.pdf) | fMRI preprocessing for one subject: the BOLD/haemodynamic response, image reconstruction, motion correction, slice timing correction, spatial smoothing, temporal filtering and global intensity normalisation, plus an introduction to the GLM, contrasts and statistics. |
| [FMRI 3, part 1 (pipeline)](FSL_Slides/PIPELINE_day3_part1_2026%20-%20FMRI3_part1_2026.pdf) | The full fMRI pipeline from acquisition to preprocessing, single-subject analysis, group analysis and statistical inference, plus advanced steps such as motion-artefact and physiological-noise correction, demeaning, F-tests and advanced designs. |
| [Registration, part 1](FSL_Slides/Registration_2026_Part_1%20-%20REGISTRATION_part1_2026.pdf) | Brain extraction (BET) and the basics of registration: image spaces (fMRI, structural, standard MNI152), voxel and mm coordinates, and transformation types (6 DOF rigid, 12 DOF affine, non-linear). |
| [Registration, part 2](FSL_Slides/Registration_2026_Part_2%20-%20REGISTRATION_part2_2026.pdf) | Cost functions, interpolation and masks; FLIRT and FNIRT; two-stage registration (fMRI → T1 → MNI); BBR; and EPI distortion correction with fieldmaps. |
| [Structural, part 2](FSL_Slides/STRUCTURAL_part2_2026%20-%20STRUCTURAL_part2_2026.pdf) | Structural segmentation and analysis: FAST (tissue types), FIRST (subcortical structures), BIANCA (white-matter lesions), FSL-VBM (grey-matter volume) and SIENA/SIENAX (brain atrophy). |

## Scripts

Each preprocessing step has a Python version (Jupyter notebook with nipype + nilearn) and a Bash version (FSL commands in the terminal).

| Step | Python | Bash | What it does |
|---|---|---|---|
| DICOM → NIfTI | [Dicom.ipynb](Python/Dicom.ipynb) | [dicom.sh](Bash/dicom.sh) | Looks at the raw DICOM series and converts them to NIfTI + JSON with dcm2niix. |

### T1w preprocessing

| Step | Python | Bash | What it does |
|---|---|---|---|
| Brain extraction | [Brain_extr-T1w.ipynb](Python/T1w_Prep/Brain_extr-T1w.ipynb) | [BET_t1.sh](Bash/T1w_Prep/BET_t1.sh) | Removes skull, eyes and neck from the T1w with BET and saves the brain mask. |
| Segmentation | [Segmentation.ipynb](Python/T1w_Prep/Segmentation.ipynb) | [FAST_t1.sh](Bash/T1w_Prep/FAST_t1.sh) | Splits the brain into CSF, grey matter and white matter with FAST and corrects the bias field. |
| Registration | [RegistrationT1w.ipynb](Python/T1w_Prep/RegistrationT1w.ipynb) | [reg_t1.sh](Bash/T1w_Prep/reg_t1.sh) | Registers the T1w to the MNI152 template with FLIRT (12 DOF) and FNIRT (non-linear). |

### fMRI preprocessing

| Step | Python | Bash | What it does |
|---|---|---|---|
| Motion correction | [Motion_correction.ipynb](Python/fMRI_Prep/Motion_correction.ipynb) | [MCFLIRT_fMRI.sh](Bash/fMRI_prep/MCFLIRT_fMRI.sh) | Realigns all volumes to the middle one with MCFLIRT and plots the head movement. |
| Slice timing | [Slice_time.ipynb](Python/fMRI_Prep/Slice_time.ipynb) | [SliceTimer_fMRI.sh](Bash/fMRI_prep/SliceTimer_fMRI.sh) | Corrects for the different recording times of the slices with slicetimer, using the slice order from the JSON. |
| Brain extraction | [Brain_extr.ipynb](Python/fMRI_Prep/Brain_extr.ipynb) | [BET_fMRI.sh](Bash/fMRI_prep/BET_fMRI.sh) | Removes non-brain tissue from all fMRI volumes with BET (-F) and saves the mask. |
| Registration | [Registration_fMri.ipynb](Python/fMRI_Prep/Registration_fMri.ipynb) | [reg_fMRI.sh](Bash/fMRI_prep/reg_fMRI.sh) | Registers the fMRI to the T1w with epi_reg (BBR), combines it with the T1w → MNI warp and moves the fMRI into MNI space. |
| Smoothing | [Smoothing.ipynb](Python/fMRI_Prep/Smoothing.ipynb) | [Smoothing_fMRI.sh](Bash/fMRI_prep/Smoothing_fMRI.sh) | Smooths each volume with a 5 mm FWHM Gaussian and masks out everything outside the brain. |
| Temporal filtering | [temporal_filtering.ipynb](Python/fMRI_Prep/temporal_filtering.ipynb) | [TimeFilter_fMRI.sh](Bash/fMRI_prep/TimeFilter_fMRI.sh) | Removes slow drifts with a 100 s high-pass filter and adds the mean back. |

## Support

Please address any questions about the manuscript, analyses or code to [Matteo Kostner](mailto:kostneracademia@gmail.com)
