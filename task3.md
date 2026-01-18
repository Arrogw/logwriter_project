# Logwriter service
- создает папку `/opt/app`
- создает файл `/opt/app/log.txt`
- каждые 17 секунд записывает случайную строку до 20 символов
- автозапуск после перезагрузки
- ротация лог-файла через конфигурацию `logrotate`
## log_script
### 1) Создание рабочей директории

`sudo mkdir -p /opt/log-writer`

`cd /opt/log-writer`

`nano log_script.sh`

### 2) Файл log_script.sh

`#!/bin/bash`

`#variables with folder and file paths`
`DIR="/opt/app"`

`LOGFILE="$DIR/log.txt"`

`#creating a path and a file  usind the DIR and LOGFILE variables`

`mkdir -p "$DIR"`

`touch "$LOGFILE"`

`#loop (order: random number from 0 to 20 -> random characters -> filtering`

`while true; do`

`RANDOMIZER=$(tr -dc '[:print:]' < /dev/urandom | head -c $((RANDOM % 20 + 1)))`

`echo "$RANDOMIZER" >> "$LOGFILE"`

`sleep 17`

`done`

### 3) Присвоение скрипту прав выполнения

`chmod +x log_script.sh`

## log-writer

### 1) создание файла log-writer.service

`sudo nano /etc/systemd/system/log-writer.service`

### 2) файл log-writer.service

`[Unit]`

`Descritption=Log Writer Service`

`After=local-fs.target`

`[Service]`

`ExecStart=/opt/log-writer/log_script.sh`

`Restart=always`

`User=root`

`[Install]`

`WantedBy=multi-user.target`

### 3) Активация автозапуска

`sudo systemctl daemon-reload`

`sudo systemctl enable log-writer.service`

`sudo systemctl start log-writer.service`

## logrotate

### 1) создание файла logrotate

`sudo nano /etc/logrotate.d/logrotate.conf`

### 2) Файл logrotate.conf

`/opt/app/log.txt {`

`daily`

`rotate 3`

`compress`

`missingok`

`notifempty`

`create 644 root root`

`}`

### 3) Принудительная ротация

`sudo logrotate -f /etc/logrotate.d/logrotate`
