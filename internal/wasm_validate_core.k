namespace wasm_validate_core;

import std;

// opcodes: 1=i32.const, 2=i64.const, 3=i32.add, 4=i64.add
inline fn valid_opcode(op: i64) -> bool {
    return op >= 1 && op <= 4;
}
