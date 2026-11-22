# Praktikum 10 ressursihaldus
---
Praktikumi käigus analüüsisin Linuxi ja Windowsi süsteemiressursside (protsessor, mälu, salvestusruum ja võrk) kasutust ning töötavaid protsesse. Vastused leidsin Linuxis terminali käskude ja Windowsis graafiliste tööriistade abil, mis on lisatud all olevasse tabelisse.
Markdowni tabeli veergude loetavuse huvides on nõutud ekraanipildid (ülesanded 12 ja 14) paigutatud kohe tabeli alla koos vastavate pealkirjadega.


| Ülesanne | Linux | Windows | Linuxis kasutatud käsklus | Windowsis kasutatud tööriist ja väli |
| :--- | :--- | :--- | :--- | :--- |
| 1 | 217 | 150 | `ps aux \| wc -l` | Task Manager -> Jõudlus -> Protsessid |
| 2 | /usr/lib/systemd/systemd | smss.exe | ps aux -> Start | Process Explorer -> Start Time |
| 3 | avahi, _chrony, colord, cups-br+, lp, marcus, message+, polkitd, root, rtkit, syslog, systemd+ | UMFD-0, UMFD-1, MarcusAriston, SYSTEM, DWM-1 | `ps aux \| awk '{print $1}' \| sort \| uniq` | Process Explorer -> User Name |
| 4 | 14 min | 26 min | fastfetch -> Uptime | Tegumihaldur -> Jõudlus -> Tööaeg |
| 5 | kworker/2:2-cgroup_free | DismHost.exe | ps aux -> start | Process Explorer -> Start Time |
| 6 | htop ~2% | Enim CPU aega võtab procexp64.exe 2–3% | htop -> CPU% | Process Explorer -> CPU|
| 7 | snapd | Enim virtuaalmälu võtab msedgewebview2.exe | htop -> VIRT | Process Explorer -> Virtual Size |
| 8 | miriway-shell | explorer.exe | htop -> RES | Process Explorer -> Working Set |
| 9 | Füüsilisest mälust on hõivatud 1.63GB ehk ~49%, vaba on 1.67GB ehk ~51% | Füüsilisest mälust on hõivatud 2.6GB ehk 67%, vaba on 1.4GB ehk 33% | htop -> Mem | Process Explorer -> System Information -> Physical Memory |
| 10 | 7.3GB ehk ~31% | Põhikettal on 21.3GB ehk ~34% vaba ruumi | fastfetch -> Disk (/) | File Explorer -> Kohalik ketas (C:) |
| 11 | Enim andmemahtu hõivav kaust on /usr ja suurim fail on swap.img | Enim andmemahtu hõivav kaust on Windows ja suurim fail on C:\Pagefile.sys | `sudo du -h --max-depth=1 / 2>/dev/null \| sort -hr && sudo find / -type f -exec du -h {} + 2>/dev/null \| sort -hr \| head -n3` | WizTree -> Size |
| 12 | `sha1sum /dev/zero \| sha1sum /dev/zero` puhul suur osa CPU ajast läheb us (user space). `sha1sum /dev/urandom \| sha1sum /dev/urandom` puhul läheb suur osa CPU ajast sy (system space). Kui mõlemad korraga käivad, on id (idle), wa (I/O wait) ja ni (nice) praktiliselt 0. | – | `sha1sum /dev/zero \| sha1sum /dev/zero`, `sha1sum /dev/urandom \| sha1sum /dev/urandom` ja top | – |
| 13.1 | – | Enim kirjutab salvestusseadmele System | – | Resource Monitor -> Disk -> Write |
| 13.2 | – | SLogFile | – | Resource Monitor -> Disk -> Disk Activity -> File |
| 13.3 | – | svchost.exe | – | Resource Monitor -> Disk -> Disk Activity -> Read |
| 13.4 | – | arm64_microsoft.windows.common-controls_6595b64144ccf1df_6.0.26100.9711_none_3e07b80ee334e969\comctl32.dll | – | Resource Monitor -> Disk -> Disk Activity -> Read |
| 14 | – | SystemSettings.exe, kohalik IP: 192.168.64.5, kohalik port: 61155, teise poole IP: 20.166.131.27, port: 443, võrguliikluse kogumaht on 369 B/sec, latentsus pole kuvatud  | – | Resource Monitor -> Network ja TCP connections |
| 15 | Ubuntus kasutan käske top/htop (Load average > tuumade arv viitab ülekoormusele) ja ps (`ps -eo pcpu,pmem,pid,user,args \| sort -k 1 -r \| head -n 10`), et leida protsessid, mille CPU% või MEM% on >80–90%. Mälukasutuse ja saalimise kontrollimiseks vaatan free -h ja vmstat 1 (si/so aktiivne ketta swapping, bi/bo kettakoormus). Ketta täitumist kontrollin käsuga df -h (Use% >95%). | – | top, htop, ps, free -h, vmstat 1, df -h | – |


Ülesanne 12 ekraanipilt
<img width="1440" height="890" alt="Screenshot 2026-11-11 at 15 57 41" src="https://github.com/user-attachments/assets/77c3b15b-7a31-462e-94be-aac8adea493d" />

Ülesanne 14 ekraanipilt
<img width="1026" height="588" alt="Screenshot 2026-11-11 at 16 31 59" src="https://github.com/user-attachments/assets/fe8fc59a-dbd0-4eb6-a9c1-198691e1c169" />
