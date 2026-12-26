FROM ubuntu:22.04

ENV DEBIAN_FRONTEND=noninteractive

RUN sed -i "s|http://archive.ubuntu.com|http://kr.archive.ubuntu.com|g" /etc/apt/sources.list && \
    sed -i "s|http://security.ubuntu.com|http://kr.archive.ubuntu.com|g" /etc/apt/sources.list

RUN apt-get update && \
    apt-get install -y \
        patchelf \
        iputils-ping \
        socat \
        ca-certificates && \
    rm -rf /var/lib/apt/lists/*

RUN useradd -u 1153 -m nuclear_pwn
    
COPY nuclear /home/nuclear_pwn/nuclear
COPY flag /home/nuclear_pwn/flag
COPY ld-linux-x86-64.so.1 /home/nuclear_pwn/ld-linux-x86-64.so.1
COPY zzzz.so.5 /home/nuclear_pwn/zzzz.so.5

# nuclear가 커널에 의해 "직접" execve되도록 인터프리터/RPATH를 바이너리에 고정
RUN patchelf --set-interpreter /home/nuclear_pwn/ld-linux-x86-64.so.1 /home/nuclear_pwn/nuclear && \
    patchelf --set-rpath /home/nuclear_pwn /home/nuclear_pwn/nuclear

RUN chown -R root:nuclear_pwn /home/nuclear_pwn && \
    chmod 551 /home && \
    chmod 2755 /home/nuclear_pwn/nuclear && \
    chmod 440 /home/nuclear_pwn/flag && \
    chmod 755 /home/nuclear_pwn/ld-linux-x86-64.so.1 && \
    chmod 755 /home/nuclear_pwn/zzzz.so.5

# 빌드 시점 검증
RUN ls -al /home/nuclear_pwn/nuclear

WORKDIR /home/nuclear_pwn

# socat이 nuclear를 직접 EXEC, 연결당 300초 타임아웃
CMD ["socat", "-T300", "TCP-LISTEN:10053,reuseaddr,fork", "EXEC:/usr/bin/timeout -k 5 300 /home/nuclear_pwn/nuclear,pty,stderr,setsid,sane"]

EXPOSE 10053
