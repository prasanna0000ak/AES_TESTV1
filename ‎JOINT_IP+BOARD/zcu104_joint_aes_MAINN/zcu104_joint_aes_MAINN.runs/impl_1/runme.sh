#!/bin/sh

# 
# Vivado(TM)
# runme.sh: a Vivado-generated Runs Script for UNIX
# Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
# Copyright 2022-2023 Advanced Micro Devices, Inc. All Rights Reserved.
# 

if [ -z "$PATH" ]; then
  PATH=/home/prasanna/Xilinx_Vivado/Vitis/2023.2/bin:/home/prasanna/Xilinx_Vivado/Vivado/2023.2/ids_lite/ISE/bin/lin64:/home/prasanna/Xilinx_Vivado/Vivado/2023.2/bin
else
  PATH=/home/prasanna/Xilinx_Vivado/Vitis/2023.2/bin:/home/prasanna/Xilinx_Vivado/Vivado/2023.2/ids_lite/ISE/bin/lin64:/home/prasanna/Xilinx_Vivado/Vivado/2023.2/bin:$PATH
fi
export PATH

if [ -z "$LD_LIBRARY_PATH" ]; then
  LD_LIBRARY_PATH=
else
  LD_LIBRARY_PATH=:$LD_LIBRARY_PATH
fi
export LD_LIBRARY_PATH

HD_PWD='/home/prasanna/Xilinx_workspa/ENCYR_DECRYP_AES/zcu104_joint_aes_MAINN/zcu104_joint_aes_MAINN.runs/impl_1'
cd "$HD_PWD"

HD_LOG=runme.log
/bin/touch $HD_LOG

ISEStep="./ISEWrap.sh"
EAStep()
{
     $ISEStep $HD_LOG "$@" >> $HD_LOG 2>&1
     if [ $? -ne 0 ]
     then
         exit
     fi
}

# pre-commands:
/bin/touch .write_bitstream.begin.rst
EAStep vivado -log joint_aes_bd_wrapper.vdi -applog -m64 -product Vivado -messageDb vivado.pb -mode batch -source joint_aes_bd_wrapper.tcl -notrace


