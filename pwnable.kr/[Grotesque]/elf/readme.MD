# Thought Process

Seems elf.py has a 1/10 random chance to run gen.py

![1778834994692](images/readme/1778834994692.png)

gen.py compile a binary that creates a bunch of random useless functions and void yes_ur_flag() that prints the flag? it compiles it to the libflag that is also later used by the elf.py

I see the challange now, essentially this line lets me write to stdout 32 bytes from any address. i wanna try leak the flag with this and the flag lib is loaded dynamically at runtime each run. theres a random chance the flag library will be regenerated with a new random range of not_ur_flagX before and after so i cant simply find what addr its at then print it

![1778835378137](images/readme/1778835378137.png)

i think i might need to find an indicator for when the file is recompiled to know. its important to note that c_char_p is not validated meaning i have a arbitrary read to any spot in memory.

the program is a python2 program
