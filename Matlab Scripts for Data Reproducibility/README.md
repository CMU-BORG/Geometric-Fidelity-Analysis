# Matlab Scripts for Data Reproducibility



-----------------------------------------------------------------

## 📂 Repository Structure

For reproducibility, download and extract the repository locally before running any MATLAB scripts. Scripts automatically locate required files relative to the repository root.

```bash

├──README.md
│   
├── geometricFidelity.m
├── plotting.m
│
├── ExperimentalData
│
│   ├── DataInventory.xlsx
│   ├── CAD
│   │   ├── matrix.png
│   │   └── swoop.png
│   │
│   └── Sample Folders
        └── Mn Date
            ├── image.tiff
            ├── image data folder
            └── geometricHeatMap.svg

```
------------------------------------------------------------------

## Notes on Inventory

The inventory file in this repository includes all printed characteristic parts for the geometric fidelity analysis portion of the manuscript. The following definitions are to explain the inventory structure and the parameter fields. 

- Sample ID: Letter designates material, number designates replicate.
- Date: Day on which sample was printed. 
- Material: "Alginate", "Collagen", "PDMS", or "Fiber" designation. Samples with the designation "skip" have been excluded based on processing or analysis concerns, detailed in Notes. Used in Matlab analysis. 
- Geometry: Characteristic geometry in analysis, "matrix" for FRESH printed viscous inks, "swoop" for embedded fibers. Corresponds to the appropriate mask in CAD folder. Used in Matlab analysis. 
- Status: Used during experiments to keep track of post processing stages. Fields include "Printed and Processes", "Imaged", "Analyzed", and "Figure Ready".
- Notes: Experimental notes that may include details on iterative design or printing conditions. If samples have been excluded, the rational will be included here. This field also includes dditional filtering/masking notes to enable analysis of color images in the pipeline. Used in Matlab analysis. 
- Folder: File path storing raw images, image data, and generated heat map figures for each sample. Naming convention is a combination of of Sample ID and Date. Used in Matlab analysis. 
- Printed Surface Area Ratio (%): Metric to compare the surface area of the printed material part to the intended CAD geometry as an absolute metric (not reported in manuscript). These values are subject to geometric changes as a result of cross linking, and therefore do not represent the fidelity of the printing system. Generated in Matlab analysis. 
- Normalized Deviation Area (mm^2): summed magnitude of deviating pixels in the printed part that do not overlap with the CAD mask, converted to mm units based on sample-specific pixel ratio. Generated in Matlab analysis. 
- NDA Percent: Global fidelity metric reported in manuscript, percent ratio of Normalized Deviation Area relative to total cross sectional area of printed part. Generated in Matlab analysis. 
- Local Deviation Mean: Local fidelity metric reported in manuscript, mean distance between deviating pixels and CAD boundary. Generated in Matlab analysis. 
- Local Deviation Std: Standard deviation of Local Deviation distance for all deviating pixels within a part, not reported in manuscript. Generated in Matlab analysis. 
- OD (mm): Outer diameter of printed part measured in ImageJ.
- Scale: pixel per mm ratio measured in ImageJ. Used in Matlab analysis. 
- Angle: Rotational offset angle with respect to the horizontal axis, measured in ImageJ. Used in Matlab analysis. 
- Bright Threshold: Threshold level for isolating maks in image analysis based on black/white range of greyscale images. Used in Matlab analysis. 
- Additional Fields: All remaining fields to the right of the listed columns correspond to the slicing parameters used for each part. This is also detailed in the manuscript.

## Notes on Matlab analysis methods

The Matlab analysis pipeline in setup such that a user can rerun and reproduce all data generated in the manucript using the included files and repository structure. 

In the first script `geometricFidelity.m`, which should be executed first, the **Data Inventory** file and folder `filepath` will be initially imported. The remaining analysis is structured in a series of loops that will parse through each row in the inventory and analyze all samples consecutively. Within the main `loop`, `if` statements categorize the samples by material class and perform the appropriate masking, filtering, and alginment steps for each sample, as well as select the correct CAD mask and geometry for the material. The quantitative analysis for all materials is shared, with optional outputs for the generation of figures including mask visualizations, alignment, verifications, and sample heat maps shown in Figure 3. The last step is to optionally rewrite the inventory table with the new generated data metrics.

The second script `plotting.m` is used for the generation of Figure 4. This script relies upon the generated analysis metrics from `geometriFidelity.m` that are recorded in the inventory. 


