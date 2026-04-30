#!/bin/bash

echo "===================================="
echo "Simulacao RTL com Xcelium"
echo "===================================="

xrun -64bit -sv \
    ../tb/counter_tb.sv \
    ../source/counter.sv
