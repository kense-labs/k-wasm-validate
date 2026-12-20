import std;
import wasm_validate from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for a in 1..3 {
        for b in 1..3 {
            for c in 1..5 {
                let seq = [a, b, c];
                let exp = if c == 1 || c == 2 { true } else if c == 3 { a == 1 && b == 1 } else { a == 2 && b == 2 };
                let want_h = if c == 1 || c == 2 { 3 } else { 1 };
                let r = wasm_validate::validate_types(seq[..]);
                let post = if exp { r.rc == 0 && r.stack_height == want_h } else { r.rc == 2 };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
