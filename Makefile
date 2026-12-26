CC = gcc
CFLAGS = -I. -Wall -Wextra -Werror
TARGET = install_script
SOURCES = install_script.c \
					headers.c/uefi_check.c \
          headers.c/mounting.c \
          headers.c/partitioning/run_partition_call.c \
          headers.c/partitioning/partition_script_uefi_64.c \
          headers.c/partitioning/format_partitioned_space.c \
          headers.c/dir_making_options/pacstrap/pacstrap_call.c \
					headers.c/safety_steps/user_confirmation.c \
          headers.c/dir_making_options/pacstrap/pacstrap_option.c 
OBJECTS = $(SOURCES:.c=.o)

all: $(TARGET)

$(TARGET): $(OBJECTS)
	$(CC) -o $(TARGET) $(OBJECTS)

%.o: %.c
	$(CC) $(CFLAGS) -c $< -o $@

docker-build:
	sudo docker build -f docker/Dockerfile -t arch-c-installer .

docker-run:
	sudo docker run -it --rm --privileged arch-c-installer

clean:
	rm -f $(OBJECTS) $(TARGET)

.PHONY: all clean

