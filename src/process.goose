import std;

extern fn barn_run_program(arguments: const u8[:]) -> i64;
extern fn barn_run_program_into(arguments: const u8[:], output: const u8[:], errors: const u8[:]) -> i64;
extern fn barn_make_writable(path: const u8[:]) -> i64;
extern fn barn_set_env(name: const u8[:], value: const u8[:]) -> i64;

fn joined_arguments(arguments: const u8[:][:]) -> u8[>..] {
    var joined: u8[>..] = [];
    for a in arguments { format(joined, a, "\0"); }
    return joined;
}

fn run_program(arguments: const u8[:][:]) -> i64 { barn_run_program(joined_arguments(arguments)) }

fn run_program_into(arguments: const u8[:][:], output: const u8[:], errors: const u8[:]) -> i64 {
    barn_run_program_into(joined_arguments(arguments), output, errors)
}

fn make_writable(path: const u8[:]) -> i64 { barn_make_writable(path) }
fn set_env(name: const u8[:], value: const u8[:]) -> i64 { barn_set_env(name, value) }
