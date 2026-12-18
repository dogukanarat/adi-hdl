# tinynbiot on the ADRV9364-Z7020

The [tinynbiot](https://github.com/dogukanarat/tinynbiot) eNB runs on the ADRV9364-Z7020 SOM. This project is the
ADI reference design of `projects/adrv9364z7020` plus the tinynbiot programmable-logic IP (the turbo decoder of the
eNB's uplink).

| Directory | Carrier | Device tree |
| --- | --- | --- |
| `ccbob_lvds` | ADRV1CRR-BOB, LVDS interface | `zynq-adrv9364-z7020-bob.dts` |

The ADI block design is sourced unchanged from `projects/adrv9364z7020/common`. This directory adds only:

- `ccbob_lvds/`: the project files, which point at the ADI common files;
- `tnb_bd.tcl`: the hook that sources `hw/fpga/bd/tnb_bd.tcl` of a tinynbiot checkout named by `TNB_DIR`.

The tinynbiot IP, its block-design Tcl and its HLS sources live in the tinynbiot repository, next to the C++ model
and the tests that check them.

## Build

Vivado 2026.1 (the version that `scripts/adi_env.tcl` requires on `main`).

```sh
source /tools/Xilinx/2026.1/Vivado/settings64.sh
export TNB_DIR=~/tinynbiot          # leave unset for the plain ADI design
cd projects/tnb_adrv9364z7020/ccbob_lvds
make
```

The hardware description is `tnb_adrv9364z7020_ccbob_lvds.sdk/system_top.xsa`. The board image of
`tinynbiot-yocto` takes its System Device Tree:

```sh
sdtgen -eval "set_dt_param -dir sdt -xsa tnb_adrv9364z7020_ccbob_lvds.sdk/system_top.xsa; generate_sdt"
tinynbiot-yocto/scripts/gen-machine.sh sdt
```

## Upstream updates

The fork's `main` follows `analogdevicesinc/hdl` `main`. Only `projects/tnb_adrv9364z7020/` is ours, so an upstream
merge does not conflict. After a merge that moves the required Vivado version, the build machine moves with it.
