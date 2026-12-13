onbreak {quit -f}
onerror {quit -f}

vsim  -lib xil_defaultlib zcu104_aes_hw_opt

set NumericStdNoWarnings 1
set StdArithNoWarnings 1

do {wave.do}

view wave
view structure
view signals

do {zcu104_aes_hw.udo}

run 1000ns

quit -force
