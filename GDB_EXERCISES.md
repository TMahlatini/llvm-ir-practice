# GDB Exercises for `exercises/` and `generated-ir/`


## 0) One-Time Setup

From the repo root:

```bash
mkdir -p build/gdb
clang++ -std=c++17 -g -O0 -fno-omit-frame-pointer exercises/01_scalars_and_calls.cpp -o build/gdb/01_O0
clang++ -std=c++17 -g -O0 -fno-omit-frame-pointer exercises/02_branches_loops_phi.cpp -o build/gdb/02_O0
clang++ -std=c++17 -g -O0 -fno-omit-frame-pointer exercises/03_memory_arrays_structs_gep.cpp -o build/gdb/03_O0
clang++ -std=c++17 -g -O0 -fno-omit-frame-pointer exercises/05_pointers_callbacks_indirect_calls.cpp -o build/gdb/05_O0
clang++ -std=c++17 -g -O0 -fno-omit-frame-pointer exercises/06_classes_virtual_dispatch.cpp -o build/gdb/06_O0
clang++ -std=c++17 -g -O0 -fno-omit-frame-pointer exercises/08_raii_exceptions_cleanup.cpp -o build/gdb/08_O0
clang++ -std=c++17 -g -O0 -fno-omit-frame-pointer exercises/10_atomics_memory_model.cpp -o build/gdb/10_O0
clang++ -std=c++17 -g -O0 -fno-omit-frame-pointer exercises/12_varargs_and_c_abi.cpp -o build/gdb/12_O0
```



Useful baseline commands once inside `gdb`:

```gdb
set pagination off
set print pretty on
set disassemble-next-line on
layout split
```

## 1) Warmup: Breakpoints, stepping, locals

Target: `build/gdb/01_O0` from `exercises/01_scalars_and_calls.cpp`

### Goals

- Set breakpoints by function and line
- Step into vs step over
- Inspect locals and arguments
- Watch a global write happen

### Walkthrough

```bash
gdb ./build/gdb/01_O0
```

```gdb
break main
break widen_mix
run
next
next
step
info args
info locals
finish
print mixed
watch global_sink
continue
```

### What to observe

- `step` enters `widen_mix`; `next` stays in `main`.
- `watch global_sink` stops on the store in `main`.
- Compare local variable names in `gdb` with stack-oriented IR in `generated-ir/01_scalars_and_calls.O0.ll`.

## 2) Control flow and loop behavior

Target: `build/gdb/02_O0` from `exercises/02_branches_loops_phi.cpp`

### Goals

- Stop conditionally
- Track loop state over iterations
- Understand `switch` lowering with runtime behavior

### Walkthrough

```bash
gdb ./build/gdb/02_O0
```

```gdb
break collatz_steps
run
display value
display steps
next
next
next
continue
```

Now restart and use a conditional breakpoint:

```gdb
delete breakpoints
break collatz_steps if value==16
run
bt
finish
```

For switch behavior:

```gdb
break switch_score
continue
step
info args
```

### What to observe

- The loop updates become obvious with `display`.
- Conditional breakpoints keep noise down.
- Then compare to branch-heavy IR (`br`, labels, comparisons) in `generated-ir/02_branches_loops_phi.O0.ll`.

## 3) Memory view: pointers, arrays, and structs

Target: `build/gdb/03_O0` from `exercises/03_memory_arrays_structs_gep.cpp`

### Goals

- Inspect struct layout
- Read memory through pointers
- Use array and address inspections

### Walkthrough

```bash
gdb ./build/gdb/03_O0
```

```gdb
break translate
run
print point
print &point
print *(&point)
next
next
finish
break weighted_sum
continue
print values
print values[0]
x/5dw values
```

### What to observe

- `Point` and `Rectangle` field updates map cleanly to address arithmetic.
- `x/5dw values` shows raw memory view for the array data.
- Compare with `getelementptr` usage in `generated-ir/03_memory_arrays_structs_gep.O0.ll`.

## 4) Function pointers and indirect calls

Target: `build/gdb/05_O0` from `exercises/05_pointers_callbacks_indirect_calls.cpp`

### Goals

- Understand indirect calls at runtime
- Inspect function pointer values
- Break at dispatch and call target

### Walkthrough

```bash
gdb ./build/gdb/05_O0
```

```gdb
break dispatch
run
print selector
print index
print operations
print operations[index]
step
bt
continue
```

Tip: if needed, set breakpoints on concrete targets too:

```gdb
break add
break multiply
break maximum
continue
```

### What to observe

- `apply` executes through `operation(left, right)`.
- The stack trace clarifies indirect call flow.
- Compare with indirect `call` pattern in `generated-ir/05_pointers_callbacks_indirect_calls.O0.ll`.

## 5) C++ virtual dispatch and object model

Target: `build/gdb/06_O0` from `exercises/06_classes_virtual_dispatch.cpp`

### Goals

- Step through polymorphic calls
- Inspect dynamic type and vtable-related behavior
- See object references and heap object flow

### Walkthrough

```bash
gdb ./build/gdb/06_O0
```

```gdb
break measure
run
print shape
ptype shape
step
bt
finish
continue
```

Optional deeper runtime type check:

```gdb
set print object on
print shape
```

### What to observe

- Same `measure` function dispatches to different concrete overrides.
- This is where source-level polymorphism becomes low-level indirect calls in IR.

## 6) Exceptions, unwinding, and cleanup

Target: `build/gdb/08_O0` from `exercises/08_raii_exceptions_cleanup.cpp`

### Goals

- Catch C++ throws and catches
- Verify destructor cleanup executes during unwind
- Connect source behavior to `invoke`/`landingpad` IR

### Walkthrough

```bash
gdb ./build/gdb/08_O0
```

```gdb
catch throw
catch catch
break ScopeCounter::~ScopeCounter
run
continue
bt
print cleanup_sink
continue
print cleanup_sink
```

### What to observe

- Throw path still executes `ScopeCounter` destructor.
- `cleanup_sink` returns to expected state after unwind.
- Match this with `invoke`, `landingpad`, and `resume` in `generated-ir/08_raii_exceptions_cleanup.O0.ll`.

## 7) Atomics and compare-exchange loop

Target: `build/gdb/10_O0` from `exercises/10_atomics_memory_model.cpp`

### Goals

- Step through CAS retry logic
- Inspect how expected value changes
- Observe atomic state transitions

### Walkthrough

```bash
gdb ./build/gdb/10_O0
```

```gdb
break increment_if_even
run
display expected
next
next
next
print shared_value
continue
```

### What to observe

- CAS can update `expected` on failure; watch it over loop iterations.
- Compare with `cmpxchg`/atomic operations in `generated-ir/10_atomics_memory_model.O0.ll`.

## 8) ABI and variadics

Target: `build/gdb/12_O0` from `exercises/12_varargs_and_c_abi.cpp`

### Goals

- Distinguish `extern "C"` symbol behavior
- Step through variadic argument accumulation
- Inspect call boundaries for C ABI-like paths

### Walkthrough

```bash
gdb ./build/gdb/12_O0
```

```gdb
info functions c_multiply
break c_multiply
break sum_variadic
run
info args
next
next
continue
```

### What to observe

- `c_multiply` uses an unmangled C symbol.
- Variadic processing appears as explicit iteration in source and lowering details in IR.

## 9) Source vs optimized debugging (`-O2`)

Target: `build/gdb/01_O2` from `exercises/01_scalars_and_calls.cpp`

### Goals

- See why optimized debugging feels different
- Identify `<optimized out>` locals
- Relate this to `generated-ir/01_scalars_and_calls.O2.ll`

### Walkthrough

```bash
gdb ./build/gdb/01_O2
```

```gdb
break main
run
next
info locals
disassemble /m main
```

### What to observe

- Some locals may be unavailable or merged.
- Source stepping may jump unexpectedly due to optimization.
- IR will show fewer memory operations and transformed control/data flow.

## 10) Fast reference while practicing

- `run` start program
- `break <symbol|file:line>` set breakpoint
- `condition <bp-num> <expr>` add condition
- `info breakpoints` list breakpoints
- `delete [bp-num]` remove breakpoints
- `next` step over
- `step` step into
- `finish` run until current function returns
- `continue` resume
- `bt` stack trace
- `frame <n>` select frame
- `info args` show args
- `info locals` show locals
- `print <expr>` evaluate expression
- `display <expr>` print each stop
- `x/<count><fmt><size> <addr>` inspect memory
- `watch <expr>` stop on write
- `disassemble /m <symbol>` mixed source+assembly
