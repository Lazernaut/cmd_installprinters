@echo off
setlocal enabledelayedexpansion

rem Declare a list of printers
set printers=AODE09,AODE13

rem Convert the comma-separated list into an array
set i=0
for %%p in (%printers%) do (
    set /A i+=1
    set printer[!i!]=%%p
)

rem Iterate through each printer and run a command
for /L %%i in (1,1,%i%) do (
    set currentPrinter=!printer[%%i]!
    echo Installing !currentPrinter!
    
	rem Replace the following line with your actual command.
    rundll32 printui.dll PrintUIEntry /in /n \\printerserver\!currentPrinter!
)

endlocal
pause