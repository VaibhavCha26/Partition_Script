## Motive
the idea is to learn how does the arch installer and stuff like partitioning, mounting, formatting work;
Everything written is implemented while learning that - so the code is not optimized and certainly not a good way to do it.

# CODE NOTE: 
- it contains many comments alongside the code - it can be read but would be too tough too follow as in some places - the process could be done in various ways but follows the one that i liked at that time T-T.
- at some places in the file, deprecated ways of following the code are used which may be updated later. 
- Don't ask me about the performance or optimizations - i have no idea.
- .github/workflows/ --> contains problems so you can say that it's purely for me trying to learn how to make that file and with github workflows, basically its just calling gemini to check the code but its useless right now.
- so its like the folder where i try to automate the process of checking for logic flaws -- too poor to afford github copilot T-T so i have to make it use other AI automatically -- for personnel sanity.

# READING & CONTRIBUTING... why ?
- Recommendation : `headers.c/partitioning/partition_script_uefi_64.c` -- that's my personnel recommendation, like you know... i wrote it so...
- Entry : `install_script.c`
- UEFI check & mounting : `headers.c/uefi_check.c` and `headers.c/mounting.c`
- Disk partitioning logic: `headers.c/partitioning/partition_script_uefi_64.c`
- Docker testing: `docker/Dockerfile` and `docker/run_docker.sh`

# DOCKER NOTE:
- Works and you can test stuff in it, but since there's no udevd, i bypassed that which you may be seen as risky because i am not testing my udevd logic or code - so... we will circle back on that later.
- For running everything is automated, no need to write commands.

### How to Run & Test (Docker)
Make sure you have Docker installed or else i don't know.. make your own from first principles.. using rust XP... wait actually that's a good idea 🤔

```bash
# 1. Build the Arch Linux container image
make docker-build

# 2. Spin up the container (automatically creates a 10GB virtual disk & runs the installer)
make docker-run
```
*(Or manually without `make`: `sudo docker build -f docker/Dockerfile -t arch-c-installer .` followed by `sudo docker run -it --rm --privileged arch-c-installer`)*


### **Read if you want too i won't stop you but its not recommended by the.. author --> you know... like that's me XP.**
