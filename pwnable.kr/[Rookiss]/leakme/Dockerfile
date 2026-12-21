FROM ubuntu:16.04

ENV USER leakme
ENV FLAG flag_166903c90eadca6ffac515cd8a6787f2

RUN apt-get update
RUN apt-get install -y ed socat

#Adduser
RUN useradd -b /home/leakme leakme

#Copy Binary
ADD $USER /home/$USER/$USER

#Set Flag
ADD flag /home/$USER/$FLAG

#Set Priviledge
RUN chown -R root:$USER /home/$USER
RUN chmod 750 /home/$USER
RUN chmod 750 /home/$USER/$USER
RUN chmod 440 /home/$USER/$FLAG

WORKDIR /home/$USER
USER $USER
CMD ["socat", "TCP-LISTEN:10033,reuseaddr,fork", "EXEC:/usr/bin/timeout -k 5 300 /home/leakme/leakme,pty,raw,echo=0,stderr"]

EXPOSE 10033