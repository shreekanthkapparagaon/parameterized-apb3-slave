#!/usr/bin/env bash

set -e

########################################
# Project Configuration
########################################

PROJECT="Parameterized APB3 Slave Peripheral"

OUT="apb3_slave.out"
VCD="apb3_slave.vcd"

RTL_DIR="../rtl"
TB_DIR="../tb"

########################################
# GTKWave
########################################

GTKWAVE="gtkwave"

echo
echo "=========================================="
echo " $PROJECT"
echo "=========================================="
echo

########################################
# Compile
########################################

echo "[1/3] Compiling..."

iverilog -g2012 \
-I"$RTL_DIR" \
-o "$OUT" \
"$RTL_DIR/apb3_slave.v" \
"$TB_DIR/apb_master_model.v" \
"$TB_DIR/tb_apb3_slave.v"

echo "✓ Compile successful"

########################################
# Simulate
########################################

echo
echo "[2/3] Running simulation..."

vvp "$OUT"

########################################
# Check VCD
########################################

echo
echo "=========================================="
echo " Simulation Complete"
echo "=========================================="

if [ ! -f "$VCD" ]; then
    echo "✗ VCD not generated!"
    exit 1
fi

echo "✓ VCD generated : $(pwd)/$VCD"

########################################
# Open GTKWave
########################################

echo
echo "[3/3] Opening GTKWave..."

if [ -f "default.gtkw" ]; then

    echo "✓ Loading GTKWave layout..."

    gtkwave -a default.gtkw apb3_slave.vcd

else

    echo "GTKWave layout not found."
    gtkwave apb3_slave.vcd

fi