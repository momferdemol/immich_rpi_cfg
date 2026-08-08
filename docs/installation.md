# Immich Installation

**07-06-2026**

- https://docs.immich.app/install/docker-compose/
- https://leothelegion.net/2025/05/18/installing-docker-and-docker-compose-on-raspberry-pi/
- https://aicybr.com/blog/immich-complete-self-hosting-guide
- https://docs.immich.app/guides/template-backup-script/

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
sudo reboot
```

Test if docker is correctly installed.

```sh
docker run hello-world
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
UUID=0db78c29-5503-45ef-87b6-05ea1b0ef48a       /mnt/data    ext4    defaults,auto,users,exec,rw,nofail      0       0
```

## Install Immich

```sh
sudo mkdir -p /mnt/data/immich
```

**Docker compose**

1. Create a new file in `/mnt/data/immich` directory `sudo nano .env`
2. Create a new file in `/mnt/data/immich` directory `sudo nano docker-compose.yml`

## Let's Go

```sh
docker compose up -d
docker compose ps
docker compose logs -f
docker compose down
docker compose up -d --force-recreate
```