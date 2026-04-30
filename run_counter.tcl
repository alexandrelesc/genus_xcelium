#### ============================================================
#### Script Genus - Sintese do contador com analise de timing
#### ============================================================

# Diretorio atual
set LOCAL_DIR [exec pwd]

# Caminhos do projeto
set RTL_PATH  $LOCAL_DIR/source
set LIB_PATH  $LOCAL_DIR/library

# Biblioteca de timing (.lib)
# Troque aqui caso sua biblioteca tenha outro nome.
set LIBRARY   gscl45nm.lib

# RTL e top-level
set RTL_FILE  counter.sv
set DESIGN    counter

# Data/hora para criar pastas unicas
set DATE [clock format [clock seconds] -format "%b%d-%H-%M-%S"]

# Pastas de saida
set OUT_DIR outputs/outputs_$DATE
set REP_DIR reports/reports_$DATE

file mkdir $OUT_DIR
file mkdir $REP_DIR

puts "===================================="
puts "Rodando sintese do design: $DESIGN"
puts "Biblioteca: $LIBRARY"
puts "===================================="

# Leitura da biblioteca e do RTL
read_lib $LIB_PATH/$LIBRARY
read_hdl -sv $RTL_PATH/$RTL_FILE

# Elaboracao do design
elaborate $DESIGN
current_design $DESIGN

# Checagem basica
check_design -unresolved

# ------------------------------------------------------------
# Constraints de timing
# ------------------------------------------------------------

# Clock de 10 ns = 100 MHz
create_clock -name clk -period 10 [get_ports clk]

# Atraso das entradas externas, exceto clock e reset
set_input_delay 1 -clock clk \
    [remove_from_collection [all_inputs] [get_ports {clk rst}]]

# Atraso requerido nas saidas externas
set_output_delay 1 -clock clk [all_outputs]

# ------------------------------------------------------------
# Sintese
# ------------------------------------------------------------
syn_gen
syn_map
syn_opt

# ------------------------------------------------------------
# Relatorios
# ------------------------------------------------------------
report area   > $REP_DIR/${DESIGN}_area.rpt
report power  > $REP_DIR/${DESIGN}_power.rpt
report gates  > $REP_DIR/${DESIGN}_gates.rpt
report timing -max_paths 10 > $REP_DIR/${DESIGN}_timing_10paths.rpt

# ------------------------------------------------------------
# Arquivos de saida
# ------------------------------------------------------------
write_hdl > $OUT_DIR/${DESIGN}_netlist.v
write_sdc > $OUT_DIR/${DESIGN}.sdc

# Opcional: SDF, caso sua versao/biblioteca suporte
# write_sdf > $OUT_DIR/${DESIGN}.sdf

puts "===================================="
puts "Sintese finalizada"
puts "Netlist: $OUT_DIR/${DESIGN}_netlist.v"
puts "Relatorios: $REP_DIR"
puts "===================================="

exit
