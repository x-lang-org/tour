module reader

import fmt
import io
import os

export function validate(mutable r: io::Reader) {
    let mutable b = ([byte])::with_length_and_capacity(1024, 2048)
    let (mutable i, mutable o) = (0, 0)
    while (i < (1 << 20)) and (o < (1 << 20)) {
        let (mutable n, mutable err) = r.read(b)
        for (i_1, v) in b[..<n] {
            if v != 'A' {
                fmt::fprintf(os::stderr, "got byte %x at offset %v, want 'A'\n", v, o + i_1)
                return
            }
        }
        o += n
        if err != nil {
            fmt::fprintf(os::stderr, "read error: %v\n", err)
            return
        }
        i += 1
    }
    if o == 0 {
        fmt::fprintf(os::stderr, "read zero bytes after %d Read calls\n", i)
        return
    }
    fmt::println("OK!")
}
