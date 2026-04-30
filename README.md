# Projeto Counter - Genus + Xcelium + Simulação Pós-Síntese

Este projeto contém um exemplo completo:

1. Simulação RTL com Xcelium
2. Sintese com Cadence Genus
3. Relatórios de área, potência, gates e timing
4. Simulação pós-síntese usando a netlist gerada pelo Genus

## Estrutura

genus_xcelium/
|-- source/
|---- counter.sv
|-- tb/
|---- counter_tb.sv
|-- library/
|---- fast.lib
|---- fast.v
|-- run_rtl/
|----  run_rtl.sh
|-- run_synt/
|---- run_post_synth.sh
|-- run_counter.tcl

## 1. Simulação RTL

cd run_rtl/
chmod +x run_rtl.sh
./run_rtl.sh

ou diretamente:

xrun -64bit -sv ../tb/counter_tb.sv ../source/counter.sv


## 2. Sintese no Genus

genus -files run_counter.tcl

O Genus vai gerar:

- netlist em "outputs/outputs_DATA/counter_netlist.v"
- relatorios em "reports/reports_DATA/"

## 3. Simulação pós-síntese

Após a síntese, rode:

cd run_synt/
./run_post_synth.sh outputs/outputs_DATA/counter_netlist.v


## Observação importante

Para uma simulação pós-síntese industrial, você deve usar:

- `.lib` no Genus para síntese/timing
- `.v` oficial da biblioteca no Xcelium para simulação funcional
- `.sdf` para simulação com atrasos reais
