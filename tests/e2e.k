import std;
import wasm_validate from "..";

fn main() {
    let ok_seq = [1, 1, 3]; // i32.const, i32.const, i32.add
    let r = wasm_validate::validate_types(ok_seq[..]);
    assert(r.ok && r.stack_height == 1 && r.top_type == 1);

    let bad_seq = [1, 2, 3]; // i32, i64, i32.add -> type mismatch
    let bad = wasm_validate::validate_types(bad_seq[..]);
    assert(!bad.ok && bad.rc == 2);
    assert(wasm_validate::validate_diagnostic(bad.rc) == "WASM value stack underflow or type mismatch");
    var emp: i64[>..] = [];
    let e1a = wasm_validate::validate_types(emp[..]);
    assert(!e1a.ok && e1a.rc == 1);
    let unk = [99];
    let e1b = wasm_validate::validate_types(unk[..]);
    assert(!e1b.ok && e1b.rc == 1);
    let ok64 = [2, 2, 4];
    let r64 = wasm_validate::validate_types(ok64[..]);
    assert(r64.ok && r64.stack_height == 1 && r64.top_type == 2);
    let bad64 = [1, 2, 4];
    let e64 = wasm_validate::validate_types(bad64[..]);
    assert(!e64.ok && e64.rc == 2);
    print("E2E OK");
}
