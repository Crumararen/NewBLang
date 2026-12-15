```
THE NEW B PROGRAMMING LANGUAGE
===================================

OVERVIEW
--------

The New B Programming Language is a low-level systems programming language
based on B, the language originally developed at Bell Labs by Ken Thompson
and Dennis Ritchie. It is intended as a companion to C as an intermediate
step between assembly language and C for bootstrapping and systems development.

B32 retains a machine-oriented programming model while providing
functions, expressions, structured control flow, and automatic local
variables. Its purpose is to simplify programming above the assembly
level without introducing the complexity of a conventional type system.

Each B compiler I make, targeting different standards and platforms,
will be given its own folder in this repository.


1. THE MACHINE WORD
-------------------

All variables occupy a complete machine word. In B32, this word is
32 bits wide. FULL, DOUBLE, and FOURTH do not represent objects of
different sizes. Rather, they determine how a word may be accessed.

The intended language family is organized as follows:

    B8          B16         B32         B64         Region size
    -----------------------------------------------------------
    full        double      fourth      eighth      8 bits
                full        double      fourth      16 bits
                            full        double      32 bits
                                        full        64 bits

A FULL is always read or written as an entire word.

A DOUBLE may be accessed in either half, or as a complete word:

    d[0]        Complete 32-bit word
    d[1]        First (upper) 16-bit half
    d[2]        Second (lower) 16-bit half

A FOURTH may be accessed in any quarter, or as a complete word:

    q[0]        Complete 32-bit word
    q[1]        First (uppermost) 8-bit quarter
    q[2]        Second 8-bit quarter
    q[3]        Third 8-bit quarter
    q[4]        Fourth (lowermost) 8-bit quarter

These fractional accesses do not alter the storage size of a variable.
The same principle extends to EIGHTH in the B64 language.

Arithmetic operates on unsigned machine words and wraps on overflow.
Zero is false; any nonzero value is true.


2. SOURCE FORMAT
----------------

Keywords are lowercase. Identifiers are case-sensitive.

Indentation determines code blocks. Each statement occupies its own
line. Functions are declared by their names, followed by parentheses
containing their parameters.

For example:

    add(a, b)
        return a + b

By convention, includes appear at the beginning of a source file,
followed by defines and then global variables. Global variables of the
same access class should be grouped together generally, but this, too,
is only convention, not enforced as mandatory in this implementation.

3. DIRECTIVES AND STORAGE
-------------------------

    include
        Include a source file, header file, or library interface.

    define
        Define a constant or macro. Macros may accept arguments.

    softstack[x]:
        Declare a software stack with a capacity of x words for the
        current object. This declaration is optional and appears after
        includes and defines, but before global variables.

    reserve name[x]:
        Reserve a contiguous block of x words. The name represents the
        address of the first word in that block.

    auto
        Declare a local word initialized upon function entry. Up to six
        automatic variables may be declared in a single function.


4. MEMORY ACCESS
----------------

    byte[x]
        Read or write a single byte at memory address x.

    &x
        Obtain the address of x.

    *x
        Read or write a complete machine word at address x.


5. THE SOFTWARE STACK

    drop
        Push a value onto the software stack.

    pop
        Retrieve and remove the value at the top of the software stack.

    top
        Read the value at the top of the software stack without
        removing it.


6. CONTROL FLOW
---------------

    if (condition):
        Execute the following indented code if the condition is true.

    else:
        Execute the following indented code if the preceding condition
        is false.

    switch (value):
        Select a branch according to the supplied value.

    case (value):
        Define a matching branch within a switch. May also introduce a
        selection block independently.

    default:
        Define the branch executed when no case matches.

    for (initialization; condition; increment):
        Execute a loop in the same manner as C.

    while (condition):
        Repeat the following indented code while the condition remains
        true.

    repeat[x]:
        Repeat the following indented code x times.

    do ... while (condition):
        Execute the block at least once, repeating while the condition
        remains true.

    do ... until (condition):
        Execute the block at least once, repeating until the condition
        becomes true.

    next
        Skip to the next iteration of a for or repeat loop.

    break
        Immediately exit the innermost loop.

    goto
        Jump to a named label within the current function. Jumps may
        not cross repeat-loop boundaries.

    return
        Exit the current function and return a single word to the
        caller.


7. DESIGN PHILOSOPHY
--------------------

B32 is not intended to replace either assembly language or C. It is
intended to occupy the space between them: a small, machine-oriented
language suitable for real systems programming.

Its word-based model and direct memory access keep the representation
of data close to the underlying machine, while structured statements
and functions remove much of the repetitive work of assembly language.
```
