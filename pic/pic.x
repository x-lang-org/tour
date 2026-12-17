module pic

import bufio
import encoding.base64
import image
import image.png
import io
import os

// Show displays a picture defined by the function f
// when executed on the Go Playground.
//
// f should return a slice of length dy,
// each element of which is a slice of dx
// 8-bit unsigned int. The integers are
// interpreted as bluescale values,
// where the value 0 means full blue,
// and the value 255 means full white.
export function show(mutable f: (dx: integer, dy: integer) -> [[uint8]]) {
    const DX = 256
    const DY = 256
    let mutable data = f(DX, DY)
    let mutable m = image::new_nrgba(image::rect(0, 0, DX, DY))
    {
        let mutable y = 0
        while y < DY {
            {
                let mutable x = 0
                while x < DX {
                    let mutable v = data[y][x]
                    let mutable i = (y * m.stride) + (x * 4)
                    m.pix[i] = v
                    m.pix[i + 1] = v
                    m.pix[i + 2] = 255
                    m.pix[i + 3] = 255
                    x += 1
                }
            }
            y += 1
        }
    }
    show_image(m)
}

// ShowImage displays the image m
// when executed on the Go Playground.
export function show_image(mutable m: image::Image) {
    let mutable w = bufio::new_writer(os::stdout)
    defer w.flush()
    io::write_string(w, "IMAGE:")
    let mutable b64 = base64::new_encoder(base64::std_encoding, w)
    let mutable err = (&png::Encoder { compression_level: png::BEST_COMPRESSION }).encode(b64, m)
    if err != nil {
        panic(err)
    }
    b64.close()
    io::write_string(w, "\n")
}
