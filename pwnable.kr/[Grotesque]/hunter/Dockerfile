FROM ubuntu:16.04

RUN dpkg --add-architecture i386 && \
    apt update && \
    apt install -y gcc-multilib libc6:i386 lib32stdc++6 lib32z1 file net-tools

RUN apt-get install -y perl

RUN useradd -u 1046 -m hunter_pwn

COPY hunter /home/hunter_pwn/hunter
COPY super.pl /super.pl
COPY flag /home/hunter_pwn/flag

RUN chown -R root:hunter_pwn /home/hunter_pwn
RUN chown root:hunter_pwn /super.pl
RUN chmod 550 /home/hunter_pwn/hunter
RUN chmod 440 /home/hunter_pwn/flag
RUN chmod 550 /super.pl

USER hunter_pwn
WORKDIR /home/hunter_pwn
CMD ["perl", "/super.pl"]
EXPOSE 10046
