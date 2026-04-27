# SHAPmap

This is a repo for SHAPmap based feature selection for MALDI-Mass Spectrometry Imaging data. This is implemented based on Tideman et al., 2021. 
 - DOI: [10.1016/j.aca.2021.338522](https://doi.org/10.1016/j.aca.2021.338522)
 - Title: **Automated biomarker candidate discovery in imaging mass spectrometry data through spatially localized Shapley additive explanations**
This workflow is part of **SIFS**; *Spatially informed feature selection* main workflow, and the sample dataset used here belongs to a Glioblastoma cohort.  

| Input            | FileType                                   |
| ---------------- | ------------------------------------------ |
| MSI RawData      | sparese intensity matrix (.**rds**)        |
| Spectra labels   | sample annotation in (.**csv**)            |
| output directory | a text specifying where to put the outputs |


![Design Glass Box](01_Design_glassBox.svg)