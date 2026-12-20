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
    print("E2E OK");
}
