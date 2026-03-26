all: boot.img floppy.img
	echo "boot.img and floppy.img generated"

boot.img: boot.asm kernel.bin
	nasm -fbin -l boot.lst -o boot.img boot.asm

floppy.img: HELLO.BIN
	# Create an empty 1.44 MB floppy image
	mkfs.vfat -C floppy.img 1440
	# Copy HELLO.BIN into the root of floppy.img
	mcopy -i floppy.img HELLO.BIN ::

%.bin: %.asm
	nasm -fbin -l $(patsubst %.bin,%.lst,$@) -o $@ $^

HELLO.BIN:
	nasm -f bin hello.asm -o HELLO.BIN

clean:
	rm -f *.img *.bin *.lst *.com HELLO.BIN
