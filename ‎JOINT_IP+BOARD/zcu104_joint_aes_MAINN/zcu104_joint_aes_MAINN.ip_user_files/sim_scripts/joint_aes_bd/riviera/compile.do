transcript off
onbreak {quit -force}
onerror {quit -force}
transcript on

vlib work
vlib riviera/xilinx_vip
vlib riviera/xpm
vlib riviera/axi_infrastructure_v1_1_0
vlib riviera/axi_vip_v1_1_15
vlib riviera/zynq_ultra_ps_e_vip_v1_0_15
vlib riviera/xil_defaultlib
vlib riviera/axi_bram_ctrl_v4_1_9
vlib riviera/generic_baseblocks_v2_1_1
vlib riviera/axi_register_slice_v2_1_29
vlib riviera/fifo_generator_v13_2_9
vlib riviera/axi_data_fifo_v2_1_28
vlib riviera/axi_crossbar_v2_1_30
vlib riviera/axi_protocol_converter_v2_1_29
vlib riviera/axi_clock_converter_v2_1_28
vlib riviera/blk_mem_gen_v8_4_7
vlib riviera/axi_dwidth_converter_v2_1_29
vlib riviera/lib_cdc_v1_0_2
vlib riviera/proc_sys_reset_v5_0_14

vmap xilinx_vip riviera/xilinx_vip
vmap xpm riviera/xpm
vmap axi_infrastructure_v1_1_0 riviera/axi_infrastructure_v1_1_0
vmap axi_vip_v1_1_15 riviera/axi_vip_v1_1_15
vmap zynq_ultra_ps_e_vip_v1_0_15 riviera/zynq_ultra_ps_e_vip_v1_0_15
vmap xil_defaultlib riviera/xil_defaultlib
vmap axi_bram_ctrl_v4_1_9 riviera/axi_bram_ctrl_v4_1_9
vmap generic_baseblocks_v2_1_1 riviera/generic_baseblocks_v2_1_1
vmap axi_register_slice_v2_1_29 riviera/axi_register_slice_v2_1_29
vmap fifo_generator_v13_2_9 riviera/fifo_generator_v13_2_9
vmap axi_data_fifo_v2_1_28 riviera/axi_data_fifo_v2_1_28
vmap axi_crossbar_v2_1_30 riviera/axi_crossbar_v2_1_30
vmap axi_protocol_converter_v2_1_29 riviera/axi_protocol_converter_v2_1_29
vmap axi_clock_converter_v2_1_28 riviera/axi_clock_converter_v2_1_28
vmap blk_mem_gen_v8_4_7 riviera/blk_mem_gen_v8_4_7
vmap axi_dwidth_converter_v2_1_29 riviera/axi_dwidth_converter_v2_1_29
vmap lib_cdc_v1_0_2 riviera/lib_cdc_v1_0_2
vmap proc_sys_reset_v5_0_14 riviera/proc_sys_reset_v5_0_14

vlog -work xilinx_vip  -incr "+incdir+/home/prasanna/Xilinx_Vivado/Vivado/2023.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_15 -l zynq_ultra_ps_e_vip_v1_0_15 -l xil_defaultlib -l axi_bram_ctrl_v4_1_9 -l generic_baseblocks_v2_1_1 -l axi_register_slice_v2_1_29 -l fifo_generator_v13_2_9 -l axi_data_fifo_v2_1_28 -l axi_crossbar_v2_1_30 -l axi_protocol_converter_v2_1_29 -l axi_clock_converter_v2_1_28 -l blk_mem_gen_v8_4_7 -l axi_dwidth_converter_v2_1_29 -l lib_cdc_v1_0_2 -l proc_sys_reset_v5_0_14 \
"/home/prasanna/Xilinx_Vivado/Vivado/2023.2/data/xilinx_vip/hdl/axi4stream_vip_axi4streampc.sv" \
"/home/prasanna/Xilinx_Vivado/Vivado/2023.2/data/xilinx_vip/hdl/axi_vip_axi4pc.sv" \
"/home/prasanna/Xilinx_Vivado/Vivado/2023.2/data/xilinx_vip/hdl/xil_common_vip_pkg.sv" \
"/home/prasanna/Xilinx_Vivado/Vivado/2023.2/data/xilinx_vip/hdl/axi4stream_vip_pkg.sv" \
"/home/prasanna/Xilinx_Vivado/Vivado/2023.2/data/xilinx_vip/hdl/axi_vip_pkg.sv" \
"/home/prasanna/Xilinx_Vivado/Vivado/2023.2/data/xilinx_vip/hdl/axi4stream_vip_if.sv" \
"/home/prasanna/Xilinx_Vivado/Vivado/2023.2/data/xilinx_vip/hdl/axi_vip_if.sv" \
"/home/prasanna/Xilinx_Vivado/Vivado/2023.2/data/xilinx_vip/hdl/clk_vip_if.sv" \
"/home/prasanna/Xilinx_Vivado/Vivado/2023.2/data/xilinx_vip/hdl/rst_vip_if.sv" \

vlog -work xpm  -incr "+incdir+../../../../zcu104_joint_aes_MAINN.gen/sources_1/bd/joint_aes_bd/ipshared/ec67/hdl" "+incdir+../../../../zcu104_joint_aes_MAINN.gen/sources_1/bd/joint_aes_bd/ipshared/2fcd/hdl" "+incdir+/home/prasanna/Xilinx_Vivado/Vivado/2023.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_15 -l zynq_ultra_ps_e_vip_v1_0_15 -l xil_defaultlib -l axi_bram_ctrl_v4_1_9 -l generic_baseblocks_v2_1_1 -l axi_register_slice_v2_1_29 -l fifo_generator_v13_2_9 -l axi_data_fifo_v2_1_28 -l axi_crossbar_v2_1_30 -l axi_protocol_converter_v2_1_29 -l axi_clock_converter_v2_1_28 -l blk_mem_gen_v8_4_7 -l axi_dwidth_converter_v2_1_29 -l lib_cdc_v1_0_2 -l proc_sys_reset_v5_0_14 \
"/home/prasanna/Xilinx_Vivado/Vivado/2023.2/data/ip/xpm/xpm_cdc/hdl/xpm_cdc.sv" \
"/home/prasanna/Xilinx_Vivado/Vivado/2023.2/data/ip/xpm/xpm_memory/hdl/xpm_memory.sv" \

vcom -work xpm -93  -incr \
"/home/prasanna/Xilinx_Vivado/Vivado/2023.2/data/ip/xpm/xpm_VCOMP.vhd" \

vlog -work axi_infrastructure_v1_1_0  -incr -v2k5 "+incdir+../../../../zcu104_joint_aes_MAINN.gen/sources_1/bd/joint_aes_bd/ipshared/ec67/hdl" "+incdir+../../../../zcu104_joint_aes_MAINN.gen/sources_1/bd/joint_aes_bd/ipshared/2fcd/hdl" "+incdir+/home/prasanna/Xilinx_Vivado/Vivado/2023.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_15 -l zynq_ultra_ps_e_vip_v1_0_15 -l xil_defaultlib -l axi_bram_ctrl_v4_1_9 -l generic_baseblocks_v2_1_1 -l axi_register_slice_v2_1_29 -l fifo_generator_v13_2_9 -l axi_data_fifo_v2_1_28 -l axi_crossbar_v2_1_30 -l axi_protocol_converter_v2_1_29 -l axi_clock_converter_v2_1_28 -l blk_mem_gen_v8_4_7 -l axi_dwidth_converter_v2_1_29 -l lib_cdc_v1_0_2 -l proc_sys_reset_v5_0_14 \
"../../../../zcu104_joint_aes_MAINN.gen/sources_1/bd/joint_aes_bd/ipshared/ec67/hdl/axi_infrastructure_v1_1_vl_rfs.v" \

vlog -work axi_vip_v1_1_15  -incr "+incdir+../../../../zcu104_joint_aes_MAINN.gen/sources_1/bd/joint_aes_bd/ipshared/ec67/hdl" "+incdir+../../../../zcu104_joint_aes_MAINN.gen/sources_1/bd/joint_aes_bd/ipshared/2fcd/hdl" "+incdir+/home/prasanna/Xilinx_Vivado/Vivado/2023.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_15 -l zynq_ultra_ps_e_vip_v1_0_15 -l xil_defaultlib -l axi_bram_ctrl_v4_1_9 -l generic_baseblocks_v2_1_1 -l axi_register_slice_v2_1_29 -l fifo_generator_v13_2_9 -l axi_data_fifo_v2_1_28 -l axi_crossbar_v2_1_30 -l axi_protocol_converter_v2_1_29 -l axi_clock_converter_v2_1_28 -l blk_mem_gen_v8_4_7 -l axi_dwidth_converter_v2_1_29 -l lib_cdc_v1_0_2 -l proc_sys_reset_v5_0_14 \
"../../../../zcu104_joint_aes_MAINN.gen/sources_1/bd/joint_aes_bd/ipshared/5753/hdl/axi_vip_v1_1_vl_rfs.sv" \

vlog -work zynq_ultra_ps_e_vip_v1_0_15  -incr "+incdir+../../../../zcu104_joint_aes_MAINN.gen/sources_1/bd/joint_aes_bd/ipshared/ec67/hdl" "+incdir+../../../../zcu104_joint_aes_MAINN.gen/sources_1/bd/joint_aes_bd/ipshared/2fcd/hdl" "+incdir+/home/prasanna/Xilinx_Vivado/Vivado/2023.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_15 -l zynq_ultra_ps_e_vip_v1_0_15 -l xil_defaultlib -l axi_bram_ctrl_v4_1_9 -l generic_baseblocks_v2_1_1 -l axi_register_slice_v2_1_29 -l fifo_generator_v13_2_9 -l axi_data_fifo_v2_1_28 -l axi_crossbar_v2_1_30 -l axi_protocol_converter_v2_1_29 -l axi_clock_converter_v2_1_28 -l blk_mem_gen_v8_4_7 -l axi_dwidth_converter_v2_1_29 -l lib_cdc_v1_0_2 -l proc_sys_reset_v5_0_14 \
"../../../../zcu104_joint_aes_MAINN.gen/sources_1/bd/joint_aes_bd/ipshared/2fcd/hdl/zynq_ultra_ps_e_vip_v1_0_vl_rfs.sv" \

vlog -work xil_defaultlib  -incr -v2k5 "+incdir+../../../../zcu104_joint_aes_MAINN.gen/sources_1/bd/joint_aes_bd/ipshared/ec67/hdl" "+incdir+../../../../zcu104_joint_aes_MAINN.gen/sources_1/bd/joint_aes_bd/ipshared/2fcd/hdl" "+incdir+/home/prasanna/Xilinx_Vivado/Vivado/2023.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_15 -l zynq_ultra_ps_e_vip_v1_0_15 -l xil_defaultlib -l axi_bram_ctrl_v4_1_9 -l generic_baseblocks_v2_1_1 -l axi_register_slice_v2_1_29 -l fifo_generator_v13_2_9 -l axi_data_fifo_v2_1_28 -l axi_crossbar_v2_1_30 -l axi_protocol_converter_v2_1_29 -l axi_clock_converter_v2_1_28 -l blk_mem_gen_v8_4_7 -l axi_dwidth_converter_v2_1_29 -l lib_cdc_v1_0_2 -l proc_sys_reset_v5_0_14 \
"../../../bd/joint_aes_bd/ip/joint_aes_bd_zynq_ultra_ps_e_0_0/sim/joint_aes_bd_zynq_ultra_ps_e_0_0_vip_wrapper.v" \
"../../../bd/joint_aes_bd/ipshared/625e/src/aes128_encrypt.v" \
"../../../bd/joint_aes_bd/ipshared/625e/src/aes_add_round_keys.v" \
"../../../bd/joint_aes_bd/ipshared/625e/src/aes_final_round.v" \
"../../../bd/joint_aes_bd/ipshared/625e/src/aes_key_expand.v" \
"../../../bd/joint_aes_bd/ipshared/625e/src/aes_mix_columns.v" \
"../../../bd/joint_aes_bd/ipshared/625e/src/aes_round.v" \
"../../../bd/joint_aes_bd/ipshared/625e/src/aes_sbox.v" \
"../../../bd/joint_aes_bd/ipshared/625e/src/aes_shift_rows.v" \
"../../../bd/joint_aes_bd/ipshared/625e/src/aes_sub_bytes.v" \
"../../../bd/joint_aes_bd/ipshared/625e/src/aes_axi_lite.v" \
"../../../bd/joint_aes_bd/ip/joint_aes_bd_aes_axi_lite_0_0/sim/joint_aes_bd_aes_axi_lite_0_0.v" \
"../../../bd/joint_aes_bd/ipshared/84c6/src/aes_decrypt_axi_S00_AXI.v" \
"../../../bd/joint_aes_bd/ipshared/84c6/src/aes_inv_cipher.v" \
"../../../bd/joint_aes_bd/ipshared/84c6/src/inv_mix_columns.v" \
"../../../bd/joint_aes_bd/ipshared/84c6/src/inv_shift_rows.v" \
"../../../bd/joint_aes_bd/ipshared/84c6/src/inv_sub_bytes.v" \
"../../../bd/joint_aes_bd/ipshared/84c6/src/key_expansion.v" \
"../../../bd/joint_aes_bd/ipshared/84c6/src/aes_decrypt_axi.v" \
"../../../bd/joint_aes_bd/ip/joint_aes_bd_aes_decrypt_axi_0_0/sim/joint_aes_bd_aes_decrypt_axi_0_0.v" \

vcom -work axi_bram_ctrl_v4_1_9 -93  -incr \
"../../../../zcu104_joint_aes_MAINN.gen/sources_1/bd/joint_aes_bd/ipshared/5ed7/hdl/axi_bram_ctrl_v4_1_rfs.vhd" \

vcom -work xil_defaultlib -93  -incr \
"../../../bd/joint_aes_bd/ip/joint_aes_bd_axi_bram_ctrl_0_0/sim/joint_aes_bd_axi_bram_ctrl_0_0.vhd" \

vlog -work generic_baseblocks_v2_1_1  -incr -v2k5 "+incdir+../../../../zcu104_joint_aes_MAINN.gen/sources_1/bd/joint_aes_bd/ipshared/ec67/hdl" "+incdir+../../../../zcu104_joint_aes_MAINN.gen/sources_1/bd/joint_aes_bd/ipshared/2fcd/hdl" "+incdir+/home/prasanna/Xilinx_Vivado/Vivado/2023.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_15 -l zynq_ultra_ps_e_vip_v1_0_15 -l xil_defaultlib -l axi_bram_ctrl_v4_1_9 -l generic_baseblocks_v2_1_1 -l axi_register_slice_v2_1_29 -l fifo_generator_v13_2_9 -l axi_data_fifo_v2_1_28 -l axi_crossbar_v2_1_30 -l axi_protocol_converter_v2_1_29 -l axi_clock_converter_v2_1_28 -l blk_mem_gen_v8_4_7 -l axi_dwidth_converter_v2_1_29 -l lib_cdc_v1_0_2 -l proc_sys_reset_v5_0_14 \
"../../../../zcu104_joint_aes_MAINN.gen/sources_1/bd/joint_aes_bd/ipshared/10ab/hdl/generic_baseblocks_v2_1_vl_rfs.v" \

vlog -work axi_register_slice_v2_1_29  -incr -v2k5 "+incdir+../../../../zcu104_joint_aes_MAINN.gen/sources_1/bd/joint_aes_bd/ipshared/ec67/hdl" "+incdir+../../../../zcu104_joint_aes_MAINN.gen/sources_1/bd/joint_aes_bd/ipshared/2fcd/hdl" "+incdir+/home/prasanna/Xilinx_Vivado/Vivado/2023.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_15 -l zynq_ultra_ps_e_vip_v1_0_15 -l xil_defaultlib -l axi_bram_ctrl_v4_1_9 -l generic_baseblocks_v2_1_1 -l axi_register_slice_v2_1_29 -l fifo_generator_v13_2_9 -l axi_data_fifo_v2_1_28 -l axi_crossbar_v2_1_30 -l axi_protocol_converter_v2_1_29 -l axi_clock_converter_v2_1_28 -l blk_mem_gen_v8_4_7 -l axi_dwidth_converter_v2_1_29 -l lib_cdc_v1_0_2 -l proc_sys_reset_v5_0_14 \
"../../../../zcu104_joint_aes_MAINN.gen/sources_1/bd/joint_aes_bd/ipshared/ff9f/hdl/axi_register_slice_v2_1_vl_rfs.v" \

vlog -work fifo_generator_v13_2_9  -incr -v2k5 "+incdir+../../../../zcu104_joint_aes_MAINN.gen/sources_1/bd/joint_aes_bd/ipshared/ec67/hdl" "+incdir+../../../../zcu104_joint_aes_MAINN.gen/sources_1/bd/joint_aes_bd/ipshared/2fcd/hdl" "+incdir+/home/prasanna/Xilinx_Vivado/Vivado/2023.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_15 -l zynq_ultra_ps_e_vip_v1_0_15 -l xil_defaultlib -l axi_bram_ctrl_v4_1_9 -l generic_baseblocks_v2_1_1 -l axi_register_slice_v2_1_29 -l fifo_generator_v13_2_9 -l axi_data_fifo_v2_1_28 -l axi_crossbar_v2_1_30 -l axi_protocol_converter_v2_1_29 -l axi_clock_converter_v2_1_28 -l blk_mem_gen_v8_4_7 -l axi_dwidth_converter_v2_1_29 -l lib_cdc_v1_0_2 -l proc_sys_reset_v5_0_14 \
"../../../../zcu104_joint_aes_MAINN.gen/sources_1/bd/joint_aes_bd/ipshared/ac72/simulation/fifo_generator_vlog_beh.v" \

vcom -work fifo_generator_v13_2_9 -93  -incr \
"../../../../zcu104_joint_aes_MAINN.gen/sources_1/bd/joint_aes_bd/ipshared/ac72/hdl/fifo_generator_v13_2_rfs.vhd" \

vlog -work fifo_generator_v13_2_9  -incr -v2k5 "+incdir+../../../../zcu104_joint_aes_MAINN.gen/sources_1/bd/joint_aes_bd/ipshared/ec67/hdl" "+incdir+../../../../zcu104_joint_aes_MAINN.gen/sources_1/bd/joint_aes_bd/ipshared/2fcd/hdl" "+incdir+/home/prasanna/Xilinx_Vivado/Vivado/2023.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_15 -l zynq_ultra_ps_e_vip_v1_0_15 -l xil_defaultlib -l axi_bram_ctrl_v4_1_9 -l generic_baseblocks_v2_1_1 -l axi_register_slice_v2_1_29 -l fifo_generator_v13_2_9 -l axi_data_fifo_v2_1_28 -l axi_crossbar_v2_1_30 -l axi_protocol_converter_v2_1_29 -l axi_clock_converter_v2_1_28 -l blk_mem_gen_v8_4_7 -l axi_dwidth_converter_v2_1_29 -l lib_cdc_v1_0_2 -l proc_sys_reset_v5_0_14 \
"../../../../zcu104_joint_aes_MAINN.gen/sources_1/bd/joint_aes_bd/ipshared/ac72/hdl/fifo_generator_v13_2_rfs.v" \

vlog -work axi_data_fifo_v2_1_28  -incr -v2k5 "+incdir+../../../../zcu104_joint_aes_MAINN.gen/sources_1/bd/joint_aes_bd/ipshared/ec67/hdl" "+incdir+../../../../zcu104_joint_aes_MAINN.gen/sources_1/bd/joint_aes_bd/ipshared/2fcd/hdl" "+incdir+/home/prasanna/Xilinx_Vivado/Vivado/2023.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_15 -l zynq_ultra_ps_e_vip_v1_0_15 -l xil_defaultlib -l axi_bram_ctrl_v4_1_9 -l generic_baseblocks_v2_1_1 -l axi_register_slice_v2_1_29 -l fifo_generator_v13_2_9 -l axi_data_fifo_v2_1_28 -l axi_crossbar_v2_1_30 -l axi_protocol_converter_v2_1_29 -l axi_clock_converter_v2_1_28 -l blk_mem_gen_v8_4_7 -l axi_dwidth_converter_v2_1_29 -l lib_cdc_v1_0_2 -l proc_sys_reset_v5_0_14 \
"../../../../zcu104_joint_aes_MAINN.gen/sources_1/bd/joint_aes_bd/ipshared/279e/hdl/axi_data_fifo_v2_1_vl_rfs.v" \

vlog -work axi_crossbar_v2_1_30  -incr -v2k5 "+incdir+../../../../zcu104_joint_aes_MAINN.gen/sources_1/bd/joint_aes_bd/ipshared/ec67/hdl" "+incdir+../../../../zcu104_joint_aes_MAINN.gen/sources_1/bd/joint_aes_bd/ipshared/2fcd/hdl" "+incdir+/home/prasanna/Xilinx_Vivado/Vivado/2023.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_15 -l zynq_ultra_ps_e_vip_v1_0_15 -l xil_defaultlib -l axi_bram_ctrl_v4_1_9 -l generic_baseblocks_v2_1_1 -l axi_register_slice_v2_1_29 -l fifo_generator_v13_2_9 -l axi_data_fifo_v2_1_28 -l axi_crossbar_v2_1_30 -l axi_protocol_converter_v2_1_29 -l axi_clock_converter_v2_1_28 -l blk_mem_gen_v8_4_7 -l axi_dwidth_converter_v2_1_29 -l lib_cdc_v1_0_2 -l proc_sys_reset_v5_0_14 \
"../../../../zcu104_joint_aes_MAINN.gen/sources_1/bd/joint_aes_bd/ipshared/fb47/hdl/axi_crossbar_v2_1_vl_rfs.v" \

vlog -work xil_defaultlib  -incr -v2k5 "+incdir+../../../../zcu104_joint_aes_MAINN.gen/sources_1/bd/joint_aes_bd/ipshared/ec67/hdl" "+incdir+../../../../zcu104_joint_aes_MAINN.gen/sources_1/bd/joint_aes_bd/ipshared/2fcd/hdl" "+incdir+/home/prasanna/Xilinx_Vivado/Vivado/2023.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_15 -l zynq_ultra_ps_e_vip_v1_0_15 -l xil_defaultlib -l axi_bram_ctrl_v4_1_9 -l generic_baseblocks_v2_1_1 -l axi_register_slice_v2_1_29 -l fifo_generator_v13_2_9 -l axi_data_fifo_v2_1_28 -l axi_crossbar_v2_1_30 -l axi_protocol_converter_v2_1_29 -l axi_clock_converter_v2_1_28 -l blk_mem_gen_v8_4_7 -l axi_dwidth_converter_v2_1_29 -l lib_cdc_v1_0_2 -l proc_sys_reset_v5_0_14 \
"../../../bd/joint_aes_bd/ip/joint_aes_bd_xbar_0/sim/joint_aes_bd_xbar_0.v" \

vlog -work axi_protocol_converter_v2_1_29  -incr -v2k5 "+incdir+../../../../zcu104_joint_aes_MAINN.gen/sources_1/bd/joint_aes_bd/ipshared/ec67/hdl" "+incdir+../../../../zcu104_joint_aes_MAINN.gen/sources_1/bd/joint_aes_bd/ipshared/2fcd/hdl" "+incdir+/home/prasanna/Xilinx_Vivado/Vivado/2023.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_15 -l zynq_ultra_ps_e_vip_v1_0_15 -l xil_defaultlib -l axi_bram_ctrl_v4_1_9 -l generic_baseblocks_v2_1_1 -l axi_register_slice_v2_1_29 -l fifo_generator_v13_2_9 -l axi_data_fifo_v2_1_28 -l axi_crossbar_v2_1_30 -l axi_protocol_converter_v2_1_29 -l axi_clock_converter_v2_1_28 -l blk_mem_gen_v8_4_7 -l axi_dwidth_converter_v2_1_29 -l lib_cdc_v1_0_2 -l proc_sys_reset_v5_0_14 \
"../../../../zcu104_joint_aes_MAINN.gen/sources_1/bd/joint_aes_bd/ipshared/a63f/hdl/axi_protocol_converter_v2_1_vl_rfs.v" \

vlog -work axi_clock_converter_v2_1_28  -incr -v2k5 "+incdir+../../../../zcu104_joint_aes_MAINN.gen/sources_1/bd/joint_aes_bd/ipshared/ec67/hdl" "+incdir+../../../../zcu104_joint_aes_MAINN.gen/sources_1/bd/joint_aes_bd/ipshared/2fcd/hdl" "+incdir+/home/prasanna/Xilinx_Vivado/Vivado/2023.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_15 -l zynq_ultra_ps_e_vip_v1_0_15 -l xil_defaultlib -l axi_bram_ctrl_v4_1_9 -l generic_baseblocks_v2_1_1 -l axi_register_slice_v2_1_29 -l fifo_generator_v13_2_9 -l axi_data_fifo_v2_1_28 -l axi_crossbar_v2_1_30 -l axi_protocol_converter_v2_1_29 -l axi_clock_converter_v2_1_28 -l blk_mem_gen_v8_4_7 -l axi_dwidth_converter_v2_1_29 -l lib_cdc_v1_0_2 -l proc_sys_reset_v5_0_14 \
"../../../../zcu104_joint_aes_MAINN.gen/sources_1/bd/joint_aes_bd/ipshared/769c/hdl/axi_clock_converter_v2_1_vl_rfs.v" \

vlog -work blk_mem_gen_v8_4_7  -incr -v2k5 "+incdir+../../../../zcu104_joint_aes_MAINN.gen/sources_1/bd/joint_aes_bd/ipshared/ec67/hdl" "+incdir+../../../../zcu104_joint_aes_MAINN.gen/sources_1/bd/joint_aes_bd/ipshared/2fcd/hdl" "+incdir+/home/prasanna/Xilinx_Vivado/Vivado/2023.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_15 -l zynq_ultra_ps_e_vip_v1_0_15 -l xil_defaultlib -l axi_bram_ctrl_v4_1_9 -l generic_baseblocks_v2_1_1 -l axi_register_slice_v2_1_29 -l fifo_generator_v13_2_9 -l axi_data_fifo_v2_1_28 -l axi_crossbar_v2_1_30 -l axi_protocol_converter_v2_1_29 -l axi_clock_converter_v2_1_28 -l blk_mem_gen_v8_4_7 -l axi_dwidth_converter_v2_1_29 -l lib_cdc_v1_0_2 -l proc_sys_reset_v5_0_14 \
"../../../../zcu104_joint_aes_MAINN.gen/sources_1/bd/joint_aes_bd/ipshared/3c0c/simulation/blk_mem_gen_v8_4.v" \

vlog -work axi_dwidth_converter_v2_1_29  -incr -v2k5 "+incdir+../../../../zcu104_joint_aes_MAINN.gen/sources_1/bd/joint_aes_bd/ipshared/ec67/hdl" "+incdir+../../../../zcu104_joint_aes_MAINN.gen/sources_1/bd/joint_aes_bd/ipshared/2fcd/hdl" "+incdir+/home/prasanna/Xilinx_Vivado/Vivado/2023.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_15 -l zynq_ultra_ps_e_vip_v1_0_15 -l xil_defaultlib -l axi_bram_ctrl_v4_1_9 -l generic_baseblocks_v2_1_1 -l axi_register_slice_v2_1_29 -l fifo_generator_v13_2_9 -l axi_data_fifo_v2_1_28 -l axi_crossbar_v2_1_30 -l axi_protocol_converter_v2_1_29 -l axi_clock_converter_v2_1_28 -l blk_mem_gen_v8_4_7 -l axi_dwidth_converter_v2_1_29 -l lib_cdc_v1_0_2 -l proc_sys_reset_v5_0_14 \
"../../../../zcu104_joint_aes_MAINN.gen/sources_1/bd/joint_aes_bd/ipshared/670d/hdl/axi_dwidth_converter_v2_1_vl_rfs.v" \

vlog -work xil_defaultlib  -incr -v2k5 "+incdir+../../../../zcu104_joint_aes_MAINN.gen/sources_1/bd/joint_aes_bd/ipshared/ec67/hdl" "+incdir+../../../../zcu104_joint_aes_MAINN.gen/sources_1/bd/joint_aes_bd/ipshared/2fcd/hdl" "+incdir+/home/prasanna/Xilinx_Vivado/Vivado/2023.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_15 -l zynq_ultra_ps_e_vip_v1_0_15 -l xil_defaultlib -l axi_bram_ctrl_v4_1_9 -l generic_baseblocks_v2_1_1 -l axi_register_slice_v2_1_29 -l fifo_generator_v13_2_9 -l axi_data_fifo_v2_1_28 -l axi_crossbar_v2_1_30 -l axi_protocol_converter_v2_1_29 -l axi_clock_converter_v2_1_28 -l blk_mem_gen_v8_4_7 -l axi_dwidth_converter_v2_1_29 -l lib_cdc_v1_0_2 -l proc_sys_reset_v5_0_14 \
"../../../bd/joint_aes_bd/ip/joint_aes_bd_auto_ds_0/sim/joint_aes_bd_auto_ds_0.v" \
"../../../bd/joint_aes_bd/ip/joint_aes_bd_auto_pc_0/sim/joint_aes_bd_auto_pc_0.v" \
"../../../bd/joint_aes_bd/ip/joint_aes_bd_auto_ds_1/sim/joint_aes_bd_auto_ds_1.v" \
"../../../bd/joint_aes_bd/ip/joint_aes_bd_auto_pc_1/sim/joint_aes_bd_auto_pc_1.v" \
"../../../bd/joint_aes_bd/ip/joint_aes_bd_auto_ds_2/sim/joint_aes_bd_auto_ds_2.v" \

vcom -work lib_cdc_v1_0_2 -93  -incr \
"../../../../zcu104_joint_aes_MAINN.gen/sources_1/bd/joint_aes_bd/ipshared/ef1e/hdl/lib_cdc_v1_0_rfs.vhd" \

vcom -work proc_sys_reset_v5_0_14 -93  -incr \
"../../../../zcu104_joint_aes_MAINN.gen/sources_1/bd/joint_aes_bd/ipshared/408c/hdl/proc_sys_reset_v5_0_vh_rfs.vhd" \

vcom -work xil_defaultlib -93  -incr \
"../../../bd/joint_aes_bd/ip/joint_aes_bd_rst_ps8_0_100M_0/sim/joint_aes_bd_rst_ps8_0_100M_0.vhd" \

vlog -work xil_defaultlib  -incr -v2k5 "+incdir+../../../../zcu104_joint_aes_MAINN.gen/sources_1/bd/joint_aes_bd/ipshared/ec67/hdl" "+incdir+../../../../zcu104_joint_aes_MAINN.gen/sources_1/bd/joint_aes_bd/ipshared/2fcd/hdl" "+incdir+/home/prasanna/Xilinx_Vivado/Vivado/2023.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_15 -l zynq_ultra_ps_e_vip_v1_0_15 -l xil_defaultlib -l axi_bram_ctrl_v4_1_9 -l generic_baseblocks_v2_1_1 -l axi_register_slice_v2_1_29 -l fifo_generator_v13_2_9 -l axi_data_fifo_v2_1_28 -l axi_crossbar_v2_1_30 -l axi_protocol_converter_v2_1_29 -l axi_clock_converter_v2_1_28 -l blk_mem_gen_v8_4_7 -l axi_dwidth_converter_v2_1_29 -l lib_cdc_v1_0_2 -l proc_sys_reset_v5_0_14 \
"../../../bd/joint_aes_bd/ip/joint_aes_bd_axi_bram_ctrl_0_bram_0/sim/joint_aes_bd_axi_bram_ctrl_0_bram_0.v" \
"../../../bd/joint_aes_bd/sim/joint_aes_bd.v" \

vlog -work xil_defaultlib \
"glbl.v"

