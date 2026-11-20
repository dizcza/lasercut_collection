include <relays_lib.scad>

// ELRS dual-band receiver: opening over the full height of one short (21 x 9.5) side
t = 1.6;
dims = [29, 21, 9.5];
open_w = 17;       // opening width along the short side, centered

BOX = [
    dims,
    [],
    [["R", dims[1]/2, open_w, dims[2] + 2*gap]],   // from the bottom edge up to the ceiling
    [8, dims[0] - 8],
    [
        ["ELRS", dims[0]/2, dims[1]/2, 6],
    ],
];


relay_box(BOX);
//cap(BOX);
//base(BOX);
//assembled(BOX);
