# WLP4 Compiler — ARM64 Toolchain

A complete compiler for **WLP4** (a statically-typed subset of C), targeting ARM64 assembly, written from scratch in C++. 

It converts the file input.wlp4 to the ARM64 Assembly in input.asm.

WLP4 is a language developed by the CS241 staff at UW, standing for "Waterloo Language Plus Pointers Plus Procedures". [A tutorial](https://student.cs.uwaterloo.ca/~cs241/wlp4/WLP4tutorial.html) is available as well as the [formal language specification](https://student.cs.uwaterloo.ca/~cs241/wlp4/). This compiler implements a scanner (simplified maximal munch scanning algorithm), parser (SLR(1) algorithm), type checker and code generator.

Please contact me for the source code at w55zhou@uwaterloo.ca
