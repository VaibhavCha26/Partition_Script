FROM archlinux:latest

RUN pacman -Syu --noconfirm base-devel arch-install-scripts parted dosfstools

WORKDIR /app

COPY . .

RUN make && chmod +x docker/run_docker.sh

# drop into interactive shell ?
CMD ["./docker/run_docker.sh"]
