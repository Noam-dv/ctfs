FROM ubuntu:16.04

ENV USER chatbot
ENV TERM xterm
ENV LD_LIBRARY_PATH=/home/chatbot

RUN apt-get update && apt-get install -y \
    libncurses5 \
    libtinfo5 \
    libseccomp2 \
    socat \
 && rm -rf /var/lib/apt/lists/*

RUN useradd -b /home/$USER $USER

ADD chatbot /home/$USER/$USER
ADD libc-2.23.so /chatbot-libc.so
ADD flag /home/$USER/flag
ADD super.pl /super.pl
ADD libncurses.so.5 /home/$USER/libncurses.so.5
ADD libtinfo.so.5 /home/$USER/libtinfo.so.5

RUN chown -R root:$USER /home/$USER
RUN chmod 750 /home/$USER
RUN chmod 750 /home/$USER/$USER
RUN chmod 440 /home/$USER/flag
RUN chmod 444 /home/$USER/libncurses.so.5
RUN chmod 444 /home/$USER/libtinfo.so.5

WORKDIR /home/$USER
USER $USER

CMD ["socat", "TCP-LISTEN:10031,reuseaddr,fork", "EXEC:/usr/bin/timeout -k 5 300 /home/chatbot/chatbot,pty,stderr,raw,echo=0"]

EXPOSE 10031
