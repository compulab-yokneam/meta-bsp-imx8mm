# Building the UCM-iMX8M-Mini kernel on Wrynose

From the Wrynose top-level directory:

```sh
source compulab-setup-env build-ucm-imx8m-mini
bitbake linux-compulab
```

The `ucm-imx8m-mini` machine selects `linux-compulab` 6.18.37. This recipe
pins NXP's `lf-6.18.y` commit `6e694eda40aabd6671fca82b5416dbd76beeebb9`
and applies the UCM-iMX8M-Mini device trees and CompuLab ARM64 defconfig from
CompuLab's `linux-compulab_v6.18.20` branch. The board patch adapts the camera
and GPU device tree nodes to NXP's 6.18.37 bindings.

The three device trees deployed for this machine are
`ucm-imx8m-mini.dtb`, `ucm-imx8m-mini-rev1.4.dtb`, and
`ucm-imx8m-mini-thermal.dtb`. The thermal variant is intended for lab use.

To build a complete image:

```sh
bitbake imx-image-full
```

Chromium is optional and defaults to off in the setup template. This build
configuration omits it.

A successful build verifies that the recipe, kernel configuration and device
trees compile. Booting each hardware revision is still needed to validate the
board peripherals.

## Legacy CompuLab kernel instructions for other i.MX8M Mini products



Supported CompuLab machines:
* [**ucm-imx8m-mini**](https://www.compulab.com/products/computer-on-modules/ucm-imx8m-mini-nxp-i-mx-8m-mini-som-system-on-module-computer)
* [**mcm-imx8m-mini**](https://www.compulab.com/products/computer-on-modules/mcm-imx8m-mini-nxp-i-mx-8m-mini-solder-down-som-system-on-module)
* [**IOT-GATE-iMX8**](https://www.compulab.com/products/iot-gateways/iot-gate-imx8-industrial-arm-iot-gateway)

Define `MACHINE` environment variable for the target product:

|Machine|Command Line|
|---|---|
|ucm-imx8m-mini|```export MACHINE=ucm-imx8m-mini```
|mcm-imx8m-mini|```export MACHINE=mcm-imx8m-mini```
|iot-gate-imx8|```export MACHINE=iot-gate-imx8```

Define the required branch:

```export CPL_BRANCH=linux-compulab_v6.6.52```

## Prerequisites
It is up to developer to setup arm64 build environment:
* Download the [GNU tool chain](https://github.com/compulab-yokneam/meta-bsp-imx8mm/blob/iot-gate-imx8-r4.1/Documentation/toolchain.md)
* Create a folder to organize the files:
<pre>
mkdir imx8mm
cd imx8mm
</pre>
## Download CompuLab Linux Kernel setup
<pre>
git clone --single-branch -b ${CPL_BRANCH} https://github.com/compulab-yokneam/linux-compulab.git
</pre>

## Compile the Kernel
<pre>
make -C linux-compulab cl-imx8m-mini_defconfig ${MACHINE}.config
make -C linux-compulab
</pre>
