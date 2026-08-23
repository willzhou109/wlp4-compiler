// begin wain prologue
.import print
ldr x8, 8 // convention: x8 always contains 8
b 12
.8byte 8
sub x20, x20, x20 // convention: x20=0
// push to stack
stur x0, [sp, -8]
sub sp, sp, x8
// push to stack
stur x1, [sp, -8]
sub sp, sp, x8
sub x29, sp, x8 // set frame pointer (after pushing parameters, before pushing non-parameters)
ldr x0, 8 // load initial value for c
b 12
.8byte 0
stur x0, [sp, -8] // push non-parameter variable c = 0
sub sp, sp, x8 // update stack pointer
// end prologue
startWhile1:
ldur x0, [x29, 0]
// push to stack
stur x0, [sp, -8]
sub sp, sp, x8
// push to stack
stur x29, [sp, -8]
sub sp, sp, x8
// push to stack
stur x30, [sp, -8]
sub sp, sp, x8
ldur x0, [x29, 16]
// push to stack
stur x0, [sp, -8]
sub sp, sp, x8
// 1 args for dec
ldr x5, 8
b 12
.8byte Pdec
blr x5
add sp, sp, x8
// pop from stack
add sp, sp, x8
ldur x30, [sp, -8]
// pop from stack
add sp, sp, x8
ldur x29, [sp, -8]
// pop from stack
add sp, sp, x8
ldur x1, [sp, -8]
cmp x1, x0
b.ge endWhile1
// push to stack
stur x29, [sp, -8]
sub sp, sp, x8
// push to stack
stur x30, [sp, -8]
sub sp, sp, x8
ldur x0, [x29, 0]
// push to stack
stur x0, [sp, -8]
sub sp, sp, x8
// 1 args for dec
ldr x5, 8
b 12
.8byte Pdec
blr x5
add sp, sp, x8
// pop from stack
add sp, sp, x8
ldur x30, [sp, -8]
// pop from stack
add sp, sp, x8
ldur x29, [sp, -8]
// push to stack
stur x0, [sp, -8]
sub sp, sp, x8
ldr x0, 8
b 12
.8byte 2
// pop from stack
add sp, sp, x8
ldur x1, [sp, -8]
add x0, x1, x0
stur x0, [x29, 0] // store val in x0 into c's address
b startWhile1
endWhile1:
ldur x0, [x29, 0]
// begin wain epilogue
add sp, sp, x8
add sp, sp, x8
add sp, sp, x8
br x30
Pdec:
// begin procedure prologue
sub x29, sp, x8
// end prologue
ldur x0, [x29, 8]
// push to stack
stur x0, [sp, -8]
sub sp, sp, x8
ldr x0, 8
b 12
.8byte 1
// pop from stack
add sp, sp, x8
ldur x1, [sp, -8]
sub x0, x1, x0
// begin procedure epilogue
br x30
