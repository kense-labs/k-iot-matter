import std;
import iot_matter from "..";

fn main() {
    let r = iot_matter::read_cluster(1, 6, 11, 10, 1);
    assert(r.ok && r.data_ver == 11 && r.attr_val == 1);

    let replay = iot_matter::read_cluster(1, 6, 10, 10, 0);
    assert(!replay.ok && replay.rc == 2);
    assert(iot_matter::matter_diagnostic(replay.rc) == "stale_or_replayed_cluster_version");
    print("E2E OK");
}
