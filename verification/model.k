import std;
import os_cpu from "..";
fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}
fn main() {
    var k = 0;
    for count in -1..18 { for quota in -1..18 {
        var result = os_cpu::Topology { logical: 55, .. };
        let rc = os_cpu::from_count(count, quota, result);
        var expected = 0; for i in 17 { if i < count && i < quota { expected += 1; } }
        var post = result.logical == 55;
        if rc == 0 {
            post = result.visible == expected && result.logical == count;
            for i in result.visible { if result.ids[i] != i { post = false; } }
        }
        law(k, expected != 0, rc == 0, post); k += 1;
    } }
}
