@echo off
setlocal

echo.
echo ==========================================
echo  Parameterized APB3 Slave Peripheral
echo ==========================================
echo.

echo [1/3] Compiling...

iverilog -g2012 ^
-I../rtl ^
-o apb3_slave.out ^
../rtl/apb3_slave.v ^
../tb/apb_master_model.v ^
../tb/tb_apb3_slave.v

if errorlevel 1 (
    echo.
    echo Compile Failed.
    pause
    exit /b
)

echo Compile Successful.

echo.
echo [2/3] Running Simulation...

vvp apb3_slave.out

if errorlevel 1 (
    echo.
    echo Simulation Failed.
    pause
    exit /b
)

echo.
echo [3/3] Opening GTKWave...

if exist default.gtkw (
    gtkwave -a default.gtkw apb3_slave.vcd
) else (
    gtkwave apb3_slave.vcd
)

endlocal