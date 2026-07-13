FROM ubuntu:22.04 AS builder

RUN apt-get update && apt-get install -y --no-install-recommends gcc libc6-dev \
    && rm -rf /var/lib/apt/lists/*

COPY files/backup.c /tmp/backup.c
RUN gcc -O2 -o /tmp/backup /tmp/backup.c


FROM ubuntu:22.04

RUN apt-get update && apt-get install -y --no-install-recommends cron sudo curl \
    && rm -rf /var/lib/apt/lists/*

# student low-priv user
RUN useradd -m -s /bin/bash student \
    && echo "student:student" | chpasswd

# vulnerable binary: root-owned, no write for student
COPY --from=builder /tmp/backup /usr/local/bin/backup
RUN chown root:root /usr/local/bin/backup && chmod 755 /usr/local/bin/backup

# cronjob definition
COPY files/crontab /etc/crontab
RUN chmod 644 /etc/crontab

# dummy data for backup binary
RUN mkdir -p /var/backups \
    && echo "sensitive company backup data" > /var/backups/data.txt \
    && chmod 644 /var/backups/data.txt

# flag, root-only
RUN echo "FLAG{path_injection_cron_root_pe}" > /root/flag.txt \
    && chmod 600 /root/flag.txt

COPY files/entrypoint.sh /entrypoint.sh
RUN chmod 755 /entrypoint.sh

ENTRYPOINT ["/entrypoint.sh"]
