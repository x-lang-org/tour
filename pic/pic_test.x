// Copyright 2020 The Go Authors. All rights reserved.
// Use of this source code is governed by a BSD-style
// license that can be found in the LICENSE file.

module pic_test

import "golang.org/x/tour/pic"

export function example_show() {
    let mutable f = function(mutable dx: integer, mutable dy: integer) -> [[uint8]] {
        let mutable ss = ([[uint8]])::with_length(dy)
        {
            let mutable y = 0
            while y < dy {
                let mutable s = ([uint8])::with_length(dx)
                {
                    let mutable x = 0
                    while x < dx {
                        s[x] = (((x + y) / 2) as uint8)
                        x += 1
                    }
                }
                ss[y] = s
                y += 1
            }
        }
        return ss
    }
    pic::show(f)
}
