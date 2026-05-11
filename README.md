# LLVM IR Study Programs

This workspace contains a progressive set of C++ programs for studying how Clang lowers C++ into LLVM IR. Each file is self-contained and has a `main`.

## Generate IR

Generate unoptimized and optimized IR for every exercise:

```bash
./generate_ir.sh
```

Generate IR for one file:

```bash
clang++ -std=c++17 -S -emit-llvm -O0 exercises/01_scalars_and_calls.cpp -o generated-ir/01_scalars_and_calls.O0.ll
clang++ -std=c++17 -S -emit-llvm -O2 exercises/01_scalars_and_calls.cpp -o generated-ir/01_scalars_and_calls.O2.ll
```

Use `-O0` to see source-shaped lowering with `alloca`, `load`, and `store`. Use `-O2` to see SSA promotion, inlining, dead code elimination, vector simplification, and stronger attributes.

## Suggested Study Order

1. `exercises/01_scalars_and_calls.cpp`
   - Modules, target triple, primitive integer and floating types, arithmetic, casts, external C names, calls, globals.

2. `exercises/02_branches_loops_phi.cpp`
   - Basic blocks, conditional branches, loop backedges, `switch`, compare instructions, `phi` nodes after optimization.

3. `exercises/03_memory_arrays_structs_gep.cpp`
   - `alloca`, `load`, `store`, aggregate layout, arrays, references, pointer indexing, `getelementptr`.

4. `exercises/04_globals_linkage_constants.cpp`
   - Global variables, constants, anonymous namespace internal linkage, `extern "C"`, weak symbols, thread-local storage.

5. `exercises/05_pointers_callbacks_indirect_calls.cpp`
   - Function pointer types, arrays of function pointers, indirect calls, call signatures.

6. `exercises/06_classes_virtual_dispatch.cpp`
   - Class layout, constructors, destructors, vtables, RTTI, virtual calls, heap allocation through `std::unique_ptr`.

7. `exercises/07_templates_lambdas_comdat.cpp`
   - Template instantiations, lambda closure objects, generated names, `linkonce_odr`, COMDAT groups.

8. `exercises/08_raii_exceptions_cleanup.cpp`
   - C++ exception lowering, `invoke`, landing pads, personality functions, destructor cleanup during unwinding.

9. `exercises/09_vectors_and_intrinsics.cpp`
   - LLVM vector types, vector arithmetic, `shufflevector`, Clang builtins lowered to LLVM intrinsics.

10. `exercises/10_atomics_memory_model.cpp`
    - Atomic loads and stores, compare-exchange, acquire/release/acq_rel orderings.

11. `exercises/11_optimization_aliasing_lifetime.cpp`
    - `memset`, `memcpy`, restricted pointers, heap lifetime, optimization-sensitive attributes and transformations.

12. `exercises/12_varargs_and_c_abi.cpp`
    - C ABI names, variadic functions, `va_list` lowering, calls to variadic functions like `printf`.

## What To Look For

Compare `generated-ir/*.O0.ll` with `generated-ir/*.O2.ll`.

- At `-O0`, find local stack slots created with `alloca`.
- At `-O2`, look for promoted SSA values and fewer memory operations.
- Search for `define`, `declare`, `call`, `invoke`, `br`, `switch`, `phi`, `getelementptr`, `load`, `store`, `atomic`, `cmpxchg`, `landingpad`, `personality`, `comdat`, and `linkonce_odr`.
- Use `c++filt` to demangle symbols, for example:

```bash
echo '_Z13collatz_stepsi' | c++filt
```

## Useful Commands

Emit LLVM bitcode instead of text IR:

```bash
clang++ -std=c++17 -emit-llvm -c exercises/01_scalars_and_calls.cpp -o generated-ir/01_scalars_and_calls.bc
```

Run LLVM optimization passes manually if `opt` is installed:

```bash
opt -S -mem2reg generated-ir/02_branches_loops_phi.O0.ll -o generated-ir/02_branches_loops_phi.mem2reg.ll
```
