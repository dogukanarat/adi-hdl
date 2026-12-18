###############################################################################
## tinynbiot: the ADI block design of adrv9364z7020/ccbob_lvds, then the tinynbiot IP.
## The ADI part is sourced unchanged from projects/adrv9364z7020/common, so an upstream
## update reaches this project without a merge in this directory.
###############################################################################

set adi_common $ad_hdl_dir/projects/adrv9364z7020/common

source $adi_common/adrv9364z7020_bd.tcl
source $adi_common/ccbob_bd.tcl
source $ad_hdl_dir/projects/scripts/adi_pd.tcl

cfg_ad9361_interface LVDS

set_property CONFIG.ADC_INIT_DELAY 30 [get_bd_cells axi_ad9361]

# tinynbiot IP on top of the ADI design
source ../tnb_bd.tcl

# system ID
ad_ip_parameter axi_sysid_0 CONFIG.ROM_ADDR_BITS 9
ad_ip_parameter rom_sys_0 CONFIG.PATH_TO_FILE "$mem_init_sys_file_path/mem_init_sys.txt"
ad_ip_parameter rom_sys_0 CONFIG.ROM_ADDR_BITS 9

sysid_gen_sys_init_file
