FROM ubuntu:22.04

RUN sed -i "s/http:\/\/archive.ubuntu.com/http:\/\/kr.archive.ubuntu.com/g" /etc/apt/sources.list
RUN sed -i "s/http:\/\/security.ubuntu.com/http:\/\/kr.archive.ubuntu.com/g" /etc/apt/sources.list

RUN dpkg --add-architecture i386 && \
    apt-get update && \
    apt-get install -y perl python3 libc6:i386 && \
    rm -rf /var/lib/apt/lists/*

#Adduser
RUN useradd -u 1140 -m note_pwn

#Copy Binary
COPY note /home/note_pwn/note
COPY flag /home/note_pwn/flag
COPY loader /home/note_pwn/loader
COPY loader.c /home/note_pwn/loader.c
COPY super.pl /super.pl

#Set Privilege
RUN chown -R root:note_pwn /home/note_pwn
RUN chmod 755 /home/note_pwn/note
RUN chmod 755 /home/note_pwn/loader
RUN chmod 440 /home/note_pwn/flag
RUN chmod 755 /super.pl

WORKDIR /home/note_pwn
USER note_pwn
CMD ["perl", "/super.pl"]
EXPOSE 10040
