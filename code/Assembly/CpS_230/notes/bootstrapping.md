the CPU must have instructions loaded into memory already when it powers up
	this is called the bootstrapping problem
bootstrapping storage options
	RAM: (Random Access though so not good)
	ROM: (can't write to though)
	Disk: (takes long time and needs I/O operations that read/write blocks to/from RAM)

Disk Terms
	store OS on Disk, transfer programs to RAM to run, but need ROM to boot the RAM first
	Disk terms:
		disk/disc: the shape of the magnetic storage medium
			spins on a motorized spindle
		head: the magnetic sensor that reads/writes
			track: the concentric circle on the surface of the disk that sits under the head at each moment
		cylinder: synonymous with track
		sector: one segment of a track that stores a block a block of memory
Floppy Disk Reading
	use int 13
	all disk I/O happens in 512 byte sectors (chunks)
	Booting
		1. power-on/reset-button event
			push the button and power flows
		2. CPU comes out of reset
			CS:IP set to FFFF:0000 (address range mapped to ROM)
			typically a far jump to the POST code
			interrupts masked (ignored)
		3. CPU executes POST (power-on self test) code from ROM
			ROM checksum validation (detect corruption/damage)
			initialize RAM (set up DRAM refresh timer/DMA)
			possibly test RAM (can we reliably read back what we write to it?)
			initialize core hardware devices
				8253 PIT (Programmable Interval Timer)
				8259 PIC (Programmable Interrupt Controller)
				keyboard controller
				display controller
		4. After POST, CPU executes "stage-0" bootstrapping code from ROM
			enumerates attached disk drives (floppy, hard disk)
			tries disks in order
				reads sector 1 into memory at 0000:7C00
				checks to see if the 16-bit word at 0000:7DFE * is 0xaa55
					* the last 2 bytes from the boot sector
				if not, goes on to the next disk
			if a valid boot sector was found, sets DL to the disk number of the valid disk drive and jmp 0000:7C00
		4.5. ROM BIOS bootstrapping is completed
		5. the "stage-1 bootloader" code loaded at 0000:7C00 continues the job
			uses ROM BIOS disk I/O routines to load more sectores
			when the load is complete, jmp into newly loaded system
		6. the "stage-2 bootlader" code finishes the job
			for a real OS, this stage would parse the rest of the disk as a filesystem from which it could load a kernel, drivers, and eventually user programs
			for our team project, this is the multi-tasking demo
			CS=0x0000
			IP=0x7C00 (set org to 0x7C00)
			DL=the BIOS disk number we booted from
			the following are not necessarily set up:
				DS: do not so any data accesses until you set it or use CS
			SS:SP: do not do any stack operations until you set them
