To decrypt solutions :
```
openssl enc -d -aes-256-cbc -pbkdf2 -in exploit.py.enc -k "FLAG_HERE" -out exploit.py
```

#75 leaderboard
![Pwnable.kr](https://pwnable.kr/logo.png)
to encrypt: openssl enc -aes-256-cbc -pbkdf2 -in exploit.py -k FLAG_HERE -out exploit.py.enc

