module wc

import fmt

// Test runs a test suite against f.
export function test(mutable f: (string) -> {string: integer}) {
    let mutable ok = true
    for c in test_cases {
        let mutable got = f(c.in)
        if c.want.length() != got.length() {
            ok = false
        } else {
            for k in c.want.keys() {
                if c.want[k] != got[k] {
                    ok = false
                }
            }
        }
        if not ok {
            fmt::printf("FAIL\n f(%q) =\n  %#v\n want:\n  %#v", c.in, got, c.want)
            break
        }
        fmt::printf("PASS\n f(%q) = \n  %#v\n", c.in, got)
    }
}

let test_cases = ([struct { in: string, want: {string: integer} }]) { struct { in: string, want: {string: integer} } { in: "I am learning Go!", want: ({string: integer}) { "I": 1, "am": 1, "learning": 1, "Go!": 1 } }, struct { in: string, want: {string: integer} } { in: "The quick brown fox jumped over the lazy dog.", want: ({string: integer}) { "The": 1, "quick": 1, "brown": 1, "fox": 1, "jumped": 1, "over": 1, "the": 1, "lazy": 1, "dog.": 1 } }, struct { in: string, want: {string: integer} } { in: "I ate a donut. Then I ate another donut.", want: ({string: integer}) { "I": 2, "ate": 2, "a": 1, "donut.": 2, "Then": 1, "another": 1 } }, struct { in: string, want: {string: integer} } { in: "A man a plan a canal panama.", want: ({string: integer}) { "A": 1, "man": 1, "a": 2, "plan": 1, "canal": 1, "panama.": 1 } } }
