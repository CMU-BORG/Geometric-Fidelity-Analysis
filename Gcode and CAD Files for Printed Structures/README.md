# Gcode and CAD Files for Printed Structures

This folder contains relevant CAD files and sliced Gcode files for all printed structures shown in the manuscript. 

-----------------------------------------------------------------

## 📂 Repository Structure

```bash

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

```


## Notes on CAD files

CAD files for multi-material parts have been uploaded as mated assemblies (STEP or SLDASM), in which the subcomponents are oriented relative to each other, and should be downloaded and sliced together. 

## Notes on gcode files

Gcode files are named with the same conventions as their respective CAD parts, except in the case of repeated structures printed with different materials (puzzles and characteristic parts), in which case the file names include a material designation. All characteristic parts were sliced using the parameters detailed in the manuscript. The demonstration files may have different parameter specifications, depending on the geometry, fusion method, or scale of the interfaces. These parameters are always listed at the beginning of a gcode file for each material used in that file. 

