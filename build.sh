#!/bin/bash
set -e

rm -rf QuickCalc.app
osacompile -s -o QuickCalc.app QuickCalc.applescript
cp -f index.html QuickCalc.app/Contents/Resources/index.html

CALC_ICNS=$(find /System/Applications/Calculator.app -name "*.icns" 2>/dev/null | head -n 1)
osascript -e "use framework \"AppKit\"" -e "if \"$CALC_ICNS\" is not \"\" then" -e "set calcImg to current application's NSImage's alloc()'s initWithContentsOfFile:\"$CALC_ICNS\"" -e "current application's NSWorkspace's sharedWorkspace()'s setIcon:calcImg forFile:\"$(pwd)/QuickCalc.app\" options:0" -e "end if"

touch QuickCalc.app
echo "Built QuickCalc.app successfully."
