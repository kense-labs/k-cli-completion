import std;
import cli_completion from "..";

fn main() {
    var b: u8[>..] = []; assert(cli_completion::complete(["get", "get all", "get", "put"], "g", 2, b));
    assert(b.len == 12 && b[..3] == "get" && b[4..11] == "get all" && b[11] == 0);
    print("E2E OK");
}
