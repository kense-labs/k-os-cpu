namespace os_cpu;
import std;
import os;
struct Topology { logical: i64 = 0, visible: i64 = 0, ids: i32[4096] = [0; 4096] }
fn cpu_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; } if rc == 1 { return "processor count unavailable"; } return "invalid quota";
}
fn from_count(logical: i64, quota: i64, out: Topology&) -> i64 {
    if logical < 1 || logical > 4096 { return 1; }
    if quota <= 0 || quota > 4096 { return 2; }
    var t = Topology { logical: logical, visible: min(logical, quota), .. };
    for i in t.visible { t.ids[i] = i as i32; } out = t; return 0;
}
fn list_cores(quota: i64, out: Topology&) -> i64 {
    return from_count(hardware_threads(), quota, out);
}
