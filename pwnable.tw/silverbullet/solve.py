#!/usr/bin/env python3

from pwn import *

exe = ELF("silver_bullet_patched")
libc = ELF("libc_32.so.6")
ld = ELF("./ld-2.23.so")

context.binary = exe
context.terminal = ["tmux", "splitw", "-h"]

io = gdb.debug("./silver_bullet_patched", gdbscript='''
    b *0x080488FB
    b *0x0804896A
''')

io.recvuntil(b'Your choice :')
io.sendline(b'1')
io.recvuntil(b'Give me your description of bullet :')
# uncomplete