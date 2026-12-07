# Praktikum 13 – Skriptimine Linuxis
---
Antud praktikumis harjutasin käsureaskriptide kirjutamist Linuxis Bashi abil. Õppisin koostama lihtsamaid skripte, kontrollima nende kvaliteeti ja vigu shellcheck tööriistaga, looma skripte tehisintellekti abiga ning paigaldasin lokaalse tehisintellekti.

# Ülesanne 1 2 3
```bash
#!/bin/sh

read -p "Sisesta nimi: " nimi
read -p "Sisesta eriala: " eriala
read -p "Sisesta martikliumber: " mr_nr
#echo "Tere $1"

echo "Nimi: $nimi \nEriala: $eriala \nMartikliumber: $mr_nr\n"

```

<img width="677" height="421" alt="Screenshot 2026-12-06 at 08 50 27" src="https://github.com/user-attachments/assets/78ecef04-80c6-44d3-9b0b-fee266df3276" />

# Ülesanne 4

```bash
#!/bin/sh

algne=${1#.}
loplik=${2#.}
failid=$(ls)

for f in $failid; do
  if [ "${f##*.}" = $algne ]; then

    mv -- "$f" "${f%.*}.$loplik"
  fi
done

```

<img width="851" height="486" alt="Screenshot 2026-12-06 at 08 43 33" src="https://github.com/user-attachments/assets/d5b66ba2-21e3-41f8-9c03-23e51d37bedc" />


# Ülesanne 5

```bash
#!/bin/bash
IFS=$'\n'
nimi=$1

for line in $(ps -A | grep $nimi); do
  pid=$(echo " "$line | tr -s ' ' | cut -d ' ' -f2)
  protsessi_nimi=$(echo " "$line | tr -s ' ' | cut -d ' ' -f5)
  echo "$pid: $protsessi_nimi"
done

```
<img width="924" height="363" alt="Screenshot 2026-12-06 at 08 45 33" src="https://github.com/user-attachments/assets/c2ec9dec-9c70-413f-aa65-df0825a34ad8" />


# Ülesanne 6

```bash
#!/bin/bash

astendus() {
  baas="$1"
  aste="$2"

  if ((aste == 0)); then
    echo 1
  else
    aste=$((aste - 1))
    res=$(astendus $baas $aste)
    echo $((baas * res))
  fi
}
astendus $1 $2

```

<img width="644" height="85" alt="Screenshot 2026-12-05 at 11 50 15" src="https://github.com/user-attachments/assets/469f4b56-da39-4788-8bc9-a0037928df26" />

# Ülesanne 7

<img width="1440" height="900" alt="Screenshot 2026-11-30 at 11 45 29" src="https://github.com/user-attachments/assets/931d7ffa-c221-4ba3-8e0b-7628e39a602c" />

<img width="1440" height="900" alt="Screenshot 2026-11-30 at 11 45 40" src="https://github.com/user-attachments/assets/4a22afea-1c9b-4692-9fd8-951fb4b3d07a" />


# Ülesanne 8

<img width="1440" height="900" alt="Screenshot 2026-12-05 at 12 09 41" src="https://github.com/user-attachments/assets/808ec602-6bea-4ce2-a552-95746aafcfe2" />

# Ülesanne 9

<img width="1440" height="900" alt="Screenshot 2026-12-06 at 08 19 56" src="https://github.com/user-attachments/assets/261515ea-4245-476f-8232-141a248d6cb4" />

<img width="1440" height="900" alt="Screenshot 2026-12-06 at 08 23 14" src="https://github.com/user-attachments/assets/c86e91f3-fad1-47ef-83c8-2a979055adc1" />
