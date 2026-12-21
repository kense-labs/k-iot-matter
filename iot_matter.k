namespace iot_matter;

import std;
import .internal.iot_matter_core;

struct ClusterReading {
    ok:         bool = false,
    rc:         i64  = 0,
    endpoint:   i64  = 0,
    cluster_id: i64  = 0,
    data_ver:   i64  = 0,
    attr_val:   i64  = 0,
}

inline fn matter_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_matter_endpoint_or_cluster"; }
    return "stale_or_replayed_cluster_version";
}

inline fn read_cluster(endpoint: i64, cluster_id: i64, data_ver: i64, last_ver: i64, attr_val: i64) -> ClusterReading {
    if !iot_matter_core::valid_endpoint(endpoint) || cluster_id <= 0 {
        return ClusterReading { ok: false, rc: 1, .. };
    }
    if data_ver <= last_ver {
        return ClusterReading { ok: false, rc: 2, endpoint: endpoint, cluster_id: cluster_id, data_ver: last_ver, attr_val: 0 };
    }
    return ClusterReading { ok: true, rc: 0, endpoint: endpoint, cluster_id: cluster_id, data_ver: data_ver, attr_val: attr_val };
}
