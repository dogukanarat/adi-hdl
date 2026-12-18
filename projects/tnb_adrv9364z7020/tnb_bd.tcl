###############################################################################
## tinynbiot IP hook, shared by the carriers of this project.
##
## TNB_DIR (environment) is a tinynbiot checkout. When it is set, its
## hw/fpga/bd/tnb_bd.tcl adds the tinynbiot IP to the block design; that file
## owns the IP, its DMAs, addresses and interrupts. When TNB_DIR is not set, the
## design is the plain ADI reference design.
##
## Resources the ADI design leaves free for the tinynbiot IP:
##   PS ports  S_AXI_HP0, S_AXI_HP3
##   IRQ_F2P   ps-10 to ps-0 (ps-13 adc dma, ps-12 dac dma, ps-11 gps pps)
##   addresses outside 0x41200000, 0x41600000, 0x45000000, 0x79020000,
##             0x7C400000, 0x7C420000
###############################################################################

if {[info exists ::env(TNB_DIR)] && $::env(TNB_DIR) ne ""} {
  set tnb_dir [file normalize $::env(TNB_DIR)]
  set tnb_bd $tnb_dir/hw/fpga/bd/tnb_bd.tcl
  if {![file exists $tnb_bd]} {
    error "TNB_DIR=$tnb_dir has no hw/fpga/bd/tnb_bd.tcl"
  }
  puts "tinynbiot: adding the IP of $tnb_dir"
  source $tnb_bd
} else {
  puts "tinynbiot: TNB_DIR not set, plain ADI design"
}
