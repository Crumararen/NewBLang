# HBC, the Helio B Compiler. B32 source goes in, Helio assembly comes out. I'll work on a self-hosting assembler and linker later.
include "services.h"                                # This library is the interface between compiler and host, it'll be in bios prolly.
define ARENA_WORDS 27000                            # We'll start with 27k for this first implementation, just as a rough estimate.
define ARENA_BYTES (ARENA_WORDS * WORDSIZE)         # We might end up needing more or less than this, but I'm hoping to fit in 128KiB.
define LINE_WORK 8192                               # I suspect we don't need nearly this many bytes, but we'll test first.
define TOKENPAIR(i) *(tokens - (((i) >> 1) + 1)* 4) # Two token offsets per word. Bit 15 records a line increment.
softstack[0]                                        # In the end, I did not end up needing to use any soft stack instructions for this. A good thing, too,
reserve arena[ARENA_WORDS]                          # since it frees up all our work RAM essentially for the task of, y'know, compilation. Oh, right, arena
full prevline                                       # Source line number of the previously stored token
full linemap                                        # Pointer to list of token indices where source line numbers jump
full scratch                                        # Base address of our temporary line workspace
full cursor                                         # Number of bytes allocated in scratch
full buffer                                         # Address of the buffer where our current source line is read
full buckets                                        # Address of the token hash table for finding previously stored strings
full indents                                        # Address of our indentation table, we'll use that to make indent parsing easier
full indent                                         # Current byte offset into the indentation table
full states                                         # Address of the per-include preprocessing state table
full macros                                         # Pointer to the first entry in the linked list of defined macros
full protos                                         # Pointer to the first entry in the linked list of imported function prototypes
full decl                                           # Pointer to the current token being examined while parsing a C declaration
full cname                                          # Pointer to the identifier last extracted by the C type parser
full parsing                                        # Boolean indicating whether we are preprocessing or parsing
full heap                                           # Number of bytes permanently allocated starting from the beginning of the arena
full used                                           # Number of bytes allocated in the generated program's data image
full frame                                          # Size in bytes of the current function's software stack frame
full extra                                          # Distance in bytes from software SP to current frame base
full capacity                                       # Max number of words permitted on generated program's soft stack
full first                                          # Token index at which program declarations begin after includes/defines/softstack declaration
full tokens                                         # Pointer to the upper boundary of the token table
full total                                          # Total number of tokens generated during preprocessing/lexing
full pos                                            # Index of the token currently being examined by the parser
full lineno                                         # Current source line number being lexed
full symbols                                        # Base address of the symbol table
full globals                                        # Number of global variables, reservations and functions
full names                                          # Number of currently active symbol table entries
full serial                                         # Counter used to make unique assembly labels
full depth                                          # Number of outstanding hardware stack entries from codegen
full stoplabel                                      # The label to which break should jump
full again                                          # Assembly label to which next should jump
full marks                                          # Base of the program-defined label table
full marked                                         # Number of program-defined labels in the current function
full region                                         # Identifier of the current repeat region

# Alrighty. We're working basically from scratch with basically no standard libraries, so we'll have to build a little mini stdlibc,
# or well, more accurately stdlibb, from scratch. this'll make basically everything easier I, uh, think.
die(msg)                                            # report an error message and like kinda just fuckin die
    auto ln = lineno                                # wee'll need to know the current source line number for this shit
    if (parsing && pos < total)                     # gotta check we started parsing and that we ain't done yet
        ln = tokenline(pos)
    diagnostic(ln, msg)                             # Call the diagnostic function from services.h somethin's fucked
    stop()                                          # End all program execution and fuck off into the void

mem(size)                                           # basically malloc it's a memory allocator yeah i know boring af so sorry king
    auto p = arena + heap                           # find an available memory address first
    if (size > ARENA_BYTES-((total+1) >> 1)*4-heap) # check for available space. avail = arena size - token stores - heap usage.
        die("out of memory")                        # oh shit we dead. then again people do die in the arena. send the corpse to the heap.
    heap = (heap + size + 3) & 0xfffffffc           # mask to the nearest multiple of four so that all malloc does be's on ze words bounds
    return p                                        # finally, reeturn the original address and advance the heap

eq(a, b)                                            # boolean check for whether two null-term strings are identical
    while (byte[a] == byte[b])                      # While byte A and byte B match,
        if (!byte[a])                               # check first whether we are on the null terminator,
            return 1                                # and return with a success if we are,
        a = a + 1                                   # else increment our pointers,
        b = b + 1                                   # both of them, and keep looping,
    return 0                                        # until they don't match or we hit nullterm above. This also handles if nevermatch.

starts(a, b)                                        # boolean check for does string a begins with string b
    while (byte[b])                                 # while we still have b bytes remaining,
        if (byte[a] != byte[b])                     # check whether or not both bytes match,
            return 0                                # return an error if no,
        a = a + 1                                   # else we can increment our pointers,
        b = b + 1                                   # and loop till nullterm or mismatch,
    return 1                                        # and return good if all's good.

length(p)                                           # get the length of a null-terminated string
    auto i = 0                                      # this'll be our accumulator and counter/index/whatever
    while (byte[p + i])                             # if the byte we're pointing at ain't a null terminator,
        i = i + 1                                   # increment the accumulatore/counter/whateverthee fuck and loop,
    return i                                        # until we hit our nullterm, and return the number of loops we did.

has(p, c)                                           # check if the string passed to us contains a particular character
    while (byte[p])                                 # while the byte of the string we're pointing at is not the nullterm,
        if (byte[p] == c)                           # check whether or not it matches the character in c,
            return 1                                # and if so, respond positive,
        p = p + 1                                   # else increment and loop;
    return 0                                        # if we don't find a match before nullterm, return error.

readline(buf)                                       # read one complete line of source code into the buffer
    auto i = 0                                      # this will once again be our accumulator
    auto ch                                         # but this will be our character input
    while (1)                                       # alright, start an infinite loop
        ch = input()                                # get our character in
        if (!ch)                                    # if we get a null terminator in here,
            die("NULL terminator in source")        # then, uh. what the fuck?
        if (ch == 0xffffffff || ch == 10)           # check for EoF and newline,
            byte[buf + i] = 0                       # write a nullterm to our buffer,
            return i || ch == 10                    # if (i != 0) or (ch == 10), return 1, else 0. 
        if (i >= 4095)                              # if we gone over four thousand characters,
            die("line too long")                    # then i will ask again: what the fuck?
        byte[buf + i] = ch                          # If we didn't kill ourselves or fuck off into the kelp then we can
        i = i + 1                                   # increment our pointer and our accumulator and continue to loop til we do.

alpha(c)                                            # Check if this bitch can legally begin a B32 identifier rq
    return c == 95 || (c >= 65 && c <= 90) || (c >= 97 && c <= 122) # Oh that is ugly and long. eugh. fuck up my comments why don'tcha

digit(c)                                            # Check if we got an ASCII decimal digit and return a boolean
    return c >= 48 && c <= 57                       # this one is better behaved. Good boy.

# Intern token spellings. The pool grows up and the token table grows down. Two tokens occupy a single word, bit 15 of each token is our line increment.
intern(s)                                           # In any case. I got some sleep so hopefully my comments and such should be a bit less unhinged hopefully ^_^
    auto h = 0                                      # This variable serves double duty, acting initially as our hash accumulator, then as a pointer to the current bucket.
    auto i = 0                                      # As before this acts as both our character index and accumulator so we can know string length.
    auto p                                          # Pointer to an entry in the linked list
    while (byte[s + i])                             # While the byte we're pointing at is not a nullterm,
        h = (h * 33 + byte[s + i]) & 511            # Hash these bitches! Take our hash accumulator's current value, multiply by 33, add the current new byte, bitwise and, it's kinda fucked up idk i read it online
        i = i + 1                                   # Then we can increment our accumulator/index and loop until nullterm
    h = buckets + h * 4                             # Now, take the hash we just generated and point it at our bucket
    p = *h                                          # and point our pointer at the first entry stored in our bucket.
    while (p)                                       # Now. Once we've made a good pointer for our current bucket,
        if (eq(s, p + 4))                           # check whether the stored string matches our new string,
            return p + 4                            # and if so, return its address, skipping the next-entry pointer.
        p = *p                                      # Otherwise we can set our pointer to the pointer at the address stored at the point our pointer currently points at. Pointy.
    p = mem(i + 5)                                  # If we are here, then it is clear that nothing in that bucket matched.
    *p = *h                                         # Put the address of the old first entry into the first word of our new one,
    *h = p                                          # then put the address of the new entry in th bucket.
    while (i)                                       # Now, since we already know the length,
        i = i - 1                                   # we can just copy the string backwards,
        byte[p + 4 + i] = byte[s + i]               # incrementing back through and copying th charactr past the four byts
    return p + 4                                    # we rsrveed for our link... Shit. my E key donee brok. grrr. gotta ordr a nw kyboard.

# Store discontinuities separately so include boundaries and skipped
# lines keep exact diagnostics. Only errors need a line lookup.
tokenline(i)                                        # So, which line did token i come from? We gave ourselves exactly one bit per token to remember this.
    auto p = linemap                                # Start with the most recent place where one bit wasn't enough.
    auto n                                          # We'll count ordinary line changes in n, initially zero.
    while (p && (*p & 65535) > i)                   # While the low half of this entry says the jump came AFTER our token,
        p = *(p+4)                                  # follow the second word back to an earlier jump.
    for (;;)                                        # Now work backwards from i until we find a line we know.
        if (p && (*p & 65535) == i)                 # If we've reached the token whose index is in the low half,
            return n+(*p >> 16)                     # the high half gives us its actual line. Add the changes we've counted since then and we're done.
        n = n+((TOKENPAIR(i) >> (15+((i&1)<<4)))&1) # Otherwise pick bit 15 for an even token or bit 31 for an odd one. Add that single bit to n.
        if (!i)                                     # If this was token zero,
            return n                                # there's nothing further back to check. Return the count.
        i = i-1                                     # Otherwise back up one token and try again.

add(s)                                              # Let's see how we got all that information into the table in the first place.
    auto v = (s-arena)>>2                           # s points at an interned spelling. Subtract the start of the arena and divide by four to get a word offset.
    auto p                                          # We'll need a pointer here if we have to remember a jump.
    if (lineno != prevline)                         # Did we move to another source line since the last token?
        if (lineno == prevline+1)                   # If we only moved forward one line,
            v = v | 32768                           # set bit 15. Our 27000 words fit in the other 15 bits, which is why we can get away with this.
        else                                        # If we skipped several lines or went backwards, say coming out of an include,
            p = mem(8)                              # buy two words for a line map entry.
            *p = total | (lineno<<16)               # Put this token's index in the low half and its actual line number in the high half.
            *(p+4) = linemap                        # Point the second word at our previous entry
            linemap = p                             # and make this one the new head of the list.
        prevline = lineno                           # Whichever method we used, this is now the line of the last token we stored.
    if (heap + 4 > ARENA_BYTES - (total >> 1)*4)    # The heap grows up and the token pairs grow down. Can the heap still leave us the word containing this pair?
        die("token storage exhausted")              # If they would overlap we've run out of room for tokens.
    if (total & 1)                                  # For an odd token the preceding even token already occupies the low half,
        TOKENPAIR(total) = TOKENPAIR(total)|(v<<16) # so slide our 16 bits upstairs and OR them in without disturbing it.
    else                                            # For an even token we're starting a fresh pair,
        TOKENPAIR(total) = v                        # so we can write v straight into the word, leaving the upper half clear.
    total = total + 1                               # Now count this token. The next one gets the next index.

# Scratch lists are reset after each logical line. A node holds text and next.
temp(size)                                          # A lot of what we're about to build only has to last until we finish reading one line.
    auto p = scratch + cursor                       # Start at the first unused byte of the scratch area.
    if (size > LINE_WORK - cursor)                  # If the request won't fit in the space we have left,
        die("macro workspace exhausted")            # stop before we start writing over something we meant to keep.
    cursor = cursor + size                          # Otherwise move our free offset along by exactly the number of bytes we asked for
    return p                                        # and give back the address we started with.

listnew()                                           # Make an empty list we can keep adding words to without walking the whole thing each time.
    auto p = temp(8)                                # We'll need two words for the list itself.
    *p = 0                                          # The first points at our first node. We haven't got one yet.
    *(p + 4) = p                                    # The second points at the place to WRITE the next node's address. For now that's the first word itself.
    return p                                        # Return the address of this little pair.

append(dst, s)                                      # Now let's put a spelling on the end of that list.
    auto p = temp(8)                                # Get two more words, this time for the node we're adding.
    *p = s                                          # Put the address of the spelling in the first one
    *(p + 4) = 0                                    # and zero in the second, since nothing comes after us yet.
    *(*(dst + 4)) = p                               # Fetch the address we saved in the list's second word, then write p THROUGH it. On the first trip that sets the head.
    *(dst + 4) = p + 4                              # Next time we'll want to write through this new node's second word instead. Save its address now.

skip(p)                                             # Move p along to the first thing worth reading.
    while (byte[p] && byte[p] <= 32)                # While there's still a character and its code is no higher than a space,
        p = p + 1                                   # step over it.
    return p                                        # Return the new position, which might be the terminator.

directive(p, s)                                     # Check whether the line at p starts with the directive named by s.
    if (!starts(p, s))                              # If the first few bytes don't even match,
        return 0                                    # we can rule that out immediately.
    p = p + length(s)                               # Otherwise look at the character just past the part that matched.
    return !alpha(byte[p]) && !digit(byte[p])       # It can't continue an identifier. We'd hate to read include in the middle of a variable called included.

wordend(p)                                          # Assuming p points at the start of one token, where would the next one start if there were no spaces?
    auto c = byte[p]                                # Keep the first byte handy
    auto q = p + 1                                  # and start looking one byte past it.
    if (alpha(c) || digit(c))                       # If we began with a letter, underscore or digit,
        while (alpha(byte[q]) || digit(byte[q]))    # keep taking those same kinds of characters
            q = q + 1                               # until q points at something else.
    else                                            # For anything else we need to decide whether we're inside quotes.
        if (c == 34)                                # If the first byte was a double quote,
            while (byte[q] != 34)                   # keep going until we run into its mate.
                if (byte[q] == 92)                  # If we find a backslash,
                    q = q + 1                       # step past it so the next quote, if there is one, won't end our string.
                if (!byte[q])                       # If we reach the nullterm before finding the closing quote,
                    die("unclosed string")          # report the unfinished string.
                q = q + 1                           # Move past the character we just checked, escaped or otherwise.
            q = q + 1                               # Once we do find the closing quote, include it in the token too.
        else                                        # That leaves punctuation and operators.
            if ((byte[q] == 61 && has("=!<>", c)) || (byte[q] == c && has("<>&|", c)))  # Look for an equals sign after =, !, < or >, or a doubled angle bracket, ampersand or vertical bar.
                q = q + 1                           # If we got a pair, count the second byte too.
    return q                                        # Give back the first address that doesn't belong to the token.

tokenize(p, cmacro)                                 # Break this line into a temporary list. cmacro tells us whether we're reading a definition from a C header.
    auto dst = listnew()                            # Start with an empty destination.
    auto q                                          # q will tell us where to resume reading,
    auto end                                        # end will tell us where to cut off the spelling,
    auto last                                       # and last will hold the character we briefly overwrite there.
    while (1)                                       # Keep taking tokens until we get to the end or a comment.
        p = skip(p)                                 # Skip the whitespace before this one.
        if (!byte[p]||byte[p]==35||starts(p,"//"))  # If we see a nullterm, a hash or two slashes,
            return *dst                             # give back the first node of the list we've made so far.
        q = wordend(p)                              # Find the byte just after our token.
        end = q                                     # Ordinarily that's also where the spelling ends.
        if (cmacro)                                 # If this came from a C macro,
            if (byte[p] == 92)                      # a backslash here would ask us to continue on another line,
                die("multiline C macro unsupported")# which this reader doesn't support.
            if (digit(byte[p]))                     # For a number in a C header...
                while (end > p && has("uUlL", byte[end - 1]))  # ...okay, I give up. long shit it is. Fuckin annoying... these are pretty. Anyways.
                    end = end - 1                   # While the last letter looks like an unsigned or long suffix, back up the spelling boundary by a byte.
                if (q - end > 2)                    # If we've taken off more than two letters,
                    die("invalid integer suffix")   # reject the suffix.
        last = byte[end]                            # Remember the byte at the cut,
        byte[end] = 0                               # replace it with a null so intern sees just this spelling,
        append(dst, intern(p))                      # then append the address of the permanent copy to our temporary list.
        byte[end] = last                            # Put the byte back so the original line is intact
        p = q                                       # and resume at q, past any suffix we left out.

# Macro record fields are name, next, function flag, parameters, body, busy.
macrofind(s)                                        # Find the macro with this interned name.
    auto m = macros                                 # Pick up the head of the definition list.
    while (m)                                       # While we still have a candidate,
        if (*m == s)                                # compare the two addresses. intern made identical spellings share an address for us.
            return m                                # If they're the same, give back this macro record.
        m = *(m + 4)                                # Otherwise follow its second word to the next one.
    return 0                                        # A zero address means we didn't find it.

copylist(p)                                         # We want to keep this list after we reset scratch. The spellings already live in permanent storage.
    auto head = 0                                   # Begin with no first node.
    auto tail = &head                               # Point tail at the variable that's waiting for that first address.
    while (p)                                       # For each temporary node,
        *tail = mem(8)                              # allocate a permanent node and write its address through tail.
        *(*tail) = *p                               # Follow that new address and put the old spelling pointer in its first word.
        tail = *tail + 4                            # Aim tail at the next link of the node we just made. Fresh arena words start at zero.
        p = *(p + 4)                                # Advance along the temporary list.
    return head                                     # Return the permanent copy's head.

paramindex(args, s)                                 # Is this spelling the name of a parameter? If it is, which one?
    auto i = 1                                      # Start counting at one so zero can mean we didn't find it.
    while (args)                                    # While there are still parameter names,
        if (*args == s)                             # compare the interned address with the one we want.
            return i                                # If it matches, return its position.
        args = *(args + 4)                          # Otherwise follow the link
        i = i + 1                                   # and count one more position.
    return 0                                        # We ran out of parameters without finding that name.

isword(p, s)                                        # Sometimes we know the text we're looking for but we don't have an interned pointer for it.
    return p && eq(*p, s)                           # Make sure a node exists before we fetch its spelling and compare the actual characters.

newmacro(p, header)                                 # We've read define. p should now be pointing at the name we're about to teach the compiler.
    auto m = mem(24)                                # Reserve six words permanently for the definition.
    auto args = listnew()                           # Collect any parameter names in a temporary list first.
    auto v                                          # Let v walk the tokenized definition.
    auto q                                          # We'll borrow q to trim a possible final semicolon.
    if (header && has(p, 35))                       # If a C definition contains a hash anywhere,
        die("unsupported # in C macro")             # stop here. This importer doesn't implement C's stringification or token pasting.
    if (!alpha(byte[p]))                            # If the first byte can't start a name,
        die("macro name expected")                  # tell the programmer we're missing a macro name.
    *(m + 8) = byte[wordend(p)] == 40               # Look for an opening parenthesis immediately after the name BEFORE throwing away the spaces. F(x) and F (x) differ here.
    v = tokenize(p, header)                         # Now we can safely split the line into tokens.
    *m = *v                                         # The spelling in our first node is the macro's name.
    if (macrofind(*m) || eq(*m, "WORDSIZE") || eq(*m, "byte") || eq(*m, "reserve"))  # If we already know it, or it's WORDSIZE, byte or reserve,
        die("duplicate or reserved macro")          # don't let the new definition take over that name.
    v = *(v + 4)                                    # Advance past the name.
    if (*(m + 8))                                   # If we spotted that opening parenthesis earlier,
        v = *(v + 4)                                # move past it as well.
        if (!isword(v, ")"))                        # Unless the next token already closes the list,
            while (1)                               # take the parameter names one at a time.
                if (!v || !alpha(byte[*v]) || paramindex(*args, *v))  # If we're out of tokens, the name starts wrong or we've already used it,
                    die("invalid macro parameter")  # stop with a bad parameter.
                append(args, *v)                    # Add the spelling to our list of formal parameters.
                v = *(v + 4)                        # Move on to what follows that name.
                if (!isword(v, ","))                # If it isn't a comma,
                    break                           # we've read our last parameter.
                v = *(v + 4)                        # Otherwise step over the comma to the next name.
        if (!isword(v, ")"))                        # We should now be looking at the closing parenthesis.
            die("expected ) in define")             # Complain if it's missing.
        v = *(v + 4)                                # Step beyond it to the first token of the replacement.
        *(m + 12) = copylist(*args)                 # Keep a permanent copy of the parameter list in word four.
    if (!header)                                    # For our own B definitions,
        q = &v                                      # start with the address of the variable holding the first replacement node.
        while (*q && *(*q + 4))                     # While the node we're pointing at has a successor,
            q = *q + 4                              # move to the address of its next link. This gives us a way to change the link leading INTO the last node.
        if (isword(*q, ";"))                        # If that last node is a semicolon,
            *q = 0                                  # cut it off, even if it was the only node.
    *(m + 16) = copylist(v)                         # Copy the remaining replacement tokens into permanent storage.
    *(m + 4) = macros                               # Link our definition to the previous head
    macros = m                                      # and make it the first one macrofind will check.

# Expand actuals once, then substitute their tokens at every parameter use.
arguments(m, at, level, args)                       # at points at the caller's cursor. We'll move it past the whole invocation before returning.
    auto p = *(*at + 4)                             # Follow the opening parenthesis to the first token inside it.
    auto formal = *(m + 12)                         # Get the first parameter we promised to fill.
    auto nest = 0                                   # Count any additional pairs of parentheses inside the arguments.
    auto part = p                                   # Remember where the current argument starts even while p is looking for its end.
    auto result                                     # We'll collect its expansion in result.
    if (!formal && isword(p, ")"))                  # If there are no parameters and we're already at the closing parenthesis,
        *at = *(p + 4)                              # move the caller's cursor just past it
        return 0                                    # and we're done with an empty argument list.
    while (p)                                       # Otherwise go through the tokens in the call.
        if (!nest && (isword(p, ",") || isword(p, ")")))  # At our own nesting level a comma or a closing parenthesis ends one argument.
            if (!formal)                            # If there's no corresponding parameter left,
                die("too many macro arguments")     # we've been given too many arguments.
            result = listnew()                      # Make an empty list for this argument.
            expand(part, result, level + 1, p)      # Expand everything from part up to, but excluding, the separator at p.
            *args = *result                         # Save the first node of that result in the current argument slot.
            args = args + 4                         # Move ahead one word to the next slot
            formal = *(formal + 4)                  # and follow the formal parameter list in step with it.
            if (isword(p, ")"))                     # If that separator closed the whole invocation,
                if (formal)                         # but there's still a parameter to fill,
                    die("missing macro argument")   # we didn't get enough arguments.
                *at = *(p + 4)                      # Otherwise give the caller back the first token after the close
                return 0                            # and finish reading the call.
            part = *(p + 4)                         # For a comma the next argument begins one node beyond it.
        else                                        # If we didn't hit an outer separator,
            nest = nest + isword(p, "(") - isword(p, ")")  # add one for an opening parenthesis, subtract one for a closing one and leave the depth alone for anything else.
        p = *(p + 4)                                # Move to the next token.
    die("unterminated macro call")                  # Running out here means we never closed the call.

replacebody(m, at, level, dst)                      # Let's turn the saved definition into the particular list of words this invocation needs.
    auto p = *(m + 12)                              # Start at the first formal parameter.
    auto args                                       # We'll keep a table of pointers to the expanded arguments.
    auto body = listnew()                           # Build the substituted body separately so we can expand it again afterwards.
    auto i                                          # Use i for the position of a matching parameter
    auto v                                          # and v to walk its actual argument.
    args = temp(0)                                  # Asking for zero bytes gives us the current free address without moving it. That's the beginning of our table.
    while (p)                                       # For every formal parameter,
        temp(4)                                     # advance the scratch cursor by one word
        p = *(p + 4)                                # and move to the next parameter.
    if (*(m + 8))                                   # If the macro takes parentheses,
        arguments(m, at, level, args)               # let arguments fill those slots and advance the caller past the invocation.
    p = *(m + 16)                                   # Now reuse p to walk the saved replacement body.
    while (p)                                       # For every token in that body,
        i = paramindex(*(m + 12), *p)               # look for its spelling in the list of formal names.
        if (i)                                      # If we got a position back,
            v = *(args + (i - 1) * 4)               # subtract one from the one-based position, multiply by four and fetch the list at that byte offset.
            while (v)                               # While the argument still has tokens,
                append(body, *v)                    # copy each spelling into our replacement list
                v = *(v + 4)                        # and follow its link.
        else                                        # If the token wasn't a parameter,
            append(body, *p)                        # use the spelling from the definition itself.
        p = *(p + 4)                                # Go on to the next word of the definition.
    *(m + 20) = 1                                   # Mark this macro busy so we won't call ourselves indefinitely through the replacement.
    expand(*body, dst, level + 1, 0)                # Expand the substituted list into our caller's destination, one level deeper.
    *(m + 20) = 0                                   # Now that we've come back, let the next occurrence use this macro again.

expand(p, dst, level, limit)                        # Expand a stretch of tokens into dst. A nonzero limit lets us stop just before an argument separator.
    auto m                                          # Keep the current macro record here
    auto s                                          # and the current spelling here.
    if (level > 64)                                 # If these expansions have taken us more than 64 levels deep,
        die("macro expansion too deep")             # stop before we go any farther.
    while (p != limit)                              # Keep reading until we reach the supplied boundary.
        s = *p                                      # Hold onto the spelling
        p = *(p + 4)                                # and advance p so we can see whether a parenthesis follows.
        m = macrofind(s)                            # Find the corresponding definition, if any.
        if (eq(s, "WORDSIZE"))                      # If the name is WORDSIZE,
            append(dst, intern("4"))                # substitute the spelling of four, the number of bytes in a Helio B word.
        else                                        # For other names,
            if (!m || *(m + 20) || (*(m + 8) && !isword(p, "(")))  # if there's no definition, it's already expanding, or it needs parentheses and none follow,
                append(dst, s)                      # pass the spelling through unchanged.
            else                                    # Otherwise we have an invocation.
                replacebody(m, &p, level, dst)      # Give replacebody the address of p so it can skip over any arguments it consumes.

expanded(p)                                         # Here's the short version for a whole B line.
    auto result = listnew()                         # Make a destination list,
    expand(tokenize(p, 0), result, 0, 0)            # tokenize the line under B rules and expand it from level zero all the way to the end,
    return *result                                  # then return the resulting head pointer.

# A prototype stores spelling, next, signature, variadic flag and visibility.
prototype(s)                                        # Have we been told about this C function yet?
    auto p = protos                                 # Start with the last prototype we added
    while (p)                                       # and so long as we've got one to look at,
        if (eq(*p, s))                              # compare its name to the one we're looking for.
            return p                                # If that's it, give us the whole record.
        p = *(p + 4)                                # Otherwise the second word tells us where the previous one went.
    return 0                                        # Ran out of prototypes.

registerproto(s, sig, var)                          # Alright, let's tell the compiler about one.
    auto p = prototype(s)                           # First, did somebody beat us to it?
    if (p)                                          # If so,
        if (!eq(*(p + 8), sig) || *(p + 12) != var) # did they agree with us on both the signature AND whether it takes extra arguments?
            die("conflicting C signatures")         # Because we can't very well use two different calling sequences for the same name.
        return 0                                    # If we agree, one's plenty.
    p = mem(20)                                     # Otherwise get five words,
    *p = s                                          # one for the name,
    *(p + 4) = protos                               # one to point back to the old head of the list,
    *(p + 8) = sig                                  # one for the address of the signature string,
    *(p + 12) = var                                 # one to remember whether the argument list can go on,
    *(p + 16) = total                               # and one for how many B tokens we'd seen when we imported it.
    protos = p                                      # Now start all subsequent searches here.

checkproto(s, n, def, where)                        # Why did we bother recording that last one?
    auto p = prototype(s)                           # Well, we can look up a prototype now,
    auto fixed                                      # and work out how many arguments we're obliged to supply,
    if (!p || (!def && *(p + 16) > where))          # but we may have read the header AFTER the call we're currently compiling.
        if (!def)                                   # If we're actually calling an external function,
            die("missing prior header import")      # that's too late.
        return 0                                    # A B definition on its own is perfectly fine though.
    fixed = length(*(p + 8)) - 1                    # The first character describes the return value. All the others are parameters.
    if ((def && *(p + 12)) || n < fixed || (!*(p + 12) && n != fixed))  # We can't define a variadic B function here, drop required arguments, or add extras to a fixed list.
        die("arity disagrees with header")          # So complain if we tried any of the three.

ctake(s)                                            # Let's work our way along a C declaration one token at a time.
    if (!isword(decl, s))                           # If this isn't what we asked for,
        return 0                                    # leave it there for somebody else to try.
    decl = *(decl + 4)                              # Otherwise advance to the next link
    return 1                                        # and let the caller know we took it.

cneed(s)                                            # Same thing, except this time we HAVE to have it.
    if (!ctake(s))                                  # If we didn't get it,
        die("unsupported C declarator")             # we've run into a declaration we don't know how to read.

qualifier()                                         # Do we have a qualifier in the way?
    return ctake("const") || ctake("volatile") || ctake("restrict")  # Take whichever one we find. The short circuit means we only take one per call.

# Now, this function is actually pretty useful and mildly important for C interoperability. The question, you see, is..
ctypeword()                                         # How much do we actually have to know about a C type to pass it through B?
    auto sign = 0                                   # Keep track of signed and unsigned,
    auto base = 0                                   # the basic type,
    auto lng = 0                                    # whether we've already seen a long,
    auto ptr = 0                                    # and whether all we're getting out of this is an address.
    auto s                                          # We'll want the spelling we had BEFORE we advanced decl.
    cname = 0                                       # Also forget the previous name. C lets us leave parameter names out.
    while (decl)                                        # While there's still something to read,
        s = *decl                                       # save that spelling,
        if (!qualifier())                               # and unless we just ate a qualifier,
            if (ctake("signed") || ctake("unsigned"))   # see whether we've specified a sign.
                if (sign)                               # If we'd already specified one,
                    die("duplicate sign specifier")     # even if it's the same one, that's twice.
                sign = 1 + eq(s, "unsigned")                    # So 0 is unspecified, 1 signed and 2 unsigned. There's that saved spelling.
            else                                                # Failing that,
                if (ctake("long"))                              # did we find a long?
                    if (lng)                                    # If so, was there another long before it?
                        die("64-bit values require a wrapper")  # We'd need two words for that by value. Leave that to a C wrapper.
                    lng = 1                                     # Remember the first long.
                else                                            # Otherwise try the base types we recognize.
                    if (ctake("int") || ctake("void") || ctake("char") || ctake("short") || ctake("float") || ctake("double") || ctake("struct"))  # T-T
                        if (base)                               # Did we already have one?
                            die("unsupported C type")           # We don't know what to make of two base types.
                        base = byte[s]                          # The initial will do for the checks we're about to make.
                        if (eq(s, "struct"))                    # If this was a struct,
                            if (!decl || !alpha(byte[*decl]))   # there ought to be a name following it,
                                die("expected struct tag")      # so object if there isn't one,
                            decl = *(decl + 4)                  # and walk right past the tag. We're only going to handle pointers to these.
                    else                                        # If none of those matched,
                        break                                   # leave the token alone and quit looking for type words.
    if (!base && !sign && !lng)                                 # If all we got out of that loop was qualifiers or nothing at all,
        die("unsupported C type or missing prototype")          # we still don't have a type.
    while (ctake("*") || qualifier())                           # Now eat the stars and any qualifiers mixed in with them.
        ptr = 1                                                 # One star or twelve, we're passing one address.
    ctake("__cdecl")                                            # Allow the calling convention to be spelled out here too.
    if (decl && alpha(byte[*decl]))                             # If the next thing looks like a name,
        cname = *decl                                           # save it for whoever asked us to read the type
        decl = *(decl + 4)                                      # and move past it.
    if (ptr)                                                    # Now if we're dealing with a pointer,
        return 112                                              # give back a 'p'. This is why we could get away with skipping the struct tag.
    if (base == 118 && !lng && !sign)                       # An ordinary void
        return 118                                          # gets a 'v'. We'll check where that's allowed in a moment.
    if (base && base != 105)                                # If we have an explicit base left over and it isn't 'i' for int,
        die("C value requires a word-sized wrapper")        # we don't pass that directly through this interface.
    if (sign == 2)                                      # Did we specifically ask for unsigned?
        return 117                                      # Then give back a 'u'.
    return 105                                          # Otherwise it's an 'i', including the case where all we said was long.

declaration(head)                                       # Let's put those individual letters together into a whole prototype.
    auto id                                             # We'll want the function name again after we've read the parameters.
    auto count = 0                                      # We haven't read any yet,
    auto var = 0                                        # nor have we encountered an ellipsis.
    auto sig = temp(132)                                # Get some scratch space for the return letter, up to 128 parameters and a nullterm.
    decl = head                                         # Start reading at the first token we saved.
    ctake("extern")                                     # Allow an extern out front,
    ctake("__cdecl")                                    # and a __cdecl,
    byte[sig] = ctypeword()                             # then put the result type in the very first byte.
    id = cname                                          # Save the name NOW. The next ctypeword will clear it.
    if (!id || length(id) > 63 || starts(id, "__b"))    # If we didn't get a usable name, or it belongs to the compiler,
        die("expected C function prototype")            # this won't do for a function.
    cneed("(")                                          # Start the argument list.
    if (isword(decl,"void") && isword(*(decl + 4),")")) # There's one special case we can settle by looking one token ahead.
        ctake("void")                                   # If void is all that's in there, take it and leave count at zero.
    else                                                # Otherwise
        while (1)                                       # let's read a parameter at a time.
            if (count && ctake("."))                    # If we've had at least one and now we've got a dot,
                cneed(".")                              # there had better be a second
                cneed(".")                              # and a third.
                var = 1                                 # Remember that the caller can supply more arguments
                break                                   # and that's the end of what the prototype can tell us about them.
            if (count >= 128)                           # Are we out of room?
                die("too many C parameters")            # Stop before writing past our limit.
            count = count + 1                           # Count this one. That conveniently puts us past the return letter.
            byte[sig + count] = ctypeword()             # Write the next type right there.
            if (byte[sig + count] == 118)               # If we got a bare void here,
                die("use (void) for zero arguments")    # we already handled the one place that was allowed.
            if (!ctake(","))                            # No comma?
                break                                   # Then we're done with parameters.
    cneed(")")                                      # Make sure we actually reached the closing parenthesis.
    if (decl)                                       # The semicolon was taken off before we got here,
        die("expected end of declaration")          # so there shouldn't be anything left.
    byte[sig + count + 1] = 0                       # Terminate our little string
    registerproto(id, intern(sig), var)             # and give it a permanent home before the scratch space gets reused.

# Built-ins use the same signature checks as file declarations.
catalog(p)                                          # We can get to exactly the same point starting with one long string.
    auto s                                          # We'll need the start of a name,
    auto sig                                        # the start of its signature,
    auto var                                        # and somewhere to remember a plus sign.
    while (byte[p])                                 # Until we run out of entries,
        s = p                                       # remember where this name starts
        while (byte[p] != 58)                       # and look for the colon
            p = p + 1                               # one byte at a time.
        byte[p] = 0                                 # Turn that colon into a nullterm. We've just made a string out of the name.
        sig = p + 1                                 # The signature starts one byte further along.
        var = byte[sig] == 43                       # A leading plus means we can take extra arguments.
        sig = sig + var                             # Since that comparison gave us either zero or one we can just add it to skip the plus.
        while (byte[p + 1] != 32)                   # Now look one character ahead for the space separating entries,
            p = p + 1                               # leaving p on the last character before it.
        byte[p + 1] = 0                             # Borrow that space for another nullterm.
        registerproto(intern(s), intern(sig), var)  # Intern both strings while they're still separate and register them as usual.
        byte[sig - var - 1] = 58                    # Back up over the optional plus to put our colon back,
        byte[p + 1] = 32                            # put the space back,
        p = p + 2                                   # then step over both the last letter and the space to the next name.

builtin(path)                                       # Alright, so. I hate this goddamn section.
    if (eq(path, "stdio.h"))                        # It's necessary. Pretty dang important for C interoperability. It's... It's just so ugly, though....                                                                                                                                                                                 The real comments are over here sis
        catalog("getchar:i putchar:ii puts:ip printf:+ip fprintf:+ipp sprintf:+ipp scanf:+ip fscanf:+ipp sscanf:+ipp fopen:ppp fclose:ip fgets:ppip fgetc:ip fputc:iip fputs:ipp ferror:ip feof:ip fflush:ip fread:upuup fwrite:upuup fseek:ipii ftell:ip rewind:vp clearerr:vp perror:vp remove:ip rename:ipp ungetc:iip tmpfile:p ")  # This section basically teaches us how to interact with functions from the C standard libraries.
        return 1                                    # ngh....                                                                                                                                                                                                                                                                             Take printf from this section, for example.
    if (eq(path, "stdlib.h"))                       # help...                                                                                                                                                                                                                                                                             Plus allows more arguments, i is returnval and p is format string.
        catalog("exit:vi abort:v malloc:pu calloc:puu realloc:ppu free:vp atoi:ip atol:ip strtol:ippi strtoul:uppi abs:ii labs:ii rand:i srand:vu getenv:pp system:ip ")                                                                                                                                                                # Malloc gives us back a pointer for an unsigned size, 
        return 1                                    # save me...                                                                                                                                                                                                                                                                          free takes the pointer back and returns nothing,
    if (eq(path, "string.h"))                       # god, it's so bad...                                                                                                                                                                                                                                                                 and memcpy gives us back a pointer, takes two pointers and wants the byte count last.
        catalog("strlen:up strcmp:ipp strncmp:ippu strchr:ppi strrchr:ppi strstr:ppp strcpy:ppp strncpy:pppu strcat:ppp strncat:pppu memcpy:pppu memmove:pppu memset:ppiu memcmp:ippu memchr:ppiu strtok:ppp strerror:pi strspn:upp strcspn:upp strpbrk:ppp ")                                                                          # Actually a pretty useful section, isn't it?
        return 1                                    # why does it have to be so long...                                                                                                                                                                                                                                                   Too bad it's so horridly ugly.
    if (eq(path, "ctype.h"))                        # i mean i literally made the language, i could make this better...                                                                                                                                                                                                                   Plus, every single C standard library function seems to just Do Its Own Shit.
        catalog("isalnum:ii isalpha:ii iscntrl:ii isdigit:ii isgraph:ii islower:ii isprint:ii ispunct:ii isspace:ii isupper:ii isxdigit:ii tolower:ii toupper:ii ")                                                                                                                                                                     # *sigh...* At least these all agree. One int in, one int out. Simple shit.
        return 1                                    # but i am unfortunately entirely too lazy to figure out how to do multiline code, and want to keep the implementation of all this as simple as can be... So, i shall not.                                                                                                            In any case, I want to move on and pretend these aren't even here, so.
    return 0                                        # theeeree. jesus. hated that. let us please never repeat that again.

cleanline(p, state)                                 # Let's get the comments out of a C header without gluing the words on either side together.
    auto quote = 0                                  # We'll start outside a string.
    while (byte[p])                                 # Go through the line a byte at a time.
        if (*state)                                 # Now we might still be in a comment from six lines ago.
            if (starts(p, "*/"))                    # If we've finally found the end,
                *state = 0                          # tell the next iteration we're out,
                byte[p] = 32                        # blank out the star
                p = p + 1                           # and move onto the slash.
            byte[p] = 32                            # Blank this byte either way. That takes care of the entire inside of the comment too.
        else                                        # Outside a comment,
            if (quote)                              # are we in a string?
                if (byte[p] == 92 && byte[p + 1])   # If this is a backslash with something after it,
                    p = p + 1                       # skip that something. An escaped quote would otherwise end the string.
                else                                # Failing that,
                    if (byte[p] == 34)              # if this IS a quote,
                        quote = 0                   # we're back outside.
            else                                    # And if we weren't in a string either,
                if (starts(p, "//"))                # two slashes mean
                    byte[p] = 0                     # we can end the line right here
                    return 0                        # and go home.
                if (starts(p, "/*"))                # A slash and a star mean
                    *state = 1                      # we'll have to remember we're in a comment,
                    byte[p] = 32                    # replace the slash with a space,
                    p = p + 1                       # advance to the star
                    byte[p] = 32                    # and do the same to it.
                if (byte[p] == 34)                  # If we found an opening quote,
                    quote = 1                       # start protecting the contents of the string.
        p = p + 1                                   # On to the next byte.

# A header frame owns its comment state, guards and pending prototype.
guard(p, state)                                     # Should we be reading this part of the header at all?
    auto d = *(state + 4)                           # Get our current nesting depth
    auto flags = state + 16                         # and the address of the first byte of flags.
    auto neg = directive(p, "ifndef")               # Remember if we're asking whether something ISN'T defined.
    auto v                                          # We'll need a token list for its name.
    if (neg || directive(p, "ifdef"))               # Either way, if we're opening a conditional,
        if (d == 64)                                # do we already have 64 of them open?
            die("conditional nesting too deep")     # That's all the levels we've allowed for.
        v = tokenize(p + 5 + neg, 0)                # Skip five letters for ifdef and one more for ifndef, then split up what's left.
        if (!v || *(v + 4) || !alpha(byte[*v]))     # We want exactly one token and it ought to start like an identifier.
            die("expected macro name")              # Anything else and we don't have a usable guard.
        byte[flags + d + 1] = (byte[flags + d] & 1) && ((macrofind(*v) != 0) != neg)  # The parent has to be active too. Comparing the lookup result against neg flips it for ifndef.
        *(state + 4) = d + 1                        # Now make that new flag byte the current one.
    else                                            # Otherwise
        if (directive(p, "else"))                   # are we looking at the other half of a conditional?
            if (!d || (byte[flags + d] & 2))        # We need an open conditional and we can't have had its else already.
                die("unexpected #else")             # Complain if either went wrong.
            byte[flags + d] = 2 | ((byte[flags + d - 1] & 1) && !byte[flags + d])  # Set bit one to remember the else. Turn bit zero on only if the parent was active and the first half wasn't.
        else                                        # Otherwise
            if (directive(p, "endif"))              # if we're closing a conditional,
                if (!d)                             # make sure we actually opened one
                    die("unexpected #endif")        # before we try to go up a level.
                *(state + 4) = d - 1                # Going back one byte gives us the parent's flags exactly as we left them.
            else                                    # Anything else?
                if (directive(p, "if") || directive(p, "elif"))  # If it's one of the forms that would require evaluating a C expression,
                    die("only #ifdef and #ifndef supported")  # explain the limitation here.
                return 0                            # Otherwise we didn't handle this directive.
    return 1                                        # We did handle it, so the caller can quit looking.

headerline(p, state, level)                         # So here's a line out of a .h file.
    auto v                                          # We'll walk the expanded tokens with v,
    auto tail                                       # keep the address of the link we're about to fill in here,
    auto node                                       # and the address of the new entry here.
    cleanline(p, state)                             # First get rid of the comments,
    p = skip(p)                                     # then walk past the whitespace that may have left us with.
    if (byte[p] == 35)                              # A hash at the front means we've got a directive.
        p = skip(p + 1)                             # Step over it and any more whitespace.
        if (guard(p, state) || !(byte[state + 16 + *(state + 4)] & 1))  # Process the guards FIRST. Otherwise how would we ever get back out of a section we're skipping?
            return 0                                # If that settled it we're done with this line.
        if (directive(p, "include"))                # Did this header ask for another one?
            insert(skip(p + 7), 0, level, 1)        # Hand off everything past include and tell insert we're coming from C.
            return 0                                # Resume here on the next line.
        if (directive(p, "define"))                 # Did it define something?
            newmacro(skip(p + 6), 1)                # Pass along the rest of the line in C mode.
            return 0                                # That takes care of the definition.
        die("unsupported C directive")              # We're out of directives we understand.
    if (!(byte[state + 16 + *(state + 4)] & 1))     # If this is ordinary text in a disabled section,
        return 0                                    # ignore the whole line.
    v = expanded(p)                                 # Otherwise expand the macros
    while (v)                                       # and work through what came out.
        if (isword(v, ";"))                         # Did we reach a semicolon?
            if (*(state + 8))                       # If we've accumulated anything since the last one,
                declaration(*(state + 8))           # we can finally read it as a declaration.
                *(state + 8) = 0                    # Clear the head of the list
                *(state + 12) = state + 8           # and point the tail back at that empty head.
        else                                        # If we're still collecting tokens,
            if (isword(v, "{") || isword(v, "}"))   # watch for braces.
                die("expected prototypes only")     # We have no business importing a function body here.
            tail = *(state + 12)                    # Find the empty link we left for ourselves.
            node = mem(8)                           # Get a permanent node because this declaration could carry on over several lines.
            *node = *v                              # Keep the spelling,
            *tail = node                            # fill in that empty link
            *(state + 12) = node + 4                # and remember where the new empty link is.
        v = *(v + 4)                                # Next token.


insert(p, base, level, fromc)                       # Let's go and read another file in the middle of reading this one.
    auto quoted = byte[p] == 34                     # Did they put the filename in quotes?
    auto end = p + 1                                # Start looking for the end just past the opening character.
    auto closer = 62                                # Assume we're looking for a greater-than sign for now.
    auto tail                                       # We'll check what comes AFTER the name too.
    auto h                                          # We'll need to decide which language we're reading.
    auto old = lineno                               # Save our place in the file we're leaving.
    if (level >= 32)                                # If we've gone down 32 levels already,
        die("include nesting exceeds 32")           # stop here.
    if (!quoted && byte[p] != 60)                   # If we didn't get a quote or a less-than sign,
        die("expected include path")                # we haven't got the start of a path.
    p = p + 1                                       # Step onto the first character of the name.
    if (quoted)                                     # If we opened with a quote,
        closer = 34                                 # we'll close with one too.
    while (byte[end] && byte[end] != closer)        # Until we find that or run out of line,
        end = end + 1                               # advance our end pointer.
    if (!byte[end] || p == end)                     # No closing delimiter or nothing between the two?
        die("bad include path")                     # Neither gives us a usable filename.
    tail = skip(end + 1)                            # Look past the closing delimiter.
    if (byte[tail] == 59)                           # If there's a semicolon there,
        tail = skip(tail + 1)                       # allow that too.
    if (byte[tail] && byte[tail] != 35 && !starts(tail, "//"))  # If there's still something there and it doesn't look like a comment,
        die("extra include text")                   # what's it doing after our filename?
    byte[end] = 0                                   # Turn the filename into a string in place.
    if (!quoted && builtin(p))                      # For angle brackets we get first crack at supplying a built-in interface.
        return 0                                    # If we knew it, we don't even have to open a file.
    h = end - p >= 2 && byte[end - 2] == 46 && (byte[end - 1] | 32) == 104  # Check for a dot and an h at the end. Setting bit five lets an uppercase H through too.
    if (fromc && !h)                                # If we're already in a C header and this isn't another header,
        die("C headers may include only .h interfaces")  # don't let it start injecting B code.
    if (!pp_open(p, quoted))                        # Ask the file service to open it, remembering which delimiters we used.
        die("cannot open include or recursive source")  # We couldn't get in. One possibility is we're already reading it.
    lineno = 0                                      # The first line we read will increment this to one.
    readfile(base, level + 1, h)                    # Go down one level, carrying along the indentation and our choice of reader.
    pp_close()                                      # Close this file
    lineno = old                                    # and restore the line number we left behind.

sourceline(p, base, level)                          # Back in B now. How far in does this line start?
    auto k = base                                   # We might have included this file INSIDE a block, so start there.
    auto v                                          # We'll need the list of expanded tokens
    auto last                                       # and the spelling of the last one we added.
    while (byte[p] == 32 || byte[p] == 9)           # For each leading space or tab,
        k = k + 1 + 3 * (byte[p] == 9)              # count one column, plus three more if it's a tab,
        p = p + 1                                   # and move on a byte.
    if (directive(p, "include"))                    # If this is an include,
        insert(skip(p + 7), k, level, 0)            # the file we're about to read inherits that indentation.
        return 0                                    # We don't need an include token ourselves.
    if (directive(p, "define"))                     # Likewise if this is a define,
        newmacro(skip(p + 6), 0)                    # save the macro in B mode
        return 0                                    # and leave the line out of the program.
    v = expanded(p)                                 # See what's left after expansion.
    if (!v)                                         # Nothing?
        return 0                                    # Then don't let a blank line close a block.
    if (k > *(indents + indent))                    # Are we further in than the last line of actual code?
        indent = indent + 4                         # Move up a word in our stack of indentations.
        if (indent >= 512)                          # If that takes us out of our 512 bytes,
            die("indentation limit")                # we're nested too deeply.
        *(indents + indent) = k                     # Write down the actual column we landed on
        add(intern("{"))                            # and put an opening brace in the token stream for the parser.
    else                                            # If we stayed level or came back out,
        while (k < *(indents + indent))             # then for as many levels as we've come out of,
            indent = indent - 4                     # go back one entry
            add(intern("}"))                        # and close one block.
        if (k != *(indents + indent))               # Did we actually land on a column we remembered?
            die("bad indentation")                  # If we went from eight spaces back to six and only ever used four and eight we've got a problem.
    while (v)                                       # Now for the line itself.
        last = *v                                   # Remember this spelling
        add(last)                                   # and put it into the packed table.
        v = *(v + 4)                                # Follow the link to the next one.
    if (!eq(last, ";"))                             # Did we already finish with a semicolon?
        add(intern(";"))                            # If we didn't, put one in. That's how the parser knows the line ended.

readfile(base, level, header)                       # This is where our two readers meet.
    auto state = states + level * 84                # Give each include level its own 84 bytes so a child can't lose its parent's half-finished declaration.
    if (header)                                     # For a C header,
        *state = 0                                  # we start outside a comment,
        *(state + 4) = 0                            # outside any conditionals,
        *(state + 8) = 0                            # with no pending declaration,
        *(state + 12) = state + 8                   # the next link pointing at the head,
        byte[state + 16] = 1                        # and the outermost level enabled.
    while (readline(buffer))                        # Each time we get a line,
        lineno = lineno + 1                         # count it,
        cursor = 0                                  # let ourselves reuse the scratch space,
        if (header)                                 # then if this is a header
            headerline(buffer, state, level)        # give the line to the C reader along with its saved state.
        else                                        # Otherwise
            sourceline(buffer, base, level)         # let the B reader deal with the indentation.
    if (header && (*state || *(state + 4) || *(state + 8)))  # At EOF did we leave a comment, conditional or declaration open in a header?
        die("incomplete C header")                  # We can't finish any of those in the file we came from.

lex()                                               # So to tokenize the entire program,
    readfile(0, 0, 0)                               # read the outermost file as B, starting at column zero.
    while (indent)                                  # For every block still open at the very end,
        add(intern("}"))                            # supply one closing brace
        indent = indent - 4                         # and back up one word.

peek(i)                                             # Now that we've packed all those tokens away, how do we read one without consuming it?
    if (pos + i >= total)                           # If we looked past the last one,
        return ""                                   # give back an empty string.
    i = pos+i                                       # Otherwise make i an absolute token number.
    return arena + ((TOKENPAIR(i) >> ((i&1)<<4)) & 32767) * 4  # Odd indices shift down 16 bits. Strip off the line bit, turn the remaining word offset into bytes and add it to the pool address.

take(s)                                             # Want to actually consume one?
    if (!eq(peek(0), s))                            # If the current spelling doesn't match,
        return 0                                    # leave pos exactly where it was.
    pos = pos + 1                                   # If it matches, move past it
    return 1                                        # and report success.

need(s)                                             # Sometimes we don't have a choice.
    if (!take(s))                                   # If we couldn't take this token,
        die(s)                                      # tell the programmer what we were expecting.

getid()                                             # We need a name, though we don't know its spelling yet.
    auto s = peek(0)                                # Get the next token.
    if (eq(s, "byte") || eq(s, "reserve") || eq(s, "WORDSIZE"))  # These particular spellings have jobs of their own,
        die("reserved word")                        # so don't let anybody claim them here.
    if (!alpha(byte[s]) || length(s) > 63 || starts(s, "__b"))  # Check the first character, length and the prefix we've kept for ourselves.
        die("identifier expected")                  # If any of those failed, ask for an identifier.
    pos = pos + 1                                   # Now we can consume it
    return s                                        # and give the spelling back.


# Symbols are triples: spelling, kind, offset or arity.
# 1/2/4 = global, 5 = function, 6 = local.
lookup(s)                                           # Have we recorded anything under this name?
    auto p = symbols                                # Start at the beginning of the symbol table.
    while (p < symbols + names * 12)                # Each of our names takes up three four-byte words.
        if (eq(*p, s))                              # Compare the first word's string to ours.
            return p                                # Found it. Return the address of the entry.
        p = p + 12                                  # Otherwise advance three words.
    return 0                                        # No such symbol.

bindsym(s, kind, value)                             # Let's put one in.
    auto p = symbols + names * 12                   # The first free entry goes immediately after the ones we counted.
    if (lookup(s) || names >= 256 || (kind != 5 && prototype(s)))  # No duplicate names, no 257th entry and no claiming a C function's name for a variable.
        die("duplicate symbol or symbol limit")     # Fail before writing anything.
    *p = s                                          # Put the name here,
    *(p + 4) = kind                                 # what sort of thing it is here,
    *(p + 8) = value                                # and whatever number goes with that sort of thing here.
    names = names + 1                               # Count it
    return p                                        # and return the entry in case the caller wants it.

category()                                          # What kind of global are we looking at?
    if (take("reserve"))                            # A reserve?
        return 8                                    # Give that its own code. Eight here doesn't mean eighths.
    if (take("full"))                               # A full has 
        return 1                                    # one part,
    if (take("dual"))                               # a dual
        return 2                                    # has two,
    if (take("quad"))                               # and a quad has four. 
        return 4                                    # We'll actually divide by these numbers later.
    return 0                                        # No storage keyword. We may be looking at a function.

scan()                                              # Let's find out what's defined in this file BEFORE we try to compile any of the functions.
    auto k                                          # We'll need the kind of declaration,
    auto s                                          # its name,
    auto n                                          # a count we can reuse for words or parameters,
    auto d                                          # and a brace depth.
    while (pos < total)                             # While we've still got tokens,
        k = category()                              # try to take a storage keyword
        s = getid()                                 # and get the name either way.
        if (k)                                      # Did we get a storage keyword?
            if (k == 8)                             # If it was reserve,
                need("[")                           # open the size field,
                n = number()                        # read a number of words,
                if (!n || n >= 4194304)             # and make sure it's nonzero and below 0x400000.
                    die("reserve size")             # Even on its own a block of 0x400000 words would take the whole 24-bit address space.
                need("]")                           # Close the size field
                bindsym(s, k, n)                    # and remember the word count until we lay out the data.
            else                                    # For the ordinary globals
                bindsym(s, k, 0)                    # leave a zero where the offset will go.
            need(";")                               # That's the end of this declaration.
        else                                        # Without a storage keyword we're expecting a function.
            need("(")                               # We ought to be at its parameter list.
            n = 0                                   # Start our count at zero.
            if (!take(")"))                         # If the list didn't end immediately,
                while (1)                           # go through it,
                    getid()                         # checking each name
                    n = n + 1                       # and counting it.
                    if (take(")"))                  # Did we reach the end?
                        break                       # Then stop counting.
                    need(",")                       # Otherwise we'll need a comma before the next name.
            if (n > 128)                            # Have we counted more than 128?
                die("too many parameters")          # That's too many.
            checkproto(s, n, 1, 0)                  # Check against any C declaration of this function.
            bindsym(s, 5, n)                        # Now a call anywhere in this file can find out how many arguments to supply.
            need(";")                               # End the line with the function name on it
            need("{")                               # and open its indented body.
            d = 1                                   # We've just entered one block.
            while (d)                               # Until we've come all the way back out,
                if (pos >= total)                   # watch for the end of the input.
                    die("unfinished function")      # We shouldn't reach it with a function still open.
                d = d + eq(peek(0), "{") - eq(peek(0), "}")  # Count opening braces up and closing braces down. Everything else can wait for the second pass.
                pos = pos + 1                       # Step past the token we just counted.
    globals = names                                 # Remember how many names to keep when we throw away each function's locals.
    pos = first                                     # Rewind to the start of the declarations.

out(s)                                              # Now we get to write some assembly. How do we write a string?
    while (byte[s])                                 # Until we hit the nullterm,
        output(byte[s])                             # send one character out
        s = s + 1                                   # and advance to the next.

num(v)                                              # Numbers take a little more work since we get the LAST digit first.
    if (v >= 10)                                    # If there's anything to the left of that digit,
        num(v / 10)                                 # have num print that part first.
    output(48 + v % 10)                             # Now take the remainder, add the ASCII code for zero and print our digit.

line(s, n)                                          # Quite a few instructions end in a number.
    out(s)                                          # Write the part we already know,
    num(n)                                          # print the number we just worked out
    output(10)                                      # and finish the line.

label()                                             # We'll need a lot of places to jump to.
    serial = serial + 1                             # Count up first. Label zero already has a job.
    return serial                                   # Give this number to whoever asked for it.

mark(n)                                             # Here's where we want to land.
    out("HCC_L")                                    # Write the prefix we use for compiler labels,
    num(n)                                          # our particular number
    out(":\n")                                      # and a colon to make it a definition.

jump(op, n)                                         # And here's how we get there.
    if (!n)                                         # If nobody supplied a destination,
        die("invalid loop control")                 # we've tried to use a loop control where it doesn't belong.
    out("    ")                                     # Indent the instruction,
    out(op)                                         # write the jump and any register it tests,
    line(" HCC_L", n)                               # then finish with the label we just talked about.

pushval()                                           # R0 has something we'll still want after we've used R0 for something else.
    out("    PUSH R0\n")                            # Have the Helio push it
    depth = depth + 1                               # and have the compiler remember there's one more value on the stack.

popval(reg)                                         # We might want it back in a different register.
    line("    POP R", reg)                          # So let the caller supply the register number for the POP
    depth = depth - 1                               # and take one off our count.

loadword()                                          # We've got an address in R0. How do we read four bytes over a sixteen bit bus?
    out("    LOADI R7 2\n    ADD R7 R0\n    LOAD R0 R0 1\n    LOADI R8 16\n    SHL R0 R8\n    LOAD R9 R7 1\n    OR R0 R9\n")  # Save address+2 in R7 BEFORE we overwrite R0. Load the high half, shift it up sixteen bits and OR in the half at R7.

storeword()                                         # Going the other way we've got the address in R5 and the value in R0.
    out("    MOV R9 R0\n    LOADI R8 16\n    SHR R9 R8\n    STORE R5 R9 1\n    LOADI R7 2\n    ADD R7 R5\n    STORE R7 R0 1\n")  # Shift a COPY down so we can store the high half first. R0 still has the low half we need to store two bytes further along.

localaddr(off)                                      # Where did we put this local?
    line("    LOADI R5 ", off)                      # Start R5 off with its distance from the base of the frame,
    out("    ADD R5 R15\n")                         # then add the address the frame actually ended up at.

staticaddr(off)                                     # For data belonging to the object,
    line("    LOADI R0 @data:", off)                # let the linker adjust our offset within the data image
    out("    ADD R0 R14\n")                         # and add R14 to get the address at run time.

constant(v)                                         # Can we get this number into R0 in one instruction?
    if (v <= 0xffffff)                              # If it fits in the 24 bits we've got for an immediate,
        line("    LOADI R0 ", v)                    # yes.
    else                                            # If it doesn't,
        line("    LOADI R0 ", v >> 16)              # load just the top sixteen bits,
        out("    LOADI R10 16\n    SHL R0 R10\n")   # move them up to where they belong,
        line("    LOADI R10 ", v & 65535)           # load the bottom sixteen into R10
        out("    OR R0 R10\n")                      # and combine them. Now we've got all 32.

truth(invert)                                       # We want an actual zero or one out of whatever happens to be in R0.
    auto a = label()                                # We'll need a place to put the zero
    auto b = label()                                # and a place to carry on once we've decided.
    if (invert)                                     # Are we doing a logical NOT?
        jump("JNZ R0", a)                           # Then a nonzero value should send us to the zero.
    else                                            # Otherwise
        jump("JZ R0", a)                            # zero itself should send us there.
    constant(1)                                     # If we fell through, the answer's one.
    jump("JMP", b)                                  # Skip over the other answer.
    mark(a)                                         # Here's where both of those conditional jumps were aiming.
    constant(0)                                     # Make the result zero.
    mark(b)                                         # Either way we're done with the test.

literal()                                           # A string takes up space in the program's data. The expression itself gives us its address.
    auto p = peek(0) + 1                            # Point just past the opening quote.
    auto id = used                                  # Remember where we're about to put the first byte.
    auto c                                          # We'll decode one character at a time.
    pos = pos + 1                                   # We've taken the whole token as far as the parser's concerned.
    while (byte[p] != 34)                           # Until we reach the closing quote,
        c = byte[p]                                 # get a character
        p = p + 1                                   # and advance past it.
        if (c == 92)                                # Was that a backslash?
            c = byte[p]                             # Then it's the character AFTER it that tells us what to write.
            p = p + 1                               # Advance past that one too.
            if (!has("nrt0\\\"", c))                # Check the short list of escapes we know how to deal with.
                die("bad escape")                   # Object to anything else.
            if (c == 110)                           # An n after a backslash
                c = 10                              # gives us a newline,
            if (c == 114)                           # r
                c = 13                              # a carriage return,
            if (c == 116)                           # t
                c = 9                               # a tab,
            if (c == 48)                            # and the character zero
                c = 0                               # an actual zero byte. Quotes and backslashes already have the value we want.
        if (used >= 0xfffffe)                       # Have we left room for this character AND the terminator?
            die("data limit")                       # Stop before we run out of address space.
        data_at(used, c)                            # Put this byte into the data image
        used = used + 1                             # and count it.
    data_at(used, 0)                                # Now put a zero after the entire string, even if we wrote a zero in the middle of it.
    used = used + 1                                 # Count that byte too.
    staticaddr(id)                                  # Remember id? That's the offset we want in the address calculation, all the way back at the beginning.

number()                                            # Let's turn a token full of characters into a number.
    auto s = peek(0)                                # Start at the first character
    auto v = 0                                      # with nothing accumulated yet.
    auto base = 10                                  # Assume decimal.
    auto c                                          # We'll use c for both the character and its numeric value.
    if (byte[s] == 48)                              # A leading zero
        base = 8                                    # changes that assumption to octal.
        if (starts(s, "0x") || starts(s, "0X"))     # If we've actually got the hexadecimal prefix,
            base = 16                               # use sixteen instead
            s = s + 2                               # and skip both characters.
    if (!byte[s])                                   # Was that the whole token?
        die("bad number")                           # We need at least one digit after the x.
    while (byte[s])                                 # Now until the end of the spelling,
        c = byte[s]                                 # get the next character.
        if (digit(c))                               # If it's an ordinary digit,
            c = c - 48                              # subtract ASCII zero.
        else                                        # Otherwise
            c = c | 32                              # set bit five so A through F become a through f.
            if (c < 97 || c > 102)                  # If it's outside that range,
                die("bad digit")                    # we can't use it as a digit.
            c = c - 87                              # Subtract 87 so that a, which was 97, becomes ten.
        if (c >= base || v > (0xffffffff - c) / base)  # Is the digit legal in this base, and can we multiply and add it without wrapping? Work backwards from the largest word.
            die("bad number")                       # Reject it if either check failed.
        v = v * base + c                            # Now we can safely shift the old digits over one place in this base and add the new one.
        s = s + 1                                   # Move along one character.
    pos = pos + 1                                   # Consume the token
    return v                                        # and return the value we built.

# Address in R0, computed index in R6.
loc()                                               # Where is the variable we're about to read or write?
    auto s = getid()                                # Take its name
    auto p = lookup(s)                              # and find it in our table.
    auto k                                          # We'll need its kind
    auto a                                          # and a temporary we can reuse for a number or a label.
    if (!p)                                         # If we couldn't find the name,
        die("unknown variable")                     # we can't get an address for it.
    k = *(p + 4)                                    # Read the kind from the second word.
    if (k == 6)                                     # Is it on the current function's frame?
        localaddr(*(p + 8) + extra)                 # Add back any space we borrowed below that frame for arguments to another call.
        out("    MOV R0 R5\n")                      # localaddr left the address in R5. Our caller expects it in R0.
        return 4                                    # A local takes all four bytes.
    if (k == 5 || k == 8)                           # Functions and reserved blocks have their own rules,
        die("expected variable")                    # so they don't belong here.
    if (!take("["))                                 # Did we get the name on its own?
        staticaddr(*(p + 8))                        # Then get the address of the start of the global
        return 4                                    # and use the whole word, even for a quad.
    if (digit(byte[peek(0)]) && eq(peek(1), "]"))   # If what's between the brackets is a single number,
        a = number()                                # we can read it right now.
        if (a && (k == 1 || a > k))                 # Zero's always the whole word. Anything else needs a real part to refer to.
            die("invalid word part")                # Catch that mistake while we're compiling.
        pos = pos - 1                               # Back up over the number so the expression reader can read it again.
        if (k == 1)                                 # Unless this is a full, in which case the only number that got here was zero.
            pos = pos + 2                           # Skip both the zero and the closing bracket,
            staticaddr(*(p + 8))                    # use the start of the global
            return 4                                # and take all four bytes.
    if (k == 1)                                     # If it's a full and we didn't handle it up there,
        die("full has no parts")                    # we can't use a calculated part on it.
    expression(1)                                   # Otherwise let the program compute the index into R0.
    need("]")                                       # That takes us up to the closing bracket.
    line("    LOADI R5 ", k)                        # Load the number of parts for this variable.
    out("    LOADI R7 HCC_L0\n    JGT R0 R5 R7\n    MOV R6 R0\n")  # Jump to the failure label if we overshot. Keep the index in R6 because we're about to reuse R0.
    staticaddr(*(p + 8))                            # Get the address of the whole variable.
    a = label()                                     # We'll need somewhere to skip to for index zero.
    jump("JZ R6", a)                                # Zero means leave the address exactly as it is.
    out("    MOV R5 R6\n    LOADI R7 1\n    SUB R5 R7\n")  # Part ONE also starts at offset zero, so subtract one from a copy of the index.
    if (k == 2)                                     # For a dual each part occupies two bytes,
        out("    SHL R5 R7\n")                      # so double the offset by shifting left one place. R7 still holds one.
    out("    ADD R0 R5\n")                          # Add our byte offset to the address.
    mark(a)                                         # The zero case rejoins us here.
    return 4 / k                                    # Give the caller the normal part width. It still needs R6 to tell part one from the whole word.

arity()                                             # How much room do we need for the arguments before we start compiling them?
    auto i = 0                                      # Look ahead from pos without moving it.
    auto d = 0                                      # Remember how many inner parentheses we've entered.
    auto n = 1                                      # Assume there's at least one argument.
    if (eq(peek(0), ")"))                           # Unless of course we're already looking at the closing parenthesis,
        return 0                                    # in which case there are none.
    while (pos + i < total)                         # While we've got tokens to inspect,
        if (eq(peek(i), ")"))                       # if we find a closing parenthesis,
            if (!d)                                 # and we're back at the outside level,
                return n                            # we've counted all our arguments.
            d = d - 1                               # Otherwise we've just come out of an inner pair.
        if (eq(peek(i), "("))                       # An opening parenthesis
            d = d + 1                               # takes us one level further in.
        if (!d && eq(peek(i), ","))                 # Count a comma only if it belongs to OUR list.
            n = n + 1                               # That's one more argument.
        i = i + 1                                   # Look at the next token.
    die("missing )")                                # We've reached the end of the program and the call is still open.

invoke()                                            # Alright, let's call something.
    auto s = getid()                                # Take the name
    auto p = lookup(s)                              # and see whether we found it on the first pass.
    auto n                                          # We'll need the argument count
    auto i                                          # and an index into the arguments.
    need("(")                                       # Open the list
    n = arity()                                     # and count ahead as we just saw.
    if (!p)                                         # No symbol in this file?
        checkproto(s, n, 0, pos - 2)                # Then we need a matching import as of the name, two tokens back.
    else                                            # If we did find a symbol,
        if (*(p + 4) != 5 || *(p + 8) != n)         # make sure it's a function and we supplied exactly what it asked for.
            die("bad function call")                # Otherwise we can't call it this way.
    if (n)                                          # Have we got arguments?
        line("    LOADI R10 ", n * 4)               # Work out how many bytes they'll take
        out("    SUB R15 R10\n")                    # and move R15 down to make room for all of them at once.
        extra = extra + n * 4                       # Remember how much further away that puts our own locals.
    for (i = 0; i < n; i = i + 1)                   # Now compile them in the order we read them.
        if (i)                                      # Before every one except the first,
            need(",")                               # take the separating comma.
        expression(1)                               # Work out the value in R0.
        localaddr(i * 4)                            # Get the address of this argument's slot in R5
        storeword()                                 # and put it there. A call inside the next argument can now use R0 freely.
    need(")")                                       # Close the list.
    if (n)                                          # If we built an argument area,
        out("    MOV R12 R15\n")                    # give the callee its address in R12.
    for (i = 0; i < n && i < 4; i = i + 1)          # The first four arguments ALSO go in registers. This is why we waited until all the expressions were done.
        localaddr(i * 4)                            # Get the address of this slot again,
        out("    MOV R0 R5\n")                      # put it where loadword expects it,
        loadword()                                  # then read the word back.
        out("    MOV R")                            # Start writing the move,
        num(i + 1)                                  # number the destination registers starting at one
        out(" R0\n")                                # and copy in the value we just loaded.
    out("    CALL ")                                # Finally write the call
    out(s)                                          # with the function's actual name
    output(10)                                      # and end the instruction.
    if (n)                                          # Did we borrow any space?
        line("    LOADI R10 ", n * 4)               # Load the same byte count as before,
        out("    ADD R15 R10\n")                    # put R15 back where it was,
        extra = extra - n * 4                       # and undo just this call's contribution to extra. We might still be inside another one.

dataop(mode)                                        # Here comes B's soft stack. Mode zero is top, one is drop and two is pop.
    if (!capacity)                                  # If the object asked for no stack,
        die("soft stack disabled")                  # we can't do any of those.
    if (mode == 1)                                  # For drop we already have the value in R0,
        pushval()                                   # so put it aside on the machine stack for a moment.
    staticaddr(0)                                   # Get the address of the first word in our object's data.
    out("    MOV R4 R0\n")                          # Keep that address in R4.
    loadword()                                      # Read the word. That's the number of entries currently on the soft stack.
    if (mode == 1)                                  # Are we adding an entry?
        line("    LOADI R5 ", capacity)             # Get the maximum number we're allowed
        out("    SUB R5 R0\n    JZ R5 HCC_L0\n    LOADI R5 1\n    ADD R0 R5\n")  # and subtract the count. If there's no room, branch to the trap. Otherwise increase the count FIRST.
    else                                            # For either kind of read,
        out("    JZ R0 HCC_L0\n")                   # trap if the stack's empty.
    out("    MOV R6 R0\n    LOADI R5 2\n    SHL R6 R5\n    ADD R6 R4\n")  # Multiply the count by four and add the base. Entry one is four bytes in because the count itself occupies entry zero.
    if (mode == 2)                                  # If we're removing that entry,
        out("    LOADI R5 1\n    SUB R0 R5\n")      # decrease the count AFTER we've saved its address in R6.
    if (mode)                                       # Only drop and pop change the count.
        out("    MOV R5 R4\n")                      # Get the address of the count into R5
        storeword()                                 # and write it back.
    if (mode == 1)                                  # If we were adding something,
        popval(0)                                   # get our original value back into R0,
        out("    MOV R5 R6\n")                      # point R5 at the slot we worked out
        storeword()                                 # and write the value there.
    else                                            # For either read,
        out("    MOV R0 R6\n")                      # move that same slot address into R0
        loadword()                                  # and load its contents. Popping only changed the count, so we can still read the old slot.

atom()                                              # What's the smallest part of an expression we can get a value out of?
    auto c = byte[peek(0)]                          # Keep the first character handy for numbers and strings.
    auto w                                          # We'll need a width later,
    auto a                                          # and somewhere to keep a symbol or a label.
    if (take("("))                                  # Parentheses let us treat a whole expression as one piece.
        expression(1)                               # Start again at the lowest precedence inside them,
        need(")")                                   # make sure we came out the other side
        return 0                                    # and leave the answer right where it is in R0.
    if (take("-"))                                  # A minus BEFORE we've read a value means negate it.
        atom()                                      # Get the value first, even if that means coming right back in here.
        out("    LOADI R5 0\n    SUB R5 R0\n    MOV R0 R5\n")  # Subtract it from zero and put the difference back in R0.
        return 0                                    # That's all we needed.
    if (take("!"))                                  # Logical negation?
        atom()                                      # Get the thing we're negating
        truth(1)                                    # and turn zero into one and everything else into zero.
        return 0                                    # Done with this operand.
    if (take("~"))                                  # Or did we want to flip every bit?
        atom()                                      # Get the operand as before,
        out("    NOT R0\n")                         # complement the entire word
        return 0                                    # and leave it in R0.
    if (take("&"))                                  # What if all we wanted was an address?
        a = lookup(peek(0))                         # Look for the name in our own symbols
        w = prototype(peek(0))                      # and in the imported prototypes.
        if ((a && *(a + 4) == 5) || (!a && w && *(w + 16) <= pos))  # If it's one of our functions or an external we already knew about at this point,
            out("    LOADI R0 ")                    # we can load the address from the assembly label itself.
            out(getid())                            # Take the identifier and write it as the operand.
            output(10)                              # Finish that instruction
            return 0                                # and we're done. We never called the function.
        loc()                                       # Otherwise ask loc for the address of the variable or part.
        return 0                                    # Leave it alone. The load is precisely what we wanted to avoid.
    if (take("*"))                                  # A star out front goes the other way.
        atom()                                      # Take the value of the next atom as an address,
        loadword()                                  # read a whole word from there
        return 0                                    # and that's our result.
    if (take("byte"))                               # For a single byte,
        need("[")                                   # open the brackets,
        expression(1)                               # work out the address,
        need("]")                                   # close the brackets
        out("    LOAD R0 R0 0\n")                   # and use the byte form of LOAD.
        return 0                                    # No second half to fetch.
    if (take("top"))                                # Looking at the top of the soft stack?
        dataop(0)                                   # Use mode zero so the count stays put.
        return 0                                    # We've got our copy.
    if (take("pop"))                                # Taking it off the stack altogether?
        dataop(2)                                   # Mode two remembers the address and backs the count up.
        return 0                                    # We've still got the value in R0.
    if (digit(c))                                   # If we started with a digit,
        constant(number())                          # calculate the number here and emit the instructions to load it there.
        return 0                                    # That's the whole token.
    a = lookup(peek(0))                             # Have we got a name we recognize?
    if (a && *(a + 4) == 8)                         # Specifically, is this the name of a reserved block?
        staticaddr(*(a + 8))                        # The value of that name IS the address of its first byte.
        pos = pos + 1                               # Consume the name ourselves
        return 0                                    # and stop before we accidentally read the first word.
    if (c == 34)                                    # An opening quote?
        literal()                                   # Put the string in the data image and load its address.
        return 0                                    # That's another address we want to leave alone.
    if (eq(peek(1), "("))                           # Is there a parenthesis immediately AFTER the name?
        invoke()                                    # Then compile a call.
        return 0                                    # The function leaves its answer in R0.
    w = loc()                                       # That leaves an ordinary variable. Get its address and find out how wide a part is.
    a = label()                                     # Set aside a label for the whole word load.
    if (w != 4)                                     # If this could be a part,
        jump("JZ R6", a)                            # check the actual index at run time. Zero still wants the entire word.
        if (w == 1)                                 # One byte to a part?
            out("    LOAD R0 R0 0\n")               # Read a byte.
        else                                        # Otherwise
            out("    LOAD R0 R0 1\n")               # read a halfword.
        jump("JMP", a + 1)                          # Skip past the whole word load. We're relying on the very next label being a+1.
        mark(a)                                     # Here's where index zero lands. An ordinary full falls straight through to here too.
        a = label()                                 # Get that next label before anything else can claim it.
    loadword()                                      # Read both halves of the word.
    mark(a)                                         # All three sizes leave the answer in R0.

prec(op)                                            # Which operator gets its operands first? The bigger number wins.
    if (eq(op, "||"))                               # Logical OR
        return 1                                    # can wait for everything else.
    if (eq(op, "&&"))                               # Logical AND
        return 2                                    # gets to go before OR.
    if (eq(op, "|"))                                # Bitwise OR
        return 3                                    # binds more tightly than either logical operator.
    if (eq(op, "^"))                                # Exclusive OR
        return 4                                    # comes in just above that,
    if (eq(op, "&"))                                # then bitwise AND
        return 5                                    # finishes the three bitwise operators.
    if (eq(op, "==") || eq(op, "!="))               # Equality and inequality
        return 6                                    # share a level,
    if (eq(op, "<") || eq(op, ">") || eq(op, "<=") || eq(op, ">="))  # as do the four ordering comparisons
        return 7                                    # one level higher.
    if (eq(op, "<<") || eq(op, ">>"))               # Shifting either direction
        return 8                                    # comes next.
    if (eq(op, "+") || eq(op, "-"))                 # Addition and subtraction
        return 9                                    # bind more tightly than shifts,
    if (eq(op, "*") || eq(op, "/") || eq(op, "%"))  # and multiplication, division and remainder
        return 10                                   # win over all the other binary operators. An unrecognized token falls off the function and gives us zero.

binary(op)                                          # At this point R0 holds the left operand and R5 the right.
    auto a                                          # We'll need a jump target for comparisons
    auto invert                                     # and a way to remember which answer a taken jump means.
    if (prec(op) == 6)                              # Are we testing equality or inequality?
        out("    XOR R0 R5\n")                      # XOR leaves us zero exactly when every bit agreed.
        truth(eq(op, "=="))                         # For equality that zero means true. For inequality it's already the right way round.
        return 0                                    # We've got a boolean now.
    if (prec(op) == 7)                              # Comparing their sizes?
        a = label()                                 # Make a place for the two possible answers to meet.
        invert = byte[op + 1] == 61                 # An equals sign in the second position means we'll test the opposite strict relation.
        line("    LOADI R1 ", !invert)              # Start R1 with the answer we want if the jump is taken.
        line("    LOADI R2 HCC_L", a)               # Put the address we're jumping to in R2.
        if ((byte[op] == 60) != invert)             # Less-than uses JLT and less-than-or-equal uses JGT. Greater-than works the other way round.
            out("    JLT R0 R5 R2\n")               # Jump if the left is smaller,
        else                                        # or for the other pair,
            out("    JGT R0 R5 R2\n")               # if the left is larger.
        line("    LOADI R1 ", invert)               # Only if we fell through do we replace our first answer.
        mark(a)                                     # Bring the paths back together
        out("    MOV R0 R1\n")                      # and move the winning answer into R0.
        return 0                                    # That's the last comparison.
    if (prec(op) == 8)                              # About to shift?
        out("    LOADI R1 31\n    AND R5 R1\n")     # Keep the bottom five bits of the count so we're shifting by zero through 31.
    if (eq(op, "/") || eq(op, "%"))                 # Doing either kind of division?
        out("    JZ R5 HCC_L0\n")                   # Dividing by zero takes us straight to the common halt.
    if (eq(op, "|"))                                # Bitwise OR?
        out("    OR R0 R5\n")                       # Keep each bit that's set in either word.
    if (eq(op, "^"))                                # Exclusive OR?
        out("    XOR R0 R5\n")                      # Keep just the bits where they disagree.
    if (eq(op, "&"))                                # Bitwise AND?
        out("    AND R0 R5\n")                      # Keep the ones set in both.
    if (eq(op, "<<"))                               # Left shift?
        out("    SHL R0 R5\n")                      # Move R0's bits up by the count in R5.
    if (eq(op, ">>"))                               # Right shift?
        out("    SHR R0 R5\n")                      # Move them down instead.
    if (eq(op, "+"))                                # Adding?
        out("    ADD R0 R5\n")                      # Accumulate the right operand into the left.
    if (eq(op, "-"))                                # Subtracting?
        out("    SUB R0 R5\n")                      # Take R5 away from R0. This is where the order we got them back in matters.
    if (eq(op, "*"))                                # Multiplying?
        out("    MUL R0 R5\n")                      # Keep the product in the same result register.
    if (eq(op, "/"))                                # Dividing?
        out("    DIV R0 R5\n")                      # Take the quotient.
    if (eq(op, "%"))                                # Want the remainder instead?
        out("    MOD R0 R5\n")                      # Use MOD on those same two operands.

expression(low)                                     # How much of the expression are we going to eat on this trip through here?
    auto op                                         # We'll remember the operator
    auto rank                                       # and how tightly it binds.
    auto a                                          # We'll also need a way around the right operand of a logical operation.
    atom()                                          # Get our first value into R0.
    while (1)                                       # Now keep asking what comes after it.
        op = peek(0)                                # Look at the next token without committing ourselves.
        rank = prec(op)                             # Get its precedence.
        if (rank < low)                             # If that's below the minimum we were given,
            return 0                                # leave that token for the caller. This is also how we stop at a closing parenthesis.
        pos = pos + 1                               # Otherwise it's ours. Step over it.
        if (rank < 3)                               # The first two ranks are special. We may never evaluate the right side at run time.
            a = label()                             # Make a landing spot past it.
            if (rank == 1)                          # Is this logical OR?
                jump("JNZ R0", a)                   # Then if the left is true we already know the answer.
            else                                    # For logical AND
                jump("JZ R0", a)                    # we already know if the left is false.
            expression(rank + 1)                    # Compile the right side anyway. Only operators binding more tightly can come along with it.
            mark(a)                                 # Our shortcut lands here with the left value still in R0.
            truth(0)                                # Whichever value we ended up with, reduce it to zero or one.
        else                                        # For everything else we need BOTH operands.
            pushval()                               # Put the left one somewhere safe.
            expression(rank + 1)                    # Get the right one. Asking for one higher leaves an equal-ranking operator for our next iteration.
            out("    MOV R5 R0\n")                  # Move the right operand out of the way,
            popval(0)                               # get the left one back into R0
            binary(op)                              # and combine them. That result becomes the left side next time round.

simple()                                            # Now suppose we're writing to something.
    auto w = 4                                      # Assume we're writing four bytes unless the destination tells us otherwise.
    auto a                                          # We'll want a label for the whole word store
    auto b                                          # and another to get past it.
    if (take("byte"))                               # Writing a byte at an address?
        need("[")                                   # Get inside the brackets,
        expression(1)                               # calculate that address
        need("]")                                   # and finish the subscript.
        pushval()                                   # Save the address before we start on the value.
        need("=")                                   # Take the assignment sign.
        expression(1)                               # Calculate what we're going to store.
        popval(5)                                   # Get the address back, this time in R5.
        out("    STORE R5 R0 0\n")                  # Store the low byte of R0 there.
        return 0                                    # That's the byte case settled.
    if (take("*"))                                  # Writing through a pointer?
        atom()                                      # The next atom gives us the address and we're still writing four bytes.
    else                                            # Otherwise
        if (eq(peek(1), "=") || eq(peek(1), "["))   # if a name is followed by an equals sign or a subscript,
            w = loc()                               # get its address and the width we might be writing.
        else                                        # If neither applies,
            expression(1)                           # just evaluate the expression. A function call can do something useful even if we ignore what it returns.
            return 0                                # No assignment to finish in that case.
    need("=")                                       # By here we have a destination and need something to put there.
    if (w != 4)                                     # Could the destination be a part?
        out("    PUSH R6\n")                        # Save the index as well. The right side might index another variable and overwrite R6.
        depth = depth + 1                           # Count that push ourselves since pushval only does R0.
    pushval()                                       # Now save the actual destination address.
    expression(1)                                   # Evaluate the right side without worrying about either register.
    popval(5)                                       # Recover the destination in R5.
    if (w == 4)                                     # If we knew all along it was a word,
        storeword()                                 # write the whole thing
        return 0                                    # and we're finished.
    popval(6)                                       # Otherwise retrieve the index we saved first.
    a = label()                                     # Make a destination for index zero
    b = label()                                     # and a common exit.
    jump("JZ R6", a)                                # Zero skips the partial store.
    if (w == 1)                                     # Is this a quad?
        out("    STORE R5 R0 0\n")                  # Then store one byte.
    else                                            # For a dual
        out("    STORE R5 R0 1\n")                  # store two.
    jump("JMP", b)                                  # Go around the full store so we don't overwrite the neighboring parts.
    mark(a)                                         # Here's the index zero case.
    storeword()                                     # Write all four bytes.
    mark(b)                                         # Either way the assignment is complete.

block()                                             # What's in an indented block?
    need(";")                                       # First get past the end of the line that introduced it.
    need("{")                                       # There's the brace sourceline put in for us.
    while (!take("}"))                              # Until we take the matching closing brace,
        statement()                                 # read one whole statement at a time.

condition()                                         # This little sequence keeps turning up in the control statements.
    need("(")                                       # Open the parentheses,
    expression(1)                                   # evaluate everything inside them into R0
    need(")")                                       # and check that we got to the end.

loop(end, cont)                                     # Before we compile a loop body, where will break and next take us?
    auto oldstop = stoplabel                        # Remember where break used to go
    auto oldagain = again                           # and do the same for next.
    stoplabel = end                                 # A break now goes to the end of this loop.
    if (cont)                                       # If this loop supplied a next destination,
        again = cont                                # use it. Otherwise the enclosing destination stays visible.
    block()                                         # Compile the body with those destinations in effect.
    stoplabel = oldstop                             # Now put the old break destination back
    again = oldagain                                # and restore the old next destination too.

branch()                                            # Let's pick one block out of several.
    auto end = label()                              # They'll all come out at the same place.
    auto miss                                       # We'll need somewhere to go when a case doesn't match.
    auto seen                                       # Remember whether we've already seen default.
    condition()                                     # Evaluate the selector ONCE.
    need(";")                                       # Finish its line
    need("{")                                       # and enter the list of cases.
    while (!take("}"))                              # Until the list ends,
        if (seen)                                   # if we've already had a default,
            die("default must be last")             # there can't be another branch after it.
        miss = label()                              # Make a place to land if this test fails.
        if (take("default"))                        # Is this the default itself?
            seen = 1                                # Remember we saw it and fall straight into its body.
        else                                        # Otherwise
            need("case")                            # we're expecting a case
            need("(")                               # with a parenthesized number.
            out("    MOV R6 R0\n")                  # Keep our selector in R6 while we reuse R0.
            constant(number())                      # Load the number we want to compare it against.
            out("    MOV R5 R0\n    MOV R0 R6\n    XOR R5 R0\n")  # Move that into R5, restore the selector and XOR into R5. R0 is ready for the next test if we miss.
            need(")")                               # Close the case value.
            jump("JNZ R5", miss)                    # If any bit differed, skip this body.
        take(":")                                   # Allow a colon here too.
        block()                                     # Compile the selected block.
        jump("JMP", end)                            # Once we've executed a block we're done with the entire selection.
        mark(miss)                                  # A miss brings us to the next test instead.
    mark(end)                                       # Everyone meets here, including the last miss if there wasn't a default.

userlabel(s, def)                                   # Now a goto can mention a label long before we know where to put it.
    auto p = marks                                  # Start at this function's first label.
    while (p < marks + marked * 16)                 # We've allowed four words per entry.
        if (eq(*p, s))                              # If the name's already here,
            break                                   # stop on that entry.
        p = p + 16                                  # Otherwise step ahead four words.
    if (p == marks + marked * 16)                   # Did we get all the way to the first unused entry?
        if (marked >= 128)                          # If we've already recorded 128 names,
            die("label limit")                      # there isn't another slot.
        marked = marked + 1                         # Count the one we're about to use.
        *p = s                                      # Remember what the programmer called it,
        *(p + 4) = label()                          # give it an assembly label we know will be unique,
        *(p + 8) = region                           # remember which repeat we're in,
        *(p + 12) = 0                               # and for now assume we've only seen a reference.
    if (*(p + 8) != region || (def && *(p + 12)))   # Are we trying to jump across a repeat boundary or put the same label in two places?
        die("invalid label or repeat crossing")     # Neither works. A repeat has a counter on the frame we'd be stepping around.
    if (def)                                        # If we're actually placing the label this time,
        *(p + 12) = 1                               # mark it defined so we know we eventually got here.
    return *(p + 4)                                 # Return the same assembly number whether we're jumping to it or writing it out.

statement()                                         # Let's see what kind of statement we've got.
    auto a = label()                                # Grab a few label numbers up front. We might jump back to this one,
    auto b = label()                                # skip over something to this one,
    auto c = label()                                # or need a third one for a for loop.
    auto end = label()                              # Keep one more for the way out.
    auto old = region                               # Remember what repeat, if any, we're already inside.
    if (take("if"))                                 # Start with if.
        condition()                                 # Get the answer to the question in R0.
        jump("JZ R0", a)                            # False skips over the first block.
        block()                                     # Compile that first block.
        if (take("else"))                           # Is there an else to deal with?
            jump("JMP", b)                          # Then the true side needs to jump around it.
            mark(a)                                 # The false side lands here
            block()                                 # and runs the second block.
            mark(b)                                 # Here's where the true side rejoins it.
        else                                        # Without an else
            mark(a)                                 # we can just put the false destination immediately after the first block.
        return 0                                    # That's the whole if.
    if (take("while"))                              # For a while loop,
        mark(a)                                     # mark the spot BEFORE we do the test.
        condition()                                 # That way we evaluate the condition every time we come back.
        jump("JZ R0", end)                          # Leave if it came out false.
        loop(end, 0)                                # Compile the body with somewhere to break to and no new next target.
        jump("JMP", a)                              # Go back and ask again.
        mark(end)                                   # A false test or a break brings us here.
        return 0                                    # Done with while.
    if (take("do"))                                 # For a do loop the order changes.
        mark(a)                                     # Come back to the beginning of the body itself.
        loop(end, 0)                                # That gets us through it at least once before we test anything.
        if (take("until"))                          # Are we looping until something happens?
            condition()                             # Find out if it's happened yet.
            jump("JZ R0", a)                        # If it hasn't, go round again.
        else                                        # Otherwise
            need("while")                           # we expect the while form.
            condition()                             # Ask its question
            jump("JNZ R0", a)                       # and this time go round again if the answer's true.
        need(";")                                   # Finish the line with the test on it.
        mark(end)                                   # A break skips the test altogether and lands here.
        return 0                                    # That's both sorts of do handled.
    if (take("for"))                                # How do we compile a for loop in the order it's written when the increment runs AFTER the body?
        need("(")                                   # Open the three fields.
        if (!take(";"))                             # If the first one isn't empty,
            simple()                                # compile the initialization right here
            need(";")                               # and consume its separator.
        mark(a)                                     # Come back here for the test so we never initialize twice.
        if (!take(";"))                             # If there is a test,
            expression(1)                           # evaluate it
            jump("JZ R0", end)                      # and leave the loop if it's false.
            need(";")                               # Take the second separator.
        jump("JMP", c)                              # Here's the trick. Jump straight to the body, right over the increment we're about to write.
        mark(b)                                     # This is where we'll come back to AFTER the body.
        if (!take(")"))                             # If we didn't leave the third field empty,
            simple()                                # compile the increment
            need(")")                               # and close the parentheses.
        jump("JMP", a)                              # After incrementing, go back to the test.
        mark(c)                                     # Here's the start of the body we jumped to earlier.
        loop(end, b)                                # A break goes to the exit and next goes to the increment.
        jump("JMP", b)                              # Finishing the body normally goes to the increment too.
        mark(end)                                   # Now we're outside the loop.
        return 0                                    # All three fields ended up in source order after all.
    if (take("repeat"))                             # With repeat we need somewhere to keep a count.
        region = a                                  # Use our unique label number to identify this region for goto.
        need("[")                                   # Open the brackets
        expression(1)                               # and work out the count just once.
        need("]")                                   # Close them.
        out("    LOADI R10 4\n    SUB R15 R10\n    MOV R5 R15\n")  # Borrow a word below our frame and point R5 at it.
        extra = extra + 4                           # Account for those four bytes when looking up any locals inside the loop.
        storeword()                                 # Store the count there.
        jump("JZ R0", end)                          # If it was zero, skip straight to giving the space back.
        mark(a)                                     # Otherwise start each iteration here.
        loop(end, b)                                # Compile the body. A next still has to count this iteration.
        mark(b)                                     # So next comes here.
        out("    MOV R0 R15\n")                     # Get the address of our borrowed word into R0
        loadword()                                  # and read the remaining count.
        out("    LOADI R5 1\n    SUB R0 R5\n    MOV R5 R15\n")  # Take one off and get the address back in R5.
        storeword()                                 # Save the new count. storeword leaves it in R0 as well.
        jump("JNZ R0", a)                           # If there's anything left, jump back to the body.
        mark(end)                                   # A break, a zero starting count and normal completion all end up here.
        out("    LOADI R10 4\n    ADD R15 R10\n")   # Give the word back at run time,
        extra = extra - 4                           # undo the adjustment to local addresses here in the compiler,
        region = old                                # and remember we're back in whatever region we came from.
        return 0                                    # Now we can leave repeat.
    if (take("switch") || take("case"))             # Either spelling can introduce a selection here.
        branch()                                    # Let branch handle the entire thing.
        return 0                                    # It's already consumed the block.
    if (take("return"))                             # Returning from the function?
        expression(1)                               # Leave the return value in R0
        finish()                                    # and emit the instructions to put the frame away and return.
    else                                            # If we're staying in the function,
        if (take("drop"))                           # are we dropping something onto the soft stack?
            expression(1)                           # Calculate what's going on it
            dataop(1)                               # and use mode one to put it there.
        else                                        # Otherwise
            if (take("break"))                      # if we found a break,
                jump("JMP", stoplabel)              # jump to the exit the innermost loop left for us.
            else                                    # Failing that,
                if (take("next"))                   # did we find a next?
                    jump("JMP", again)              # Jump to the saved increment or countdown.
                else                                # If we want to go somewhere by name,
                    if (take("goto"))               # look for goto
                        jump("JMP", userlabel(getid(), 0))  # and use the number assigned to that name, creating a reference if necessary.
                    else                            # Going the other way,
                        if (eq(peek(1), ":"))       # a colon after a name means we're defining the destination.
                            mark(userlabel(getid(), 1))  # Put its assembly label here and record the definition.
                            need(":")               # Consume the colon we looked ahead at.
                        else                        # If none of that applied,
                            simple()                # try an assignment or an expression.
    need(";")                                       # All these single line statements still owe us an end of line.

finish()                                            # What do we have to undo to return from here?
    line("    LOADI R10 ", frame + extra)           # The function's own frame AND any extra words still in use. We might be returning from inside two repeats.
    out("    ADD R15 R10\n    RET\n")               # Advance R15 over the lot and return, leaving R0 alone.

function(s)                                         # Now let's put a whole function together.
    auto off = 24                                   # Leave the first six words for autos. Parameter zero starts at byte 24.
    auto id                                         # We'll want to hold on to a name while we read its initializer.
    auto i                                          # We'll use i to walk the parameters and later the labels.
    marked = 0                                      # Forget the last function's labels.
    frame = 24 + 4 * *(lookup(s) + 8)               # Look up the parameter count from our first pass and add a word for each to those six words.
    out(s)                                          # Write the function's name
    out(":\n")                                      # as an assembly label.
    line("    LOADI R10 ", frame)                   # Load the size we just calculated
    out("    SUB R15 R10\n")                        # and move R15 down by that much.
    for (i = 0; i * 4 + 24 < frame; i = i + 1)      # For each parameter that fits between byte 24 and the end of the frame,
        if (i < 4)                                  # if it's one of the first four,
            line("    MOV R0 R", i + 1)             # take it straight out of R1 through R4.
        else                                        # For the rest,
            constant(i * 4)                         # get its byte offset in the caller's argument area,
            out("    ADD R0 R12\n")                 # add the address the caller passed in R12
            loadword()                              # and read the value from there.
        localaddr(i * 4 + 24)                       # Find the corresponding slot in our OWN frame, past the autos,
        storeword()                                 # and copy the value into it.
    need("(")                                       # Now we can match the names in the source to those copies.
    if (!take(")"))                                 # If there are any parameters,
        while (1)                                   # work through them in order,
            bindsym(getid(), 6, off)                # giving each name a local symbol at the current offset.
            off = off + 4                           # Move over a word for the next one.
            if (take(")"))                          # Did that finish the list?
                break                               # Then we're done naming the copies.
            need(",")                               # Otherwise expect a comma.
    need(";")                                       # Finish the declaration line
    need("{")                                       # and enter the body.
    off = 0                                         # Go back to the beginning of the frame for those six words we left empty.
    while (take("auto"))                            # While we're still getting auto declarations,
        id = getid()                                # take the name
        off = off + 4                               # and count off a word.
        if (off > 24)                               # Have we gone past those six slots?
            die("six autos maximum")                # Don't let an auto overwrite our first parameter.
        if (take("="))                              # If we have an initializer,
            expression(1)                           # emit the code to evaluate it each time we enter the function.
        else                                        # If we don't,
            constant(0)                             # initialize it to zero ourselves.
        need(";")                                   # Finish the line.
        bindsym(id, 6, off - 4)                     # Only now add the name. We already advanced off so its slot starts four bytes back.
        localaddr(off - 4)                          # Get the address of that slot
        storeword()                                 # and put the initial value there.
    while (!take("}"))                              # Until we leave the function's outer block,
        statement()                                 # compile whatever statement comes next.
    constant(0)                                     # Falling off the end returns zero. That's where prec gets its zero for an unknown operator.
    finish()                                        # Emit the return sequence for that path too.
    for (i = 0; i < marked; i = i + 1)              # Now go back over every label name we encountered.
        if (!*(marks + i * 16 + 12))                # Is its fourth word still zero?
            die("undefined label")                  # Then we jumped to something we never defined.
    names = globals                                 # Discard all the local names at once by moving the end of the table back.
    if (depth)                                      # Did we leave any temporary pushes unmatched?
        die("unbalanced compiler stack")            # If so we've made a mistake generating this function.

program()                                           # We've seen the pieces. Here's the order we need them in.
    auto k                                          # We'll go through the globals by kind,
    auto p                                          # using p to walk their entries
    auto size                                       # and size to remember how many bytes each one gets.
    capacity = 4096                                 # Give this object 4096 soft stack entries by default.
    if (take("softstack"))                          # Unless the first token asks for a particular size,
        need("[")                                   # in which case look inside the brackets
        capacity = number()                         # and replace the default with that number of words.
        if (capacity >= 4194303)                    # Remember we need a word for the count as well.
            die("soft stack too large")             # Don't let the stack alone swallow the whole address space.
        need("]")                                   # Close the brackets
        need(";")                                   # and finish the line.
    first = pos                                     # Remember where to rewind to. We've finished with the stack declaration.
    scan()                                          # Collect all the global names and function argument counts, then rewind.
    if (capacity)                                   # Did we actually ask for a stack?
        used = 4 * (capacity + 1)                   # Reserve four bytes for each entry plus four for the count at offset zero.
    for (k = 1; k <= 8; k = k * 2)                  # Double k each time and we visit full, dual, quad and reserve in that order, skipping functions entirely.
        for (p = symbols; p < symbols + globals * 12; p = p + 12)  # For each kind walk the whole global table in declaration order.
            if (*(p + 4) == k)                      # When we find one of ours,
                size = 4                            # allow one word. A quad still takes up all four bytes.
                if (k == 8)                         # A reserve is the exception.
                    size = 4 * *(p + 8)             # Read the word count BEFORE we overwrite it and turn it into a byte count.
                *(p + 8) = used                     # Replace that field with the offset where this variable starts.
                used = used + size                  # Advance to the next free byte.
                if (used >= 16777216)               # Did we reach the 24-bit limit?
                    die("data limit")               # We can't lay the data out like this.
    if (used)                                       # If we set any space aside,
        data_at(used - 1, 0)                        # write a zero to its last byte so the data image extends all the way through it.
    out("HCC_initialize:\n    RET\nHCC_L0:\n    HALT\n    JMP HCC_L0\n")  # Supply an empty initializer and the label zero we've been jumping to on errors. It halts and jumps back to the halt.
    while (pos < total)                             # Now walk the source again.
        k = category()                              # Look for a storage keyword just as we did in scan.
        if (k)                                      # If we got one,
            getid()                                 # step past the name. We've already allocated its storage.
            if (k == 8)                             # For a reserve
                need("[")                           # we also have to get past the opening bracket,
                number()                            # the size
                need("]")                           # and the closing bracket.
            need(";")                               # That takes care of the declaration line.
        else                                        # Otherwise
            function(getid())                       # take the function name and actually compile its body this time.

main()                                              # Holy shit, we can finally start doing things now. It's a goddamn miracle...
    tokens  = arena + ARENA_BYTES                   # Put the token table at the far end of the arena so it can grow back towards us.
    buckets = mem(2048)                             # Get 512 four-byte heads for our hash chains,
    buffer  = mem(4096)                             # 4096 bytes for the line we're reading,
    indents = mem(512)                              # 128 words to remember indentation levels,
    states  = mem(2772)                             # 84 bytes apiece for the outer file and 32 levels of includes,
    scratch = mem(LINE_WORK)                        # our reusable workspace for one line's worth of expansion,
    symbols = mem(3072)                             # 256 three-word symbol entries
    marks   = mem(2048)                             # and 128 four-word label entries.
    lex()                                           # Read the source and its includes into the packed token table.
    parsing = 1                                     # From here on an error needs the line of the token we're parsing, since we've already read to EOF.
    program()                                       # Scan the declarations, lay out the data and write the assembly.
    return 0                                        # If we got all the way back here we're done.
# Well. That's the Helio B compiler. It honestly wasn't too bad to work with, I mean, like... Honestly? I quite enjoyed it.
# Now that we have a high level language to program the helio in, we can also start building more serious software for it.
# I'll be working on getting a C compiler working for helio in the future, too- well, actually, I already started on one-
# -but honestly, that will probably be more for wider software compatibility rather than to help me, myself, develop software.
# I dunno. I like C well enough, y'know, but tbh it has always felt a bit too... abstract, to me, and that has only gotten worse
# since I started writing in B. I like this language- quite a lot, actually. Though it certainly has some limitations.
# Honestly.. With how comparatively easy it is to write a B compiler, especially in B itself, I think it might actually
# be a pretty mildly useful cross-architecture language in general, perhaps? Hmmm....
# I dunno. But I'm quite pleased with it nonetheless.
# Anyways, that's it from me folks.
# Arrivederci e buona giornata.