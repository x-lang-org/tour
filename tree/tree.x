module tree

import fmt
import math.rand

// A Tree is a binary tree with integer values.
export struct Tree {
    export left: &Tree,
    export value: integer,
    export right: &Tree,
}

// New returns a new, random binary tree holding the values k, 2k, ..., 10k.
export function new(mutable k: integer) -> &Tree {
    let mutable t: &Tree = nil
    for v in rand::perm(10) {
        t = insert(t, (1 + v) * k)
    }
    return t
}

function insert(mutable t: &Tree, mutable v: integer) -> &Tree {
    if t == nil {
        return &Tree { left: nil, value: v, right: nil }
    }
    if v < t.value {
        t.left = insert(t.left, v)
    } else {
        t.right = insert(t.right, v)
    }
    return t
}

export function (mutable t: &Tree).string() -> string {
    if t == nil {
        return "()"
    }
    let mutable s = ""
    if t.left != nil {
        s += t.left.string() + " "
    }
    s += fmt::sprint(t.value)
    if t.right != nil {
        s += " " + t.right.string()
    }
    return ("(" + s) + ")"
}
