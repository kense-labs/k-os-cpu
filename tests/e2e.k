import std;
import os_cpu from "..";
import os;
fn main() {
    var all = os_cpu::Topology { .. }; let rc = os_cpu::list_cores(4096, all);
    assert(rc == 0 && all.logical == hardware_threads() && all.visible == all.logical);
    var limited = os_cpu::Topology { .. };
    assert(os_cpu::list_cores(1, limited) == 0 && limited.visible == 1 && limited.ids[0] == 0);
    let err = os_cpu::list_cores(0, limited); assert(os_cpu::cpu_diagnostic(err) == "invalid quota" && limited.visible == 1);
    assert(os_cpu::from_count(0, 2, limited) == 1 && limited.visible == 1);
    assert(os_cpu::list_cores(4096, limited) == 0 && limited.visible == all.visible);
    print("E2E OK");
}
