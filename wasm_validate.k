namespace wasm_validate;

import std;
import .internal.wasm_validate_core;

struct TypeReport {
    ok:           bool = false,
    rc:           i64  = 0,
    stack_height: i64  = 0,
    top_type:     i64  = 0,
}

fn validate_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "empty instruction stream or unknown opcode"; }
    return "WASM value stack underflow or type mismatch";
}

fn validate_types(ops: const i64[:]) -> TypeReport {
    if ops.len == 0 || ops.len > 16 {
        return TypeReport { ok: false, rc: 1, .. };
    }
    var stack: i64[16] = [0; 16];
    var sp:    i64     = 0;
    for i in 0..ops.len {
        let op = ops[i];
        if !wasm_validate_core::valid_opcode(op) {
            return TypeReport { ok: false, rc: 1, .. };
        }
        if op == 1 {
            stack[(sp) & 15] = 1; // i32
            sp += 1;
        } else if op == 2 {
            stack[(sp) & 15] = 2; // i64
            sp += 1;
        } else if op == 3 {
            if sp < 2 || stack[sp - 1] != 1 || stack[sp - 2] != 1 {
                return TypeReport { ok: false, rc: 2, .. };
            }
            sp -= 1;
        } else {
            if sp < 2 || stack[(sp - 1) & 15] != 2 || stack[(sp - 2) & 15] != 2 {
                return TypeReport { ok: false, rc: 2, .. };
            }
            sp -= 1;
        }
    }
    let top = if sp > 0 { stack[(sp - 1) & 15] } else { 0 };
    return TypeReport { ok: true, rc: 0, stack_height: sp, top_type: top };
}
