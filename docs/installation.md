# Immich Installation

// 07-06-2026

- https://docs.immich.app/install/docker-compose/
- https://leothelegion.net/2025/05/18/installing-docker-and-docker-compose-on-raspberry-pi/

## Raspberry Pi

### Language Settings

Run `sudo raspi-config` tool and set language settings.

Run `sudo nano /etc/default/locale`

Change it to include these lines:

```sh
LANG=en_US.UTF-8
LC_ALL=en_US.UTF-8
LC_CTYPE=en_US.UTF-8
LANGUAGE=en_US.UTF-8
```

Then reboot the system and it should be updated.

## Docker

### Installation

Run `apt` commands to update Raspberry Pi OS.

```sh
sudo apt update
sudo apt upgrade -y
```

Install docker with script docker install script.

```sh
curl -sSL https://get.docker.com | sh
```

```sh
sudo usermod -aG docker $USER
reboot
```

Test if docker is correctly installed.

```sh
docker run hell-world
```

Check if `docker compose` is available.

```sh
docker compose version
```

If you see a version, you’re all set. 

## Format NVME drive

1. format nvme0n1 drive
2. sudo mkfs -t ext4 /dev/nvme0n1
3. sudo mkdir -p /mnt/data
4. sudo mount -t auto /dev/nvme0n1 /mnt/data
5. sudo chown operator:operator /mnt/data
6. lsblk
7. use lsblk -o name,uuid to find UUID
8. sudo nano /etc/fstab

```sh
UUID=a5c5e9f7-8e4d-4c6d-b4ad-f13eb6126380       /mnt/local    ext4    defaults,auto,users,exec,rw,nofail      0       0
```

## Install Immich

1. mkdir -p /mnt/data/immich/config
2. mkdir -p /mnt/data/immich/storage
3. Add `config.yml` file to config directory
4. Add `docker-compose.yml` file to immich directory

## Let's Go

- sudo docker-compose up -d
- sudo docker logs immich_server
- sudo docker compose down
- sudo docker compose up -d --force-recreate
