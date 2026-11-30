# Praktikum 11 Sissejuhatus võrgutehnoloogiasse
---
Selles praktikumis lõin kolm virtuaalmasinat (ruuter1, ruuter2 ja klient) ning suunasin võrguliiklust läbi vahepealsete alamvõrkude, et jõuda lõppseadmest internetiühenduseni. Praktikumi käigus seadistasin Linuxis IPv4-aadresse, CIDR-maske, võrgu- ja leviaadresse, lisasin staatilised routingud ning lülitasin ruuterites sisse pakettide edastamise (IP forwarding). Samuti tutvusin NAT / IP masquerade ja DNS-nimelahenduse tööpõhimõtetega ning kasutasin käske ip, ping ja mtr ühenduste testimiseks ja tõrgete lahendamiseks.

# Ülesanne 1
<img width="1203" height="656" alt="Screenshot 2026-11-17 at 19 29 36" src="https://github.com/user-attachments/assets/cff5b2c9-0500-4abc-b342-2b46fe356736" />

<img width="1132" height="635" alt="Screenshot 2026-11-17 at 19 29 23" src="https://github.com/user-attachments/assets/c76c9f6a-3d68-4635-89b0-f4fe058e3002" />

<img width="1136" height="842" alt="Screenshot 2026-11-17 at 19 29 12" src="https://github.com/user-attachments/assets/8974232f-1970-4266-9e5a-748d788a6948" />

# Ülesanne 2

Neljas test ebaõnnestub veateatega Network is unreachable, sest masinas ruuter2 marsruutimistabelis puudub default gateway

<img width="875" height="382" alt="Screenshot 2026-11-20 at 17 42 25" src="https://github.com/user-attachments/assets/ffb32980-19d5-45d8-9c8b-6fde94f86f7f" />

<img width="911" height="380" alt="Screenshot 2026-11-20 at 17 42 42" src="https://github.com/user-attachments/assets/d48182ee-96c7-49b6-b6d0-b876d59e58bb" />

# Ülesanne 3

Pakettide lähteaadressiks jäid sisevõrgu IP-aadressid, mida avalikus internetis ei marsruudita. Kui ruuter1-s lülitati sisse MASQUERADE, asendas see lähteaadressi ruuter1 välise IP-aadressiga, millele vastused saabusid ja mida ruuter1 oskas õigele sisevõrgu masinale edasi suunata.

# Ülesanne 4

<img width="1440" height="900" alt="Screenshot 2026-11-20 at 18 10 52" src="https://github.com/user-attachments/assets/6dbf2e3b-1280-4368-b807-baca53714cdf" />
