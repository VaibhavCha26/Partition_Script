FROM archlinux:latest

RUN pacman -Syu --noconfirm base-devel arch-install-scripts parted dosfstools

WORKDIR /app

COPY . . 

RUN make

# drop into interactive shell ?
CMD ["/bin/bash"]
