#!/usr/bin/ -i
#SBATCH --job-name=ASARI  							# Job name
#SBATCH --mail-type=END,FAIL          				# Mail events (NONE, BEGIN, END, FAIL, ALL)
#SBATCH --mail-user=hu2140@cumc.columbia.edu     	# Where to send mail	
#SBATCH --nodes=1                    				# Run all processes on a single node		
#SBATCH --ntasks-per-node=16        				# Number of CPU cores per task
#SBATCH --mem=64000              					#Job memory request
#SBATCH --error=job.%A_%a.err
#SBATCH --output=job.%A_%a.out
#SBATCH --partition=week-long-cpu

cdf_loc="/mnt/d/AIREADI/mzml/hilic_neg/"					#Location of mzML files
df_loc="/mnt/d/AIREADI/Asari/AIREADI"								#Location of output files

# parameter_file="/mnt/d/AIREADI/Asari/HILneg/peakpicking_settings_v2.yaml"			#Location of parameter file

module load python

asari process --mode neg --input $cdf_loc --cores 16 --output $df_loc --parameters peakpicking_settings_v2.yaml