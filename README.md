## Data

**DICOM to NIfTI conversion:** I used the raw DICOM files of one adult subject (T1w, T2w, resting-state fMRI, diffusion) from the [sub-01 dataset](https://github.com/dfsp-spirit/sub-01) to practise converting DICOM to NIfTI and to compare my output with the official NIfTI files.

> Schäfer, T., Mann, C., Bletsch, A., & Ecker, C. (2026). *MR scans of a human, adult brain at 3T in BIDS format. Includes DICOMS, preprocessed output of FreeSurfer, fmriprep and qsirecon* (Version v1) [Data set]. Zenodo. [https://doi.org/10.5281/zenodo.22697454](https://doi.org/10.5281/zenodo.22697454)

**fMRI and T1w preprocessing:** For every preprocessing step (motion correction, slice timing, brain extraction, segmentation, registration, smoothing, temporal filtering), I used the T1w and task fMRI of one adult (sub-pixar123) from [OpenNeuro ds000228](https://openneuro.org/datasets/ds000228), where participants watched the short film "Partly Cloudy".

> Richardson, H., Lisandrelli, G., Riobueno-Naylor, A., & Saxe, R. (2023). *MRI data of 3-12 year old children and adults during viewing of a short animated film* (Version 1.1.1) [Data set]. OpenNeuro. [https://doi.org/10.18112/openneuro.ds000228.v1.1.1](https://doi.org/10.18112/openneuro.ds000228.v1.1.1)

## Slides

The slides in [FSL_Slides](FSL_Slides) are not my own work. I downloaded them from the free materials of the [FSL Course](https://open.win.ox.ac.uk/pages/fslcourse/website/) (University of Oxford). All credit goes to the FSL team. See the [FSL website](https://fsl.fmrib.ox.ac.uk/fsl/docs/) for documentation.
