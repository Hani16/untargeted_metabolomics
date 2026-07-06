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

cdf_loc="/mnt/d/QC_Check_Asari/HILpos/HILpos_converted/"					#Location of mzML files
df_loc="/mnt/d/QC_Check_Asari/HILpos/HILpos_converted/QC_Check_Asari_HILpos/"								#Location of output files

#parameter_file="/mnt/d/QC_Check_Asari/HILpos/peakpicking_settings_v2.yaml"			#Location of parameter file

module load python

sudo asari process --mode pos --input $cdf_loc --cores 16 --output $df_loc --parameters peakpicking_settings_v2.yaml

#target_file=""
pcpfm build_empCpds --table_moniker full --empCpd_moniker full -i "/mnt/d/QC_Check_Asari/HILpos/HILpos_converted/QC_Check_Asari_HILpos/"
pcpfm l1b_annotate -empCpd_moniker full --new_moniker MS1_auth_std_annotate -i "/mnt/d/QC_Check_SD_RN/" --targets="/mnt/d/HRM_notes/BCL_internal_library_HILICpos_Asari_1b_02262025.csv"
.main.py QAQC -i $df_loc --table_moniker full --all true