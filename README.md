# Projeto Counter - Genus + Xcelium + Simulação Pós-Síntese

Este projeto contém um exemplo completo para aula/laboratório:

1. Simulação RTL com Xcelium
2. Síntese com Cadence Genus
3. Relatórios de área, potência, gates e timing
4. Simulação pós-síntese usando a netlist gerada pelo Genus

## Estrutura

```text
projeto_counter_pos_genus/
├── source/
│   └── counter.sv
├── tb/
│   └── counter_tb.sv
├── library/
│   ├── fast.lib <- coloque aqui sua biblioteca de timing
│   └── fast.v   <- modelos funcionais didáticos
├── scripts/
│   ├── run_rtl.sh
│   └── run_post_synth.sh
├── run_counter.tcl
├── outputs/
└── reports/
```

## 1. Simulação RTL

```bash
chmod +x scripts/run_rtl.sh scripts/run_post_synth.sh
./scripts/run_rtl.sh
```

ou diretamente:

```bash
xrun -64bit -sv tb/counter_tb.sv source/counter.sv
```

## 2. Síntese no Genus

Antes, coloque sua biblioteca de timing em:

```text
library/fast.lib
```

Depois rode:

```bash
genus -files run_counter.tcl
```

O Genus vai gerar:

- netlist em `outputs/outputs_DATA/counter_netlist.v`
- relatórios em `reports/reports_DATA/`

## 3. Simulação pós-síntese

Após a síntese, rode:

```bash
./scripts/run_post_synth.sh outputs/outputs_DATA/counter_netlist.v
```

## Observação importante

Para uma simulação pós-síntese industrial, você deve usar:

- `.lib` no Genus para síntese/timing
- `.v` oficial da biblioteca no Xcelium para simulação funcional
- `.sdf` para simulação com atrasos reais
