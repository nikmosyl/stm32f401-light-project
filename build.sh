#!/bin/bash
set -e

rm -rf build
mkdir build
cd build
echo "Dir created"

cmake ..
echo "Configurated"

make -j$(nproc)
echo "Compeled"

st-flash write stm32f401-blinky.bin 0x08000000
echo "Flash Done"
