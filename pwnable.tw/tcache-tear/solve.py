from pwn import *

context.binary = ELF("tcache_tear_patched")
libc = ELF("libc-18292bd12d37bfaf58e8dded9db7f1f5da1192cb.so")
ld = ELF("./ld-2.27.so")

io = process()
