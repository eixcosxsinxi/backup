## General Computer Architecture
### Cache
- intermediate memory
- L0: Regs
- L1: L1 cache (SRAM)
- L2: L2 cache (SRAM)
- L3: L3 cache (SRAM)
- L4: Main memory (DRAM)
- L5: Local secondary storage (local disks)
- L6: Remote secondary storage (distributed file systems, web servers)

### Program Memory Layout
- these are written from lowest data address to higher data address
- read-only code and data
- read/write data
- run-time heap (created at run time by malloc)
- memory mapped region for shared libraries
- user stack (created at run time) - it is a stack because of last in first out. This is also why every var you define in a function goes away after the function completes.
- kernel virtual memory
    * virtual memory looks to us like it is numbered from 0-whatever but may not actually work that way.

### Assembly Instructions (basic)
- Load: loads into memory. The more recently memory gets accessed, the more likely it will be in cache
- Store: stores into memory
- Operate: perform an opperation
- Jump: jump

### The abstractions
