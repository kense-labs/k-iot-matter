namespace iot_matter_core;

import std;

inline fn valid_endpoint(ep: i64) -> bool {
    return ep >= 0 && ep <= 65535;
}
