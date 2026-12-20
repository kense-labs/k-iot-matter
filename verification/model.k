import std;
import iot_matter from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let eps:  const i64[2] = [-1, 1];
    let cids: const i64[2] = [0, 6];
    let vers: const i64[4] = [4, 5, 6, 9];
    for ei in 0..2 {
        for ci in 0..2 {
            for vi in 0..4 {
                let exp = eps[ei] >= 0 && cids[ci] > 0 && vers[vi] > 5;
                let r = iot_matter::read_cluster(eps[ei], cids[ci], vers[vi], 5, 42);
                let post = if exp { r.rc == 0 && r.data_ver == vers[vi] && r.attr_val == 42 } else { r.rc > 0 };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
