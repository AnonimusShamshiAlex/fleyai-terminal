@echo off
g++ -std=c++17 -O2 -static -s src\fleyai.cpp -o fleyai.exe -lshell32 && echo built fleyai.exe
