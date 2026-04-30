# Projeto Counter - Genus + Xcelium + Simulação Pós-Síntese

Este projeto contém um exemplo completo:

1. Simulação RTL com Xcelium
2. Sintese com Cadence Genus
3. Relatórios de área, potência, gates e timing
4. Simulação pós-síntese usando a netlist gerada pelo Genus

## Estrutura do Projeto

```
genus_xcelium/
├── source/
│   └── counter.sv
├── tb/
│   └── counter_tb.sv
├── library/
│   ├── fast.lib
│   └── fast.v
├── run_rtl/
│   └── run_rtl.sh
├── run_synt/
│   └── run_post_synth.sh
└── run_counter.tcl
```

---

## Descrição dos Diretórios

- **source/**  
  Contém o código RTL do circuito (descrição em SystemVerilog).

- **tb/**  
  Testbench utilizado para validação funcional do design.

- **library/**  
  Bibliotecas utilizadas no processo de síntese:
  - `.lib` → biblioteca de timing
  - `.v` → modelos funcionais

- **run_rtl/**  
  Scripts para execução da simulação RTL.

- **run_synt/**  
  Scripts para execução da simulação pós-síntese.

- **run_counter.tcl**  
  Script principal de síntese no Cadence Genus.



## 1. Simulação RTL

```bash
cd run_rtl
chmod +x run_rtl.sh
./run_rtl.sh
```

Ou diretamente:

```bash
xrun -64bit -sv ../source/counter.sv ../tb/counter_tb.sv
```

## 2. Sintese no Genus

```bash
genus -files run_counter.tcl
```

O Genus vai gerar:

- netlist em "outputs/outputs_DATA/counter_netlist.v"
- relatorios em "reports/reports_DATA/"

## 3. Simulação pós-síntese

Após a síntese, rode:

```bash
cd run_synt
./run_post_synth.sh outputs/outputs_DATA/counter_netlist.v
```

## Observação importante

Para uma simulação pós-síntese industrial, você deve usar:

- `.lib` no Genus para síntese/timing
- `.v` oficial da biblioteca no Xcelium para simulação funcional
- `.sdf` para simulação com atrasos reais
