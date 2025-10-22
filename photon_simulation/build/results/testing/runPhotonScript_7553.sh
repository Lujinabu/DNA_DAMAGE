#!/bin/bash 
#SBATCH --job-name=photon_7553
#SBATCH --output=photon_7553.out.%J
#SBATCH --error=photon_7553.err.%J
#SBATCH --account=phys004501
#SBATCH --time=0-30:00
#SBATCH --nodes=1
#SBATCH -p short
#SBATCH --ntasks=1
#SBATCH --mem 1GB

module add gcc/12.3.0
module add cmake/3.27.9
module add geant4/11.1.3


time ../../photonSim -mac Co60.in -out photon_7553 -seed 7553

time ../../../../simulation/build/rbe -mac secondary.in -photonPS photon_7553.bin -out secondary_7553 -sugar ../../../../geometryFiles/sugarPos_n2_300nm_H75nm_R11nm_33hist_50deg.bin -histone ../../../../geometryFiles/histonePos_n2_300nm_H75nm_R11nm_33hist_50deg.bin -seed 7553

source /user/home/ms23570/work/DaRT_RBE/DNA_damage/Clustering/build/clustering/bin/activate
python ../../../../Clustering/run.py --filename secondary_7553.root --output photon_7553.csv --sugar ../../../../geometryFiles/sugarPos_n2_300nm_H75nm_R11nm_33hist_50deg.bin --filenamePhoton photon_7553.root  --continuous True --simulationType photon
