###############################################################################
## tinynbiot: ADRV9364-Z7020 on the ADRV1CRR-BOB carrier, LVDS interface.
## The ADI design of projects/adrv9364z7020/ccbob_lvds, plus the tinynbiot IP (tnb_bd.tcl).
###############################################################################

source ../../../scripts/adi_env.tcl
source $ad_hdl_dir/projects/scripts/adi_project_xilinx.tcl
source $ad_hdl_dir/projects/scripts/adi_board.tcl
set ADI_POST_ROUTE_SCRIPT [file normalize $ad_hdl_dir/projects/scripts/auto_timing_fix_xilinx.tcl]

set adi_common $ad_hdl_dir/projects/adrv9364z7020/common

adi_project_create tnb_adrv9364z7020_ccbob_lvds 0 {} "xc7z020clg400-1"
adi_project_files tnb_adrv9364z7020_ccbob_lvds [list \
  "$ad_hdl_dir/library/common/ad_iobuf.v" \
  "$adi_common/adrv9364z7020_constr.xdc" \
  "$adi_common/adrv9364z7020_constr_lvds.xdc" \
  "$adi_common/ccbob_constr.xdc" \
  "system_top.v" ]

adi_project_run tnb_adrv9364z7020_ccbob_lvds
source $ad_hdl_dir/library/axi_ad9361/axi_ad9361_delay.tcl
