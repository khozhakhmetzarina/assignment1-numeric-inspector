# Assignment 1: Numeric Data Inspector (x86-64 NASM)

## A. Project Overview
This project is an x86-64 assembly language implementation developed using NASM syntax in the SASM IDE. The **Numeric Data Inspector** (`numeric_inspector.asm`) demonstrates how integer values of different bit-widths (byte, word, doubleword, and quadword) are stored in memory, transferred into CPU registers using zero-extension and standard move instructions, and manipulated through basic unsigned and signed arithmetic operations.

The program declares initialized variables and a compile-time constant in `.data`, reserves uninitialized memory buffers in `.bss`, transfers data between memory and general-purpose registers, executes addition, subtraction, multiplication, unsigned division, and signed addition, and stores every calculated result back into memory for verification in the SASM debugger.

---

## B. Environment and Program Structure
* **IDE:** SASM (SimpleASM)
* **Assembler:** NASM (Netwide Assembler, Intel syntax)
* **Architecture:** x86-64 (64-bit mode)

### Main NASM Program Sections
1. **`section .data`**: Stores initialized global/static variables and constants whose values are known at compile time (e.g., `byte_value`, `first_number`).
2. **`section .bss` (Block Started by Symbol)**: Reserves memory space for uninitialized variables (e.g., `stored_qword`, `sum_result`) that are populated during program execution. Because these variables have no initial values, `.bss` does not increase the size of the compiled executable file on disk.
3. **`section .text`**: Contains the executable machine code instructions executed by the CPU.

### Program Entry Point
The entry point is defined using `global main` (which exports the `main` symbol so the linker and SASM runtime environment can locate it) followed by the `main:` label where CPU execution begins.

### Role of Registers and Memory
* **CPU Registers** are ultra-fast, on-chip 64-bit storage locations inside the processor core used for immediate arithmetic, logic, and addressing.
* **Memory (RAM)** resides outside the CPU core and holds program instructions and larger datasets. Because x86-64 does not allow direct memory-to-memory data transfers in a single `MOV` instruction, CPU registers act as necessary intermediaries.

---

## C. Data Representation

### Declared Variables, Directives, and Sizes
| Variable / Symbol | NASM Directive | Size (Bytes) | Size (Bits) | Initial Value (Dec / Hex) |
| :--- | :---: | :---: | :---: | :--- |
| `byte_value` | `db` (Define Byte) | 1 byte | 8 bits | `42` / `0x2A` |
| `word_value` | `dw` (Define Word) | 2 bytes | 16 bits | `4660` / `0x1234` |
| `dword_value` | `dd` (Define Doubleword) | 4 bytes | 32 bits | `305419896` / `0x12345678` |
| `qword_value` | `dq` (Define Quadword) | 8 bytes | 64 bits | `1234605616436508552` / `0x1122334455667788` |
| `first_number` | `dq` (Define Quadword) | 8 bytes | 64 bits | `125` / `0x7D` |
| `second_number` | `dq` (Define Quadword) | 8 bytes | 64 bits | `8` / `0x08` |
| `signed_number` | `dq` (Define Quadword) | 8 bytes | 64 bits | `-37` / `0xFFFFFFFFFFFFFFDB` |
| `MULTIPLIER` | `equ` (Constant) | 0 bytes | — | `3` |

* **Difference between `db`, `dw`, `dd`, and `dq`**: These directives allocate initialized memory storage of **1 byte** (8 bits), **2 bytes** (16 bits), **4 bytes** (32 bits), and **8 bytes** (64 bits) respectively.
* **Difference between a variable and a constant in NASM**: A **variable** (declared with `db`, `dw`, `dd`, or `dq`) allocates actual memory addresses in `.data` whose contents can be read or modified at runtime. A **constant** (declared with `equ`, such as `MULTIPLIER equ 3`) is a compile-time symbolic substitution that occupies zero bytes of memory and cannot be modified during program execution.

### Binary and Hexadecimal Representation of Selected Values
* **`42` (`byte_value`):** Decimal `42` = Binary `0010 1010` (`0b00101010`) = Hexadecimal `0x2A`.
* **`-37` (`signed_number`):** Positive `37` in 8-bit binary is `0010 0101`. Applying two's complement (inverting all bits to `1101 1010` and adding `1`) yields `1101 1011` (`0xDB`), sign-extended to 64 bits as `0xFFFFFFFFFFFFFFDB`.

### Signed Integer Representation (Two's Complement)
Signed integers in x86-64 use **two's complement** representation, where the most significant bit (MSB) serves as the sign bit (`0` for non-negative, `1` for negative). To represent a negative integer, all bits of its positive magnitude are inverted (one's complement) and `1` is added to the result. This design allows the CPU's ALU to perform both signed and unsigned addition using the same hardware circuitry.

### Little-Endian Representation of `qword_value`
The x86-64 architecture uses **little-endian** byte ordering, storing the **least significant byte (LSB)** at the lowest memory address and the **most significant byte (MSB)** at the highest memory address.

For `qword_value = 0x1122334455667788`, the 8 bytes are stored sequentially in memory from lowest offset (`+0`) to highest offset (`+7`) as follows:

| Memory Offset | `+0` | `+1` | `+2` | `+3` | `+4` | `+5` | `+6` | `+7` |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| **Byte Stored** | `0x88` (LSB) | `0x77` | `0x66` | `0x55` | `0x44` | `0x33` | `0x22` | `0x11` (MSB) |

---

### Data Representation Analysis (Questions 1–10)

1. **What is the difference between binary, decimal, and hexadecimal number systems?**
   * **Decimal (Base-10)** uses digits `0–9` and is the standard human counting system.
   * **Binary (Base-2)** uses only `0` and `1` (bits), directly representing the two physical voltage states in digital hardware.
   * **Hexadecimal (Base-16)** uses digits `0–9` and `A–F`. Because $16 = 2^4$, each hex digit maps cleanly to exactly 4 binary bits (a nibble), providing a compact human-readable shorthand for binary values.

2. **Convert `42` from decimal to binary and hexadecimal.**
   * **Decimal:** $42_{10} = 32 + 8 + 2 = 2^5 + 2^3 + 2^1$
   * **Binary (8-bit):** `0010 1010` (`0b00101010`)
   * **Hexadecimal:** `0x2A` (`2` = `0010`, `A` = `1010`)

3. **How many bits are contained in a byte, word, doubleword, and quadword?**
   * **Byte:** 8 bits
   * **Word:** 16 bits
   * **Doubleword (dword):** 32 bits
   * **Quadword (qword):** 64 bits

4. **What is the difference between signed and unsigned integers?**
   * **Unsigned integers** represent only non-negative numbers ($0$ to $2^n - 1$), using all $n$ bits for magnitude.
   * **Signed integers** represent both positive and negative numbers ($-2^{n-1}$ to $2^{n-1} - 1$), using the most significant bit as a sign indicator.

5. **How is a negative integer represented using two's complement?**
   To form $-X$ in $n$-bit two's complement: (1) write $+X$ in $n$-bit binary, (2) invert every bit (`0` $\rightarrow$ `1`, `1` $\rightarrow$ `0`), and (3) add `1` to the inverted value.

6. **Why does x86-64 use little-endian byte ordering?**
   Little-endian allows the processor to read smaller integer types (8-bit, 16-bit, or 32-bit) from the exact same base memory address as a 64-bit value without recalculating address offsets, and simplifies hardware arithmetic circuits that process carries starting from the least significant byte. *(See the table above for the byte-by-byte memory order of `qword_value`.)*

7. **Explain the difference between a CPU register and a memory location.**
   A **CPU register** is built directly into the processor core, is accessed by name (e.g., `RAX`), has no memory address, and operates within a single clock cycle. A **memory location (RAM)** resides outside the CPU chip, is accessed via numerical addresses, offers far larger storage capacity, and takes multiple clock cycles to read or write.

8. **What happens when a value is loaded into a 64-bit register using `MOVZX`?**
   `MOVZX` (Move with Zero-Extend) copies a smaller source operand (8-bit or 16-bit) into the lower bits of a 64-bit destination register and sets all remaining upper bits to `0`, preserving the exact unsigned value without leaving stale bits in the register.

9. **What is the difference between `MOV` and `MOVZX`?**
   * `MOV` transfers data between operands of **equal size** without altering upper bits (with the x86-64 exception that writing to a 32-bit register implicitly zeroes the upper 32 bits of the corresponding 64-bit register).
   * `MOVZX` transfers data from a **smaller source** to a **larger destination** while explicitly zero-extending all upper bits.

10. **What is the role of the instruction pointer and general-purpose registers in program execution?**
    * **Instruction Pointer (`RIP`)** holds the memory address of the **next instruction** to be fetched and executed by the CPU, advancing automatically during execution.
    * **General-Purpose Registers (`RAX`, `RBX`, `RCX`, `RDX`, `R8–R15`, etc.)** hold temporary data, operands, intermediate arithmetic results, and memory addresses during computation.

---

## D. Implementation and Results

### Data Transfer and Arithmetic Instructions Used
* **Data Transfer (`MOV`, `MOVZX`)**: `MOVZX` was used to zero-extend `byte_value` (8-bit) into `RAX` and `word_value` (16-bit) into `RBX`. `MOV` was used to load `dword_value` into `ECX` (which automatically zero-extends `RCX`), load 64-bit values into `RDX`, `R8`, and `R9`, and copy register contents into `.bss` variables (`stored_byte`, `stored_word`, `stored_dword`, `stored_qword`).
* **Arithmetic (`ADD`, `SUB`, `IMUL`, `DIV`)**:
  * `ADD` computed `125 + 8 = 133` and signed `-37 + 8 = -29`.
  * `SUB` computed `125 - 8 = 117`.
  * `IMUL` computed `125 * 8 = 1000`.
  * `DIV` performed unsigned 64-bit division (`125 / 8`) after clearing `RDX` with `xor rdx, rdx` to form the 128-bit dividend `RDX:RAX`, storing the quotient (`15` from `RAX`) into `div_quotient` and remainder (`5` from `RDX`) into `div_remainder`.

### Expected vs. Actual Results
| Operation / Variable | Register / Memory Location | Expected Result (Dec) | Expected Result (Hex) | Actual Result | Status |
| :--- | :---: | :---: | :---: | :---: | :---: |
| Load & Store Byte | `RAX` / `[stored_byte]` | `42` | `0x000000000000002A` | `42` (`0x2A`) | Pass |
| Load & Store Word | `RBX` / `[stored_word]` | `4660` | `0x0000000000001234` | `4660` (`0x1234`) | Pass |
| Load & Store Doubleword | `RCX` / `[stored_dword]` | `305419896` | `0x0000000012345678` | `305419896` (`0x12345678`) | Pass |
| Load & Store Quadword | `RDX` / `[stored_qword]` | `1234605616436508552` | `0x1122334455667788` | `0x1122334455667788` | Pass |
| Addition (`125 + 8`) | `[sum_result]` | `133` | `0x0000000000000085` | `133` | Pass |
| Subtraction (`125 - 8`) | `[sub_result]` | `117` | `0x0000000000000075` | `117` | Pass |
| Multiplication (`125 * 8`) | `[mul_result]` | `1000` | `0x00000000000003E8` | `1000` | Pass |
| Division Quotient (`125 / 8`) | `[div_quotient]` | `15` | `0x000000000000000F` | `15` | Pass |
| Division Remainder (`125 % 8`) | `RDX` / `[div_remainder]` | `5` | `0x0000000000000005` | `5` | Pass |
| Signed Addition (`-37 + 8`) | `[signed_sum]` | `-29` | `0xFFFFFFFFFFFFFFE3` | `-29` | Pass |

### SASM Debugger Verification Screenshots
* **Register Inspection (`docs/screenshots/registers.png`):**
  ![SASM Registers](docs/screenshots/registers.png)
* **Memory Inspection (`docs/screenshots/memory.png`):**
  ![SASM Memory](docs/screenshots/memory.png)

---

## E. Instructions to Assemble and Run
1. Launch **SASM**.
2. Open **Settings** $\rightarrow$ **Build** and configure the required environment:
   * **Mode:** `x64`
   * **Assembler:** `NASM`
3. Open the source file `src/numeric_inspector.asm`.
4. Place a breakpoint on the `ret` instruction at the end of `main` by clicking the line number margin.
5. Select **Debug $\rightarrow$ Debug** (or press `F5`) to assemble, link, and execute the program up to the breakpoint.
6. Open **Debug $\rightarrow$ Show Registers** and **Debug $\rightarrow$ Show Memory** to inspect register values and add `.bss` variable names (`stored_byte`, `stored_word`, `stored_dword`, `stored_qword`, `sum_result`, `sub_result`, `mul_result`, `div_quotient`, `div_remainder`, `signed_sum`) to verify the outputs.

---

## F. Reflection
Completing this assignment provided practical experience with how high-level data types and arithmetic operations translate directly into x86-64 processor instructions, registers, and memory addresses. Working with `db`, `dw`, `dd`, and `dq` demonstrated how data sizes and little-endian byte ordering govern memory storage, while using `MOVZX` highlighted why smaller integers must be explicitly zero-extended when loaded into 64-bit registers.

One key technical challenge was preparing the registers for unsigned division with `DIV`. Because 64-bit `DIV` uses the combined 128-bit `RDX:RAX` pair as the dividend, failing to zero out `RDX` beforehand causes incorrect quotients or processor overflow exceptions. Unlike high-level programming languages where compilers automatically manage memory allocation, type casting, and register scheduling, assembly programming requires explicit, manual control over operand sizes and every data transfer between memory and registers.