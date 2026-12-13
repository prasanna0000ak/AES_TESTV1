// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2023 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2023.2 (lin64) Build 4029153 Fri Oct 13 20:13:54 MDT 2023
// Date        : Tue Dec  1 23:50:08 2026
// Host        : prasanna-Aspire-A715-42G running 64-bit Ubuntu 26.04.1 LTS
// Command     : write_verilog -force -mode funcsim
//               /home/prasanna/Xilinx_workspa/zcu104_joint_aes_MAINN/zcu104_joint_aes_MAINN.gen/sources_1/bd/joint_aes_bd/ip/joint_aes_bd_axi_bram_ctrl_0_bram_0/joint_aes_bd_axi_bram_ctrl_0_bram_0_sim_netlist.v
// Design      : joint_aes_bd_axi_bram_ctrl_0_bram_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xczu7ev-ffvc1156-2-e
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "joint_aes_bd_axi_bram_ctrl_0_bram_0,blk_mem_gen_v8_4_7,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* x_core_info = "blk_mem_gen_v8_4_7,Vivado 2023.2" *) 
(* NotValidForBitStream *)
module joint_aes_bd_axi_bram_ctrl_0_bram_0
   (clka,
    rsta,
    ena,
    wea,
    addra,
    dina,
    douta,
    clkb,
    rstb,
    enb,
    web,
    addrb,
    dinb,
    doutb,
    rsta_busy,
    rstb_busy);
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA CLK" *) (* x_interface_parameter = "XIL_INTERFACENAME BRAM_PORTA, MEM_SIZE 8192, MEM_WIDTH 32, MEM_ECC NONE, MASTER_TYPE BRAM_CTRL, READ_WRITE_MODE READ_WRITE, READ_LATENCY 1" *) input clka;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA RST" *) input rsta;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA EN" *) input ena;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA WE" *) input [3:0]wea;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA ADDR" *) input [31:0]addra;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA DIN" *) input [31:0]dina;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA DOUT" *) output [31:0]douta;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTB CLK" *) (* x_interface_parameter = "XIL_INTERFACENAME BRAM_PORTB, MEM_SIZE 8192, MEM_WIDTH 32, MEM_ECC NONE, MASTER_TYPE BRAM_CTRL, READ_WRITE_MODE READ_WRITE, READ_LATENCY 1" *) input clkb;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTB RST" *) input rstb;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTB EN" *) input enb;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTB WE" *) input [3:0]web;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTB ADDR" *) input [31:0]addrb;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTB DIN" *) input [31:0]dinb;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTB DOUT" *) output [31:0]doutb;
  output rsta_busy;
  output rstb_busy;

  wire [31:0]addra;
  wire [31:0]addrb;
  wire clka;
  wire clkb;
  wire [31:0]dina;
  wire [31:0]dinb;
  wire [31:0]douta;
  wire [31:0]doutb;
  wire ena;
  wire enb;
  wire rsta;
  wire rsta_busy;
  wire rstb;
  wire rstb_busy;
  wire [3:0]wea;
  wire [3:0]web;
  wire NLW_U0_dbiterr_UNCONNECTED;
  wire NLW_U0_s_axi_arready_UNCONNECTED;
  wire NLW_U0_s_axi_awready_UNCONNECTED;
  wire NLW_U0_s_axi_bvalid_UNCONNECTED;
  wire NLW_U0_s_axi_dbiterr_UNCONNECTED;
  wire NLW_U0_s_axi_rlast_UNCONNECTED;
  wire NLW_U0_s_axi_rvalid_UNCONNECTED;
  wire NLW_U0_s_axi_sbiterr_UNCONNECTED;
  wire NLW_U0_s_axi_wready_UNCONNECTED;
  wire NLW_U0_sbiterr_UNCONNECTED;
  wire [31:0]NLW_U0_rdaddrecc_UNCONNECTED;
  wire [3:0]NLW_U0_s_axi_bid_UNCONNECTED;
  wire [1:0]NLW_U0_s_axi_bresp_UNCONNECTED;
  wire [31:0]NLW_U0_s_axi_rdaddrecc_UNCONNECTED;
  wire [31:0]NLW_U0_s_axi_rdata_UNCONNECTED;
  wire [3:0]NLW_U0_s_axi_rid_UNCONNECTED;
  wire [1:0]NLW_U0_s_axi_rresp_UNCONNECTED;

  (* C_ADDRA_WIDTH = "32" *) 
  (* C_ADDRB_WIDTH = "32" *) 
  (* C_ALGORITHM = "1" *) 
  (* C_AXI_ID_WIDTH = "4" *) 
  (* C_AXI_SLAVE_TYPE = "0" *) 
  (* C_AXI_TYPE = "1" *) 
  (* C_BYTE_SIZE = "8" *) 
  (* C_COMMON_CLK = "0" *) 
  (* C_COUNT_18K_BRAM = "0" *) 
  (* C_COUNT_36K_BRAM = "2" *) 
  (* C_CTRL_ECC_ALGO = "NONE" *) 
  (* C_DEFAULT_DATA = "0" *) 
  (* C_DISABLE_WARN_BHV_COLL = "0" *) 
  (* C_DISABLE_WARN_BHV_RANGE = "0" *) 
  (* C_ELABORATION_DIR = "./" *) 
  (* C_ENABLE_32BIT_ADDRESS = "1" *) 
  (* C_EN_DEEPSLEEP_PIN = "0" *) 
  (* C_EN_ECC_PIPE = "0" *) 
  (* C_EN_RDADDRA_CHG = "0" *) 
  (* C_EN_RDADDRB_CHG = "0" *) 
  (* C_EN_SAFETY_CKT = "1" *) 
  (* C_EN_SHUTDOWN_PIN = "0" *) 
  (* C_EN_SLEEP_PIN = "0" *) 
  (* C_EST_POWER_SUMMARY = "Estimated Power for IP     :     7.734465 mW" *) 
  (* C_FAMILY = "zynquplus" *) 
  (* C_HAS_AXI_ID = "0" *) 
  (* C_HAS_ENA = "1" *) 
  (* C_HAS_ENB = "1" *) 
  (* C_HAS_INJECTERR = "0" *) 
  (* C_HAS_MEM_OUTPUT_REGS_A = "0" *) 
  (* C_HAS_MEM_OUTPUT_REGS_B = "0" *) 
  (* C_HAS_MUX_OUTPUT_REGS_A = "0" *) 
  (* C_HAS_MUX_OUTPUT_REGS_B = "0" *) 
  (* C_HAS_REGCEA = "0" *) 
  (* C_HAS_REGCEB = "0" *) 
  (* C_HAS_RSTA = "1" *) 
  (* C_HAS_RSTB = "1" *) 
  (* C_HAS_SOFTECC_INPUT_REGS_A = "0" *) 
  (* C_HAS_SOFTECC_OUTPUT_REGS_B = "0" *) 
  (* C_INITA_VAL = "0" *) 
  (* C_INITB_VAL = "0" *) 
  (* C_INIT_FILE = "NONE" *) 
  (* C_INIT_FILE_NAME = "no_coe_file_loaded" *) 
  (* C_INTERFACE_TYPE = "0" *) 
  (* C_LOAD_INIT_FILE = "0" *) 
  (* C_MEM_TYPE = "2" *) 
  (* C_MUX_PIPELINE_STAGES = "0" *) 
  (* C_PRIM_TYPE = "1" *) 
  (* C_READ_DEPTH_A = "2048" *) 
  (* C_READ_DEPTH_B = "2048" *) 
  (* C_READ_LATENCY_A = "1" *) 
  (* C_READ_LATENCY_B = "1" *) 
  (* C_READ_WIDTH_A = "32" *) 
  (* C_READ_WIDTH_B = "32" *) 
  (* C_RSTRAM_A = "0" *) 
  (* C_RSTRAM_B = "0" *) 
  (* C_RST_PRIORITY_A = "CE" *) 
  (* C_RST_PRIORITY_B = "CE" *) 
  (* C_SIM_COLLISION_CHECK = "ALL" *) 
  (* C_USE_BRAM_BLOCK = "1" *) 
  (* C_USE_BYTE_WEA = "1" *) 
  (* C_USE_BYTE_WEB = "1" *) 
  (* C_USE_DEFAULT_DATA = "0" *) 
  (* C_USE_ECC = "0" *) 
  (* C_USE_SOFTECC = "0" *) 
  (* C_USE_URAM = "0" *) 
  (* C_WEA_WIDTH = "4" *) 
  (* C_WEB_WIDTH = "4" *) 
  (* C_WRITE_DEPTH_A = "2048" *) 
  (* C_WRITE_DEPTH_B = "2048" *) 
  (* C_WRITE_MODE_A = "WRITE_FIRST" *) 
  (* C_WRITE_MODE_B = "WRITE_FIRST" *) 
  (* C_WRITE_WIDTH_A = "32" *) 
  (* C_WRITE_WIDTH_B = "32" *) 
  (* C_XDEVICEFAMILY = "zynquplus" *) 
  (* downgradeipidentifiedwarnings = "yes" *) 
  (* is_du_within_envelope = "true" *) 
  joint_aes_bd_axi_bram_ctrl_0_bram_0_blk_mem_gen_v8_4_7 U0
       (.addra({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,addra[12:2],1'b0,1'b0}),
        .addrb({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,addrb[12:2],1'b0,1'b0}),
        .clka(clka),
        .clkb(clkb),
        .dbiterr(NLW_U0_dbiterr_UNCONNECTED),
        .deepsleep(1'b0),
        .dina(dina),
        .dinb(dinb),
        .douta(douta),
        .doutb(doutb),
        .eccpipece(1'b0),
        .ena(ena),
        .enb(enb),
        .injectdbiterr(1'b0),
        .injectsbiterr(1'b0),
        .rdaddrecc(NLW_U0_rdaddrecc_UNCONNECTED[31:0]),
        .regcea(1'b0),
        .regceb(1'b0),
        .rsta(rsta),
        .rsta_busy(rsta_busy),
        .rstb(rstb),
        .rstb_busy(rstb_busy),
        .s_aclk(1'b0),
        .s_aresetn(1'b0),
        .s_axi_araddr({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_arburst({1'b0,1'b0}),
        .s_axi_arid({1'b0,1'b0,1'b0,1'b0}),
        .s_axi_arlen({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_arready(NLW_U0_s_axi_arready_UNCONNECTED),
        .s_axi_arsize({1'b0,1'b0,1'b0}),
        .s_axi_arvalid(1'b0),
        .s_axi_awaddr({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_awburst({1'b0,1'b0}),
        .s_axi_awid({1'b0,1'b0,1'b0,1'b0}),
        .s_axi_awlen({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_awready(NLW_U0_s_axi_awready_UNCONNECTED),
        .s_axi_awsize({1'b0,1'b0,1'b0}),
        .s_axi_awvalid(1'b0),
        .s_axi_bid(NLW_U0_s_axi_bid_UNCONNECTED[3:0]),
        .s_axi_bready(1'b0),
        .s_axi_bresp(NLW_U0_s_axi_bresp_UNCONNECTED[1:0]),
        .s_axi_bvalid(NLW_U0_s_axi_bvalid_UNCONNECTED),
        .s_axi_dbiterr(NLW_U0_s_axi_dbiterr_UNCONNECTED),
        .s_axi_injectdbiterr(1'b0),
        .s_axi_injectsbiterr(1'b0),
        .s_axi_rdaddrecc(NLW_U0_s_axi_rdaddrecc_UNCONNECTED[31:0]),
        .s_axi_rdata(NLW_U0_s_axi_rdata_UNCONNECTED[31:0]),
        .s_axi_rid(NLW_U0_s_axi_rid_UNCONNECTED[3:0]),
        .s_axi_rlast(NLW_U0_s_axi_rlast_UNCONNECTED),
        .s_axi_rready(1'b0),
        .s_axi_rresp(NLW_U0_s_axi_rresp_UNCONNECTED[1:0]),
        .s_axi_rvalid(NLW_U0_s_axi_rvalid_UNCONNECTED),
        .s_axi_sbiterr(NLW_U0_s_axi_sbiterr_UNCONNECTED),
        .s_axi_wdata({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_wlast(1'b0),
        .s_axi_wready(NLW_U0_s_axi_wready_UNCONNECTED),
        .s_axi_wstrb({1'b0,1'b0,1'b0,1'b0}),
        .s_axi_wvalid(1'b0),
        .sbiterr(NLW_U0_sbiterr_UNCONNECTED),
        .shutdown(1'b0),
        .sleep(1'b0),
        .wea(wea),
        .web(web));
endmodule
`pragma protect begin_protected
`pragma protect version = 1
`pragma protect encrypt_agent = "XILINX"
`pragma protect encrypt_agent_info = "Xilinx Encryption Tool 2023.2"
`pragma protect key_keyowner="Synopsys", key_keyname="SNPS-VCS-RSA-2", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=128)
`pragma protect key_block
jLV29U0rrfMIZhYJzdoUrPoqB9eHQ5NXmWyCdqnN3Wgm+GU4C3zthrN1m4QGiaj0thPCIynZbX+0
7yjtkv+T5ByJ6NhiofAwWseGLvPXlYu6ERAPvi4SAYpF2VUqQHtPAbPmnPubGdDRgIEpeobF7hsz
rEcpEru1pyiScUriyuo=

`pragma protect key_keyowner="Aldec", key_keyname="ALDEC15_001", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
vsoizVrOONWw/DhjRLEYrtRmtji+Ok63CbpSg/l9VnoKAi8tAzqRbQ57atGB2N6IGGbKHkbK2Uzh
EHgWvYZeyt4hE+bpQX91vc9PNxfjQMGzPoFD3jCWk30EmEk+AND39eWx+DhJ8xhFuucoOQ2GwyAk
B+Mjs15naPE7DvlHel8hnD4dfSdYhGKp96oozu8JeBto8aHG6poOuYkxSwaut7NCI+mabCkMxtMp
RrydgmRuTvhRTbJMyx5CxFSZTRDrS5aU1vaRlnMiqKCI7g2KY9pemYaJsFeVodBuo6IyKGynyEhs
wr+VtUhQDtaVhMkwB95WwmMoDk9F2L5Au1I+TQ==

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-VELOCE-RSA", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=128)
`pragma protect key_block
W081dPMCWhKs5YlQD7n3zvf7+PTcnb8eFWxoVs8+zHLkxDMA1klITbsfztGYvJFce8Yao5XQLLqZ
oUE5Pq2arq+zwICFUcLjdMsmP1WmL82znHOPHm83zNwrxWMloHkySAqzFbgJeHa973uZqj0M8ydc
sYmzCYVlGVjt0QX0xqA=

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-VERIF-SIM-RSA-2", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
Zpc3MmdLWaVOv+S4z2POuoyslYoAbWc+Npxq2UyQRtDwf566IId3uwAetolMAgfLo/G3ezuSOXMn
8NznS37h9XvmVrxA50SAux68P87WgkLtiUYqM3CMBKkxNlZ/TR8WzTuQyFdvzkOE9lp8HC7LXnk5
RDsnOM+su46FW7ysY01COslo9Xc7rhs6WFqx29+Xcqk8+ZMLSzaJfuwZdNmJFS3Q1vhlq3ZeYqMl
wMieB731KsPxjxp7VKNHpTbgFryC2isqc4ohBDOt52M/Bz4B/rIpFeHfZ7X3jWSiKtSuBsDN2NXf
EMjfAT248dlK7NxJ+NBNPhS5sLxTiGyQhta57A==

`pragma protect key_keyowner="Real Intent", key_keyname="RI-RSA-KEY-1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
rPMYqnkKhJKV1wltOfDrKos9ZbucaoX3WGTuqsdLkGpcKObzslHBwlGrKtWV7bZYmS2SM+QuEMfa
CE+tCUdsSiprp+n5BuSQlJa6BJ8mlqccjoo/JLw2QEmUhyMXQ3TLGomGGoZdeTmMPXhUBAOyLPea
Ddc8mgtTN8Kpy117GOTXDKP+IKJqW01fLrPJpgEhFiJCbyElLgtCRWmI94gX+y4XNVS0Cd1YwNw6
4nHgnEdC7fXARDKcYO3VsWC/pdzPQgursXloNLrVYa6i2xr+8E1V0+nSWwNYQZP7XUIVqXKMU8Ea
bT4acXrRCF/5tJJ5B9JparYI0zxXSbaakn1dIw==

`pragma protect key_keyowner="Xilinx", key_keyname="xilinxt_2022_10", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
mfroTgL8g2pyIXQ/mGO9YHm19cd5mOlJ++qpusOYeVxGmkIhvF4aKx+AyIUz2yGGAeCtOzIasHty
pyqKgZhibSqxcpHgR0m6GOxXXOXJiHaK8NzxUzXeRJovcBI/WjtDhXeb1LRMI1J97jVBtJPJQH0Y
fGOD7jWvkvQwxnrZdyLp6kPWgSIcavHHDbO7iJv4gnyGp6W3/FCDo2RKWNLoW+SNjSdLZ6YRP8a+
ldaGU8TYvJ03KWlmik7repuN6AwxCjg2KeQ+x1sBAEXzROXomuSbvX3ZAo8UiIKAQY1SJumHLG3L
QI/S4Wbl1Hz6LDTsttMwP480gq6+tb6s1E4oWw==

`pragma protect key_keyowner="Metrics Technologies Inc.", key_keyname="DSim", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
QJIabgm8dx/gVHbOQFwt8maOKVHFgkpZTPR6dzD8fqoGo9M9oGPTqBqchtPZWgv2UYFF2KEUSlV4
L3SDXBKrLs+NsAVTcICaEMiEi6j82zj/C1LsPkQfS8RLrg0ab8lbDMb5YqJ7lkHs3iM65x2iN1Mf
66cTgCbkAdl3rDpab75btpTQt5ZKiq5CSY3RZfyIW0uWbTGTELm6liuRKM9+K8BQwTU7A+FFFQBA
/9eJwQYzNNA/iwoYJ2WTPd6pBlzXriNLu9M+/2bYicNBSuH1PBR9v2ESrTB6k7EiV1zvBXV9NuG/
sFt4MumWMuSNwP2W38bQATxxW/l0IrmaXGOC/w==

`pragma protect key_keyowner="Atrenta", key_keyname="ATR-SG-RSA-1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=384)
`pragma protect key_block
lhKf/Vgj6pHpme1ji4HVe36BU8pMkam/2I9lFeyOiBnIbzgdEGfLJBcEvkL33A7s0hxa6LFbHnkT
upgMpPjmIghBz3xUQ13vpiY152thFec6qvlcdg1r+GTmnBOSFl6g/OfZ3eFUhfsve6ZjQHpXnKFo
a55hN2+eP1EG9+VxGeM7XkHaeFhEIry52qtnmg072KEFIwRiGs2d/TJ4AqupuIdIiP1kTN9k+oqa
2ta1vdtqPY0dDHqrf+5YSd0CejkhQeCqg/bauLP3755SwdOPRgooG5ANT8hUpTiFMFXtU+GC9NSp
evJtMHUy1NbgMmhFHO+w3URLEdjSaBxZPD7YLdWkF65jY526tJzoek+BzEKoBaGfCaY7O1nHKXm+
89k3rPUy0Xo4/0nHpno+N/Db09heJPbnGsCwN/l+KnR6Lz8kvWziBjZe0ijOkKI+T12y3T1VeOtY
H/aqtNlQt1mhFwrbw6ezaAiDPVbCQXnly6b4tbb8+nFsxWOGIGAfLozB

`pragma protect key_keyowner="Cadence Design Systems.", key_keyname="CDS_RSA_KEY_VER_1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
PNsQ8uEcQYrl+GaDuBaq1tQ5br5aAdaqHnyrc0NVu/JnQUk53jaiLx8Oz5fNACvWelUUk2/C+P5I
b2rbU1bb/dC6TqC5J1N0yoMYRYw58u4Lrl8Kgqgt9Rlph5Qgzzfxp+oblXF/pO4mRyAXpZhpNkFT
0Ar9BUtPOTOtJ9/g53SRnZ6GjxzfeD+25J4fcXBNo2gCTgUkwiLSsJRwTB/cJmn+dZPwPdIOHEP9
TkfDK+OrbLYO3T+DFBTCMRNH2NB1J9sc5s+nPU8iYnjgPTo6HoGW+LIlCz6yNJMZzJzoeW708utc
0fJXkT7vLDVh7olvy3V9AAY8Do0YR1kiZlhVhQ==

`pragma protect key_keyowner="Synplicity", key_keyname="SYNP15_1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
zAz8RnGHFebkJFAS+gjC+mXHW7m7We+JgSmIz15mS01u/4+9Ng0sJfkeXOClmVPTQ2Mp2Yuv6/6f
ehzUTcANilWsqLM6Q1FToCPNX/NTqodlcHirGM7b5R9yevouNT/aqH12nmbunBQmBHmehNutdCjG
r6Z7kZgeZ2ZE7MMOF0rTy1XHEPkqgMNTRoS8R/pPWPTW4/j+bn3aJj0Q/fTz4Gi3mbSUKWs2fREQ
UKiuolNJkN6DiDvhlVYHUyytXNJG44ikmBXehoQQRLapkYaxnQmMRT1ok9uY6pKoy71CtvJ3Mt2x
EQv1GU2i4qQyAOwa0mkEohWXduicU6tDz3zQwQ==

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-PREC-RSA", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
TK3eE9V+v1z2P1KjG4GrjhA1n3qDOpNzLGXdtjnjhF0QBFPSuhC+nmNqTPOb3p2a9r5KD0miY3Cd
+KpjH6Ao09E2/LD2Go4aLQh6vP+9BldlSKEwCGfx2NjBQrXWVH21lQR7IRjOvyTOclpd7SgtUJLw
dvebETyLiKr9C6RfnIBeptuCA3iJlXfwkh6I0JfzD5WBizQkotioZmmrXv5105pCXQ4Ta1WThFsA
2ll9dZeSjEDHUxxhfyfjryv9m4VL89ZDU/rGITsdptwB1BC1jLqmPDymY05lyECnjA6NIR5GGfI4
K2y2f4GfikKoN5r9IOvFzw963Wm82ZZPtXOKGg==

`pragma protect data_method = "AES128-CBC"
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 64656)
`pragma protect data_block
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
6LQ+j9OufymIL4GnwKYWUlIp
`pragma protect end_protected
`ifndef GLBL
`define GLBL
`timescale  1 ps / 1 ps

module glbl ();

    parameter ROC_WIDTH = 100000;
    parameter TOC_WIDTH = 0;
    parameter GRES_WIDTH = 10000;
    parameter GRES_START = 10000;

//--------   STARTUP Globals --------------
    wire GSR;
    wire GTS;
    wire GWE;
    wire PRLD;
    wire GRESTORE;
    tri1 p_up_tmp;
    tri (weak1, strong0) PLL_LOCKG = p_up_tmp;

    wire PROGB_GLBL;
    wire CCLKO_GLBL;
    wire FCSBO_GLBL;
    wire [3:0] DO_GLBL;
    wire [3:0] DI_GLBL;
   
    reg GSR_int;
    reg GTS_int;
    reg PRLD_int;
    reg GRESTORE_int;

//--------   JTAG Globals --------------
    wire JTAG_TDO_GLBL;
    wire JTAG_TCK_GLBL;
    wire JTAG_TDI_GLBL;
    wire JTAG_TMS_GLBL;
    wire JTAG_TRST_GLBL;

    reg JTAG_CAPTURE_GLBL;
    reg JTAG_RESET_GLBL;
    reg JTAG_SHIFT_GLBL;
    reg JTAG_UPDATE_GLBL;
    reg JTAG_RUNTEST_GLBL;

    reg JTAG_SEL1_GLBL = 0;
    reg JTAG_SEL2_GLBL = 0 ;
    reg JTAG_SEL3_GLBL = 0;
    reg JTAG_SEL4_GLBL = 0;

    reg JTAG_USER_TDO1_GLBL = 1'bz;
    reg JTAG_USER_TDO2_GLBL = 1'bz;
    reg JTAG_USER_TDO3_GLBL = 1'bz;
    reg JTAG_USER_TDO4_GLBL = 1'bz;

    assign (strong1, weak0) GSR = GSR_int;
    assign (strong1, weak0) GTS = GTS_int;
    assign (weak1, weak0) PRLD = PRLD_int;
    assign (strong1, weak0) GRESTORE = GRESTORE_int;

    initial begin
	GSR_int = 1'b1;
	PRLD_int = 1'b1;
	#(ROC_WIDTH)
	GSR_int = 1'b0;
	PRLD_int = 1'b0;
    end

    initial begin
	GTS_int = 1'b1;
	#(TOC_WIDTH)
	GTS_int = 1'b0;
    end

    initial begin 
	GRESTORE_int = 1'b0;
	#(GRES_START);
	GRESTORE_int = 1'b1;
	#(GRES_WIDTH);
	GRESTORE_int = 1'b0;
    end

endmodule
`endif
