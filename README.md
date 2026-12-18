# Geometric-Fidelity-Analysis
Analysis pipeline to evaluate the geometric fidelity and repeatability of hydrogel structures printed on a tool-changing multi-material FRESH 3D printer.

-----------------------------------------------------------------

## 📂 Repository Structure

For reproducibility, download and extract the repository locally before running any MATLAB scripts. Scripts automatically locate required files relative to the repository root.

```bash

├── README.md
│
├── Figures
│
│   ├──Printer_Overview.png
│   ├──demos1.png
│   ├──demos2.png
│   ├──processPrint.png
│   ├──materialAnalysis.png
│   └──materialSummary.png
│
├── Gcode and CAD Files for Printed Structures
│   │   
│   ├──README.md
│   │   
│   ├──Characteristic Material Parts
│   │   
│   │   ├──gcode
│   │   │   ├──Alginate.gcode
│   │   │   ├──Collagen.gcode
│   │   │   ├──Fiber.gcode
│   │   │   └──PDMS.gcode
│   │   │
│   │   └──CAD
│           ├──Characteristic Part (15mm x 2mm).step
│           └──PDMS Characteristic Part (30mm x 4mm).step
│      
│   ├──Multi-material Demonstrations
│   │   
│   │   ├──gcode
│   │   │   ├──collagenPuzzle.gcode
│   │   │   ├──pdmsPuzzleM.gcode
│   │   │   ├──alginatePuzzle.gcode
│   │   │   ├──collagenInterlockRing.gcode
│   │   │   ├──pdmsSkeleton.gcode
│   │   │   └──myotendinousJunctionAnalog.gcode
│   │   │   
│   │   └──CAD
│           ├──Puzzle Assembly.step
│           ├──collagenInterlockRing.SLDASM
│           ├──pdmsSkeleton.SLDASM
│           └──myotendinousJunctionAnalog.step
│    
│
├── Matlab Scripts for Data Reproducibility
│      
│   ├──README.md
│   │   
│   ├── geometricFidelity.m
│   ├── plotting.m
│   │
│   ├── ExperimentalData
│   │
│   │   ├── DataInventory.xlsx
│   │   ├── CAD
│   │   │   ├── matrix.png
│   │   │   └── swoop.png
│   │   │
│   │   └── Sample Folders
│           └── Mn Date
│               ├── image.tiff
│               ├── image data folder
│               └── geometricHeatMap.svg
│
└── .gitignore

```
------------------------------------------------------------------


---

## 