@echo off
cd /d "D:\music player\project 1\_work"
"C:\Program Files\Eclipse Adoptium\jdk-17.0.20.8-hotspot\bin\java.exe" -Xmx4g -jar tools\smali-fat.jar assemble --api 24 -j 4 -o classes3_test2.dex "D:\music player\project 1\smali_classes3" > asm_out2.txt 2> asm_err2.txt
echo done > asm_done2.txt

