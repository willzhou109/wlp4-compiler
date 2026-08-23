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
// end prologue
ldur x0, [x29, 16]
// push to stack
stur x0, [sp, -8]
sub sp, sp, x8
ldr x0, 8
b 12
.8byte 20
// pop from stack
add sp, sp, x8
ldur x1, [sp, -8]
stur x0, [x1, 0]
// push to stack
stur x29, [sp, -8]
sub sp, sp, x8
// push to stack
stur x30, [sp, -8]
sub sp, sp, x8
ldur x0, [x29, 16]
ldur x0, [x0, 0] // x0 now contains the value at the address
// push to stack
stur x0, [sp, -8]
sub sp, sp, x8
ldur x0, [x29, 16]
ldur x0, [x0, 0] // x0 now contains the value at the address
// push to stack
stur x0, [sp, -8]
sub sp, sp, x8
ldr x0, 8
b 12
.8byte 2
// pop from stack
add sp, sp, x8
ldur x1, [sp, -8]
mul x0, x1, x0
// push to stack
stur x0, [sp, -8]
sub sp, sp, x8
// 2 args for add
ldr x5, 8
b 12
.8byte Padd
blr x5
add sp, sp, x8
add sp, sp, x8
// pop from stack
add sp, sp, x8
ldur x30, [sp, -8]
// pop from stack
add sp, sp, x8
ldur x29, [sp, -8]
// begin wain epilogue
add sp, sp, x8
add sp, sp, x8
br x30
Padd:
// begin procedure prologue
sub x29, sp, x8
// end prologue
ldur x0, [x29, 16]
// push to stack
stur x0, [sp, -8]
sub sp, sp, x8
ldur x0, [x29, 8]
// pop from stack
add sp, sp, x8
ldur x1, [sp, -8]
add x0, x1, x0
// begin procedure epilogue
br x30
