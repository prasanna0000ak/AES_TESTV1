vlib modelsim_lib/work
vlib modelsim_lib/msim

vlib modelsim_lib/msim/xilinx_vip
vlib modelsim_lib/msim/xpm
vlib modelsim_lib/msim/axi_infrastructure_v1_1_0
vlib modelsim_lib/msim/axi_vip_v1_1_15
vlib modelsim_lib/msim/zynq_ultra_ps_e_vip_v1_0_15
vlib modelsim_lib/msim/xil_defaultlib
vlib modelsim_lib/msim/generic_baseblocks_v2_1_1
vlib modelsim_lib/msim/axi_register_slice_v2_1_29
vlib modelsim_lib/msim/fifo_generator_v13_2_9
vlib modelsim_lib/msim/axi_data_fifo_v2_1_28
vlib modelsim_lib/msim/axi_crossbar_v2_1_30
vlib modelsim_lib/msim/axi_protocol_converter_v2_1_29
vlib modelsim_lib/msim/axi_clock_converter_v2_1_28
vlib modelsim_lib/msim/blk_mem_gen_v8_4_7
vlib modelsim_lib/msim/axi_dwidth_converter_v2_1_29
vlib modelsim_lib/msim/lib_cdc_v1_0_2
vlib modelsim_lib/msim/proc_sys_reset_v5_0_14

vmap xilinx_vip modelsim_lib/msim/xilinx_vip
vmap xpm modelsim_lib/msim/xpm
vmap axi_infrastructure_v1_1_0 modelsim_lib/msim/axi_infrastructure_v1_1_0
vmap axi_vip_v1_1_15 modelsim_lib/msim/axi_vip_v1_1_15
vmap zynq_ultra_ps_e_vip_v1_0_15 modelsim_lib/msim/zynq_ultra_ps_e_vip_v1_0_15
vmap xil_defaultlib modelsim_lib/msim/xil_defaultlib
vmap generic_baseblocks_v2_1_1 modelsim_lib/msim/generic_baseblocks_v2_1_1
vmap axi_register_slice_v2_1_29 modelsim_lib/msim/axi_register_slice_v2_1_29
vmap fifo_generator_v13_2_9 modelsim_lib/msim/fifo_generator_v13_2_9
vmap axi_data_fifo_v2_1_28 modelsim_lib/msim/axi_data_fifo_v2_1_28
vmap axi_crossbar_v2_1_30 modelsim_lib/msim/axi_crossbar_v2_1_30
vmap axi_protocol_converter_v2_1_29 modelsim_lib/msim/axi_protocol_converter_v2_1_29
vmap axi_clock_converter_v2_1_28 modelsim_lib/msim/axi_clock_converter_v2_1_28
vmap blk_mem_gen_v8_4_7 modelsim_lib/msim/blk_mem_gen_v8_4_7
vmap axi_dwidth_converter_v2_1_29 modelsim_lib/msim/axi_dwidth_converter_v2_1_29
vmap lib_cdc_v1_0_2 modelsim_lib/msim/lib_cdc_v1_0_2
vmap proc_sys_reset_v5_0_14 modelsim_lib/msim/proc_sys_reset_v5_0_14

vlog -work xilinx_vip -64 -incr -mfcu  -sv -L axi_vip_v1_1_15 -L zynq_ultra_ps_e_vip_v1_0_15 -L xilinx_vip "+incdir+/home/prasanna/Xilinx_Vivado/Vivado/2023.2/data/xilinx_vip/include" \
"/home/prasanna/Xilinx_Vivado/Vivado/2023.2/data/xilinx_vip/hdl/axi4stream_vip_axi4streampc.sv" \
"/home/prasanna/Xilinx_Vivado/Vivado/2023.2/data/xilinx_vip/hdl/axi_vip_axi4pc.sv" \
"/home/prasanna/Xilinx_Vivado/Vivado/2023.2/data/xilinx_vip/hdl/xil_common_vip_pkg.sv" \
"/home/prasanna/Xilinx_Vivado/Vivado/2023.2/data/xilinx_vip/hdl/axi4stream_vip_pkg.sv" \
"/home/prasanna/Xilinx_Vivado/Vivado/2023.2/data/xilinx_vip/hdl/axi_vip_pkg.sv" \
"/home/prasanna/Xilinx_Vivado/Vivado/2023.2/data/xilinx_vip/hdl/axi4stream_vip_if.sv" \
"/home/prasanna/Xilinx_Vivado/Vivado/2023.2/data/xilinx_vip/hdl/axi_vip_if.sv" \
"/home/prasanna/Xilinx_Vivado/Vivado/2023.2/data/xilinx_vip/hdl/clk_vip_if.sv" \
"/home/prasanna/Xilinx_Vivado/Vivado/2023.2/data/xilinx_vip/hdl/rst_vip_if.sv" \

vlog -work xpm -64 -incr -mfcu  -sv -L axi_vip_v1_1_15 -L zynq_ultra_ps_e_vip_v1_0_15 -L xilinx_vip "+incdir+../../../../Zync_board.gen/sources_1/bd/zcu104_aes_hw/ipshared/ec67/hdl" "+incdir+../../../../Zync_board.gen/sources_1/bd/zcu104_aes_hw/ipshared/2fcd/hdl" "+incdir+/home/prasanna/Xilinx_Vivado/Vivado/2023.2/data/xilinx_vip/include" \
"/home/prasanna/Xilinx_Vivado/Vivado/2023.2/data/ip/xpm/xpm_cdc/hdl/xpm_cdc.sv" \
"/home/prasanna/Xilinx_Vivado/Vivado/2023.2/data/ip/xpm/xpm_memory/hdl/xpm_memory.sv" \

vcom -work xpm -64 -93  \
"/home/prasanna/Xilinx_Vivado/Vivado/2023.2/data/ip/xpm/xpm_VCOMP.vhd" \

vlog -work axi_infrastructure_v1_1_0 -64 -incr -mfcu  "+incdir+../../../../Zync_board.gen/sources_1/bd/zcu104_aes_hw/ipshared/ec67/hdl" "+incdir+../../../../Zync_board.gen/sources_1/bd/zcu104_aes_hw/ipshared/2fcd/hdl" "+incdir+/home/prasanna/Xilinx_Vivado/Vivado/2023.2/data/xilinx_vip/include" \
"../../../../Zync_board.gen/sources_1/bd/zcu104_aes_hw/ipshared/ec67/hdl/axi_infrastructure_v1_1_vl_rfs.v" \

vlog -work axi_vip_v1_1_15 -64 -incr -mfcu  -sv -L axi_vip_v1_1_15 -L zynq_ultra_ps_e_vip_v1_0_15 -L xilinx_vip "+incdir+../../../../Zync_board.gen/sources_1/bd/zcu104_aes_hw/ipshared/ec67/hdl" "+incdir+../../../../Zync_board.gen/sources_1/bd/zcu104_aes_hw/ipshared/2fcd/hdl" "+incdir+/home/prasanna/Xilinx_Vivado/Vivado/2023.2/data/xilinx_vip/include" \
"../../../../Zync_board.gen/sources_1/bd/zcu104_aes_hw/ipshared/5753/hdl/axi_vip_v1_1_vl_rfs.sv" \

vlog -work zynq_ultra_ps_e_vip_v1_0_15 -64 -incr -mfcu  -sv -L axi_vip_v1_1_15 -L zynq_ultra_ps_e_vip_v1_0_15 -L xilinx_vip "+incdir+../../../../Zync_board.gen/sources_1/bd/zcu104_aes_hw/ipshared/ec67/hdl" "+incdir+../../../../Zync_board.gen/sources_1/bd/zcu104_aes_hw/ipshared/2fcd/hdl" "+incdir+/home/prasanna/Xilinx_Vivado/Vivado/2023.2/data/xilinx_vip/include" \
"../../../../Zync_board.gen/sources_1/bd/zcu104_aes_hw/ipshared/2fcd/hdl/zynq_ultra_ps_e_vip_v1_0_vl_rfs.sv" \

vlog -work xil_defaultlib -64 -incr -mfcu  "+incdir+../../../../Zync_board.gen/sources_1/bd/zcu104_aes_hw/ipshared/ec67/hdl" "+incdir+../../../../Zync_board.gen/sources_1/bd/zcu104_aes_hw/ipshared/2fcd/hdl" "+incdir+/home/prasanna/Xilinx_Vivado/Vivado/2023.2/data/xilinx_vip/include" \
"../../../bd/zcu104_aes_hw/ip/zcu104_aes_hw_zynq_ultra_ps_e_0_0/sim/zcu104_aes_hw_zynq_ultra_ps_e_0_0_vip_wrapper.v" \
"../../../bd/zcu104_aes_hw/ipshared/84c6/src/aes_decrypt_axi_S00_AXI.v" \
"../../../bd/zcu104_aes_hw/ipshared/84c6/src/aes_inv_cipher.v" \
"../../../bd/zcu104_aes_hw/ipshared/84c6/src/inv_mix_columns.v" \
"../../../bd/zcu104_aes_hw/ipshared/84c6/src/inv_shift_rows.v" \
"../../../bd/zcu104_aes_hw/ipshared/84c6/src/inv_sub_bytes.v" \
"../../../bd/zcu104_aes_hw/ipshared/84c6/src/key_expansion.v" \
"../../../bd/zcu104_aes_hw/ipshared/84c6/src/aes_decrypt_axi.v" \
"../../../bd/zcu104_aes_hw/ip/zcu104_aes_hw_aes_decrypt_axi_0_0/sim/zcu104_aes_hw_aes_decrypt_axi_0_0.v" \

vlog -work generic_baseblocks_v2_1_1 -64 -incr -mfcu  "+incdir+../../../../Zync_board.gen/sources_1/bd/zcu104_aes_hw/ipshared/ec67/hdl" "+incdir+../../../../Zync_board.gen/sources_1/bd/zcu104_aes_hw/ipshared/2fcd/hdl" "+incdir+/home/prasanna/Xilinx_Vivado/Vivado/2023.2/data/xilinx_vip/include" \
"../../../../Zync_board.gen/sources_1/bd/zcu104_aes_hw/ipshared/10ab/hdl/generic_baseblocks_v2_1_vl_rfs.v" \

vlog -work axi_register_slice_v2_1_29 -64 -incr -mfcu  "+incdir+../../../../Zync_board.gen/sources_1/bd/zcu104_aes_hw/ipshared/ec67/hdl" "+incdir+../../../../Zync_board.gen/sources_1/bd/zcu104_aes_hw/ipshared/2fcd/hdl" "+incdir+/home/prasanna/Xilinx_Vivado/Vivado/2023.2/data/xilinx_vip/include" \
"../../../../Zync_board.gen/sources_1/bd/zcu104_aes_hw/ipshared/ff9f/hdl/axi_register_slice_v2_1_vl_rfs.v" \

vlog -work fifo_generator_v13_2_9 -64 -incr -mfcu  "+incdir+../../../../Zync_board.gen/sources_1/bd/zcu104_aes_hw/ipshared/ec67/hdl" "+incdir+../../../../Zync_board.gen/sources_1/bd/zcu104_aes_hw/ipshared/2fcd/hdl" "+incdir+/home/prasanna/Xilinx_Vivado/Vivado/2023.2/data/xilinx_vip/include" \
"../../../../Zync_board.gen/sources_1/bd/zcu104_aes_hw/ipshared/ac72/simulation/fifo_generator_vlog_beh.v" \

vcom -work fifo_generator_v13_2_9 -64 -93  \
"../../../../Zync_board.gen/sources_1/bd/zcu104_aes_hw/ipshared/ac72/hdl/fifo_generator_v13_2_rfs.vhd" \

vlog -work fifo_generator_v13_2_9 -64 -incr -mfcu  "+incdir+../../../../Zync_board.gen/sources_1/bd/zcu104_aes_hw/ipshared/ec67/hdl" "+incdir+../../../../Zync_board.gen/sources_1/bd/zcu104_aes_hw/ipshared/2fcd/hdl" "+incdir+/home/prasanna/Xilinx_Vivado/Vivado/2023.2/data/xilinx_vip/include" \
"../../../../Zync_board.gen/sources_1/bd/zcu104_aes_hw/ipshared/ac72/hdl/fifo_generator_v13_2_rfs.v" \

vlog -work axi_data_fifo_v2_1_28 -64 -incr -mfcu  "+incdir+../../../../Zync_board.gen/sources_1/bd/zcu104_aes_hw/ipshared/ec67/hdl" "+incdir+../../../../Zync_board.gen/sources_1/bd/zcu104_aes_hw/ipshared/2fcd/hdl" "+incdir+/home/prasanna/Xilinx_Vivado/Vivado/2023.2/data/xilinx_vip/include" \
"../../../../Zync_board.gen/sources_1/bd/zcu104_aes_hw/ipshared/279e/hdl/axi_data_fifo_v2_1_vl_rfs.v" \

vlog -work axi_crossbar_v2_1_30 -64 -incr -mfcu  "+incdir+../../../../Zync_board.gen/sources_1/bd/zcu104_aes_hw/ipshared/ec67/hdl" "+incdir+../../../../Zync_board.gen/sources_1/bd/zcu104_aes_hw/ipshared/2fcd/hdl" "+incdir+/home/prasanna/Xilinx_Vivado/Vivado/2023.2/data/xilinx_vip/include" \
"../../../../Zync_board.gen/sources_1/bd/zcu104_aes_hw/ipshared/fb47/hdl/axi_crossbar_v2_1_vl_rfs.v" \

vlog -work xil_defaultlib -64 -incr -mfcu  "+incdir+../../../../Zync_board.gen/sources_1/bd/zcu104_aes_hw/ipshared/ec67/hdl" "+incdir+../../../../Zync_board.gen/sources_1/bd/zcu104_aes_hw/ipshared/2fcd/hdl" "+incdir+/home/prasanna/Xilinx_Vivado/Vivado/2023.2/data/xilinx_vip/include" \
"../../../bd/zcu104_aes_hw/ip/zcu104_aes_hw_xbar_0/sim/zcu104_aes_hw_xbar_0.v" \

vlog -work axi_protocol_converter_v2_1_29 -64 -incr -mfcu  "+incdir+../../../../Zync_board.gen/sources_1/bd/zcu104_aes_hw/ipshared/ec67/hdl" "+incdir+../../../../Zync_board.gen/sources_1/bd/zcu104_aes_hw/ipshared/2fcd/hdl" "+incdir+/home/prasanna/Xilinx_Vivado/Vivado/2023.2/data/xilinx_vip/include" \
"../../../../Zync_board.gen/sources_1/bd/zcu104_aes_hw/ipshared/a63f/hdl/axi_protocol_converter_v2_1_vl_rfs.v" \

vlog -work axi_clock_converter_v2_1_28 -64 -incr -mfcu  "+incdir+../../../../Zync_board.gen/sources_1/bd/zcu104_aes_hw/ipshared/ec67/hdl" "+incdir+../../../../Zync_board.gen/sources_1/bd/zcu104_aes_hw/ipshared/2fcd/hdl" "+incdir+/home/prasanna/Xilinx_Vivado/Vivado/2023.2/data/xilinx_vip/include" \
"../../../../Zync_board.gen/sources_1/bd/zcu104_aes_hw/ipshared/769c/hdl/axi_clock_converter_v2_1_vl_rfs.v" \

vlog -work blk_mem_gen_v8_4_7 -64 -incr -mfcu  "+incdir+../../../../Zync_board.gen/sources_1/bd/zcu104_aes_hw/ipshared/ec67/hdl" "+incdir+../../../../Zync_board.gen/sources_1/bd/zcu104_aes_hw/ipshared/2fcd/hdl" "+incdir+/home/prasanna/Xilinx_Vivado/Vivado/2023.2/data/xilinx_vip/include" \
"../../../../Zync_board.gen/sources_1/bd/zcu104_aes_hw/ipshared/3c0c/simulation/blk_mem_gen_v8_4.v" \

vlog -work axi_dwidth_converter_v2_1_29 -64 -incr -mfcu  "+incdir+../../../../Zync_board.gen/sources_1/bd/zcu104_aes_hw/ipshared/ec67/hdl" "+incdir+../../../../Zync_board.gen/sources_1/bd/zcu104_aes_hw/ipshared/2fcd/hdl" "+incdir+/home/prasanna/Xilinx_Vivado/Vivado/2023.2/data/xilinx_vip/include" \
"../../../../Zync_board.gen/sources_1/bd/zcu104_aes_hw/ipshared/670d/hdl/axi_dwidth_converter_v2_1_vl_rfs.v" \

vlog -work xil_defaultlib -64 -incr -mfcu  "+incdir+../../../../Zync_board.gen/sources_1/bd/zcu104_aes_hw/ipshared/ec67/hdl" "+incdir+../../../../Zync_board.gen/sources_1/bd/zcu104_aes_hw/ipshared/2fcd/hdl" "+incdir+/home/prasanna/Xilinx_Vivado/Vivado/2023.2/data/xilinx_vip/include" \
"../../../bd/zcu104_aes_hw/ip/zcu104_aes_hw_auto_ds_0/sim/zcu104_aes_hw_auto_ds_0.v" \
"../../../bd/zcu104_aes_hw/ip/zcu104_aes_hw_auto_pc_0/sim/zcu104_aes_hw_auto_pc_0.v" \
"../../../bd/zcu104_aes_hw/ip/zcu104_aes_hw_auto_ds_1/sim/zcu104_aes_hw_auto_ds_1.v" \
"../../../bd/zcu104_aes_hw/ip/zcu104_aes_hw_auto_pc_1/sim/zcu104_aes_hw_auto_pc_1.v" \

vcom -work lib_cdc_v1_0_2 -64 -93  \
"../../../../Zync_board.gen/sources_1/bd/zcu104_aes_hw/ipshared/ef1e/hdl/lib_cdc_v1_0_rfs.vhd" \

vcom -work proc_sys_reset_v5_0_14 -64 -93  \
"../../../../Zync_board.gen/sources_1/bd/zcu104_aes_hw/ipshared/408c/hdl/proc_sys_reset_v5_0_vh_rfs.vhd" \

vcom -work xil_defaultlib -64 -93  \
"../../../bd/zcu104_aes_hw/ip/zcu104_aes_hw_rst_ps8_0_100M_0/sim/zcu104_aes_hw_rst_ps8_0_100M_0.vhd" \

vlog -work xil_defaultlib -64 -incr -mfcu  "+incdir+../../../../Zync_board.gen/sources_1/bd/zcu104_aes_hw/ipshared/ec67/hdl" "+incdir+../../../../Zync_board.gen/sources_1/bd/zcu104_aes_hw/ipshared/2fcd/hdl" "+incdir+/home/prasanna/Xilinx_Vivado/Vivado/2023.2/data/xilinx_vip/include" \
"../../../bd/zcu104_aes_hw/sim/zcu104_aes_hw.v" \

vlog -work xil_defaultlib \
"glbl.v"

