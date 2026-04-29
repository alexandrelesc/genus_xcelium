#!/bin/bash

echo "===================================="
echo "Simulacao pos-sintese com Xcelium"
echo "===================================="

# Uso:
# ./scripts/run_post_synth.sh outputs/outputs_DATA/counter_netlist.v

if [ -z "$1" ]; then
    echo "ERRO: informe o caminho da netlist gerada pelo Genus."
    echo "Exemplo: ./scripts/run_post_synth.sh outputs/outputs_Apr28-10-30-00/counter_netlist.v"
    exit 1
fi

NETLIST=$1

xrun -64bit -sv \
    tb/counter_tb.sv \
    "$NETLIST" \
    library/cell_models_didaticos.v
