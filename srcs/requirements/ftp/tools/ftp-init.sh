#!/bin/bash

FTP_USER="${FTP_USER:-ftpuser}"

FTP_PASSWORD=$(cat /run/secrets/ftp_password)

if ! id "$FTP_USER" &>/dev/null; then
    useradd -m -d /var/www/html -s /bin/bash "$FTP_USER"
    echo "$FTP_USER:$FTP_PASSWORD" | chpasswd
    chown "$FTP_USER":www-data /var/www/html
fi

mkdir -p /var/run/vsftpd/empty

exec vsftpd /etc/vsftpd.conf
