// Plastic insert for the welded steel square tube (72.3 x 72.3 inside, 50 deep).
// The face panel, inside the box, carries an XT90NE-M panel connector
// (inserted from the back, screwed with 2x M2.5 from the front) and a 19 mm push button.
// The back is open: it rests against the 8 mm plate the tube is welded to,
// whose holes pass the button and XT90 wires.
// Each of the 4 walls has an M6 heat insert hole matching the hole in the tube wall.
//
// Coordinates: X across the face, Y up, Z from the back (z=0, on the plate) to the front.
// Print with the back on the bed; the face panel grows up from the walls.
//
// Dirt cover: one flip lid (a shallow tray) over the XT90, its screws and the
// button, hinged along its top edge above the XT90. The hinge pin is 1.75 mm
// printed pin, pushed in from outside through a hole in the left wall, through
// both bosses and the lid knuckle; the steel tube closes the wall hole and keeps it in.
// The lid is square at the top (XT90 and its screws) and narrows to a round
// bottom around the button, so fingers can hook under its rim from the lower
// diagonals. The lid prints rim down, as it lies on the panel; its ceiling grows
// up from the rim like the face panel does.

box_size = 72.1;  // L x H
box_width = 50;

t = 5.0;  // thickness

M2_5_d = 3;

// Flanges: M6 heat inserts
r_inner = 7.3/2;
insert_h = 8;          // hole depth from the outside: through the wall and into the face panel

d_button = 19.1;

// M6 threaded hole
hole_offset_x = 15;   // from the front edge of the tube
hole_offset_y = 20;   // from the side

// ---------------------------------------------------------------------------

face_z = 43;                     // face panel front surface, from the back
gap = 0.3;                       // clearance to the steel on each side
outer = box_size - 2*gap;        // insert outer size (square)
depth = box_width - 0.5;         // back on the plate, front 0.5 short of the tube edge
inner = outer - 2*t;
r_box = 5;           // clear the tube's inner bend radius
grow_r = 5;                      // smooth growup from the walls to the face panel

// XT90NE-M
xt_cut = [21.8, 10.2];           // panel cutout
xt_cut_r = 0.5;
xt_screw_pitch = 32.4;
xt_flange = [42, 15.1];          // flange outline, in a pocket at the back of the panel
xt_pocket = [xt_flange[0] + 0.6, xt_flange[1] + 0.6];
xt_wall = 5;                     // panel thickness left under the flange
xt_y = 12;                       // XT90 centre above the panel centre

// button nut behind the panel
nut_d = 25;                      // across corners
nut_h = 3;
nut_clear = 1;                   // to the growup and the XT90 pocket
button_y = -(inner/2 - grow_r - nut_d/2 - nut_clear);   // button centre below the panel centre
echo(">>> button_y ", button_y);

assert(button_y + nut_d/2 + nut_clear <= xt_y - xt_pocket[1]/2, "button nut touches the XT90 pocket");
assert(xt_y + xt_pocket[1]/2 <= inner/2 - grow_r, "XT90 pocket runs into the growup");
assert(xt_pocket[0]/2 <= inner/2 - grow_r, "XT90 pocket runs into the growup");

// Dirt covers
pin_print_d = 2.2;               // printed hinge pin, lies on a flat side when printing
pin_flat = 0.3;                  // flat cut on the pin's bed side
pin_d = 2.5;                     // pin hole in the bosses
pin_d_lid = 2.8;                 // pin hole in the lid knuckle, loose so the lid swings freely
pin_wall_d = 3;                  // pin insertion hole in the left wall
kr = 2.5;                        // knuckle radius = hinge axis height above the panel
hinge_gap = 0.4;                 // knuckle to boss, along the axis
boss_w = 3;                      // boss thickness along the axis
lid_t = 2;                       // tray-to-knuckle plate thickness

// what the lid covers: the button head, the XT90 cutout and its screw heads
button_head_d = 22;              // button head (bezel) above the panel
parts_h = 2;                     // button head and screw heads above the panel
screw_head_d = 5;
lid_clear = 0.5;                 // around the covered parts
lid_raise = 2;                   // extra room above the covered parts (needed by lid_grow_r)
lid_top_extra = 4;               // extra room above the XT90: hinge moved towards the top wall
lid_corner_r = 3;                // rounding of the lid outline corners
lid_wall = 1.2;                  // tray rim and ceiling
lid_grow_r = 2;                  // smooth growup from the rim to the ceiling inside the lid

cover_x = xt_screw_pitch/2 + screw_head_d/2;                  // covered half width
cover_top = xt_y + max(xt_cut[1], screw_head_d)/2;
lid_w = 2*(cover_x + lid_clear + lid_wall);                   // lid width at the top
lid_rect_bottom = xt_y - max(xt_cut[1], screw_head_d)/2 - lid_clear - lid_wall;   // square part ends here
lid_button_r = button_head_d/2 + lid_clear + lid_wall;        // round bottom around the button
lid_bottom = button_y - lid_button_r;
lid_h = parts_h + lid_clear + lid_raise + lid_wall;
lid_top = cover_top + lid_clear + lid_wall + lid_top_extra;   // tray top edge
lid_axis_y = lid_top + kr;                                    // hinge axis along x

recess = depth - face_z;         // room in front of the panel
assert(max(lid_h, 2*kr) < recess, "lid sticks out of the box front");
assert(lid_axis_y + kr <= inner/2, "hinge runs into the top wall");
assert(lid_bottom >= -inner/2, "lid runs into the bottom wall");
assert(lid_h - lid_wall - lid_grow_r >= parts_h, "lid growup touches the covered parts");
assert(lid_w/2 + hinge_gap + boss_w <= inner/2, "hinge bosses run into the side walls");

// Weld bead along the tube's bottom, weld_x from the left inner side of the tube (looking at the face)
weld_x = 33;
weld_w = 7;
weld_h = 1.5;

// M6 insert holes: one per wall, hole_offset_x from the front edge, hole_offset_y from the side
hole_z = box_width - hole_offset_x;
hole_s = -outer/2 + hole_offset_y - gap;   // position along the wall

// M6 insert holes lie horizontally when printing and come out squashed
// along the print direction (z): stretch them along z
hole_scale = [1.05, 1];          // [along z, along the wall]

$fn = 64;


module rrect(size, r) {
    offset(r) square([size[0] - 2*r, size[1] - 2*r], center = true);
}

// concave quarter-round strip along the inner side of one wall (the bottom one,
// y = -inner/2), under the face panel; rotated for the other walls
module growup_strip() {
    translate([0, -inner/2, face_z - t])
    rotate([0, 90, 0]) translate([0, 0, -inner/2])
    linear_extrude(inner)
    difference() {
        translate([-0.01, -0.01]) square(grow_r + 0.01);
        translate([grow_r, grow_r]) circle(r = grow_r);
    }
}

// insert hole through the wall from the outside, 1 mm entry chamfer
module insert_hole() {
    rotate([90, 0, 0]) scale([hole_scale[1], hole_scale[0], 1]) {   // local y -> global z
        translate([0, 0, -1]) cylinder(r = r_inner, h = insert_h + 1);
        translate([0, 0, -0.01]) cylinder(r1 = r_inner + 1, r2 = r_inner, h = 1);
    }
}

module insert() {
    difference() {
        union() {
            // walls, full depth, straight edges
            difference() {
                linear_extrude(depth) rrect([outer, outer], r_box);
                translate([0, 0, -1]) linear_extrude(depth + 2) square(inner, center = true);
            }
            // face panel
            translate([0, 0, face_z - t]) linear_extrude(t) square(inner + 0.02, center = true);
            for (a = [0:90:270]) rotate([0, 0, a]) growup_strip();
        }

        // XT90 flange pocket from the back, cutout and screw holes
        translate([0, xt_y, face_z - t - 1]) linear_extrude(t - xt_wall + 1) rrect(xt_pocket, 3);
        translate([0, xt_y, face_z - t - 1]) {
            linear_extrude(t + 2) rrect(xt_cut, xt_cut_r);
            for (sx = [-1, 1])
                translate([sx*xt_screw_pitch/2, 0, 0]) cylinder(d = M2_5_d, h = t + 2);
        }

        // push button
        translate([0, button_y, face_z - t - 1]) cylinder(d = d_button + 0.2, h = t + 2);

        // M6 insert holes, one in each wall
        for (a = [0:90:270]) rotate([0, 0, a])
            translate([hole_s, outer/2, hole_z]) insert_hole();

        // groove for the weld seam on the bottom
        translate([-box_size/2 + weld_x - weld_w/2, -outer/2 - 1, -1]) cube([weld_w, weld_h + 1, depth + 2]);

        // pin insertion hole in the left wall, on the hinge axis
        translate([-outer/2 - 1, lid_axis_y, face_z + kr]) rotate([0, 90, 0]) cylinder(d = pin_wall_d, h = t + 2);
    }
    // hinge bosses on the panel front
    for (sx = [-1, 1])
        translate([sx*(lid_w/2 + hinge_gap + boss_w/2), lid_axis_y, face_z]) boss();
}

// hinge boss standing on the panel, hinge axis along x at kr above it
module boss() {
    difference() {
        rotate([90, 0, 90]) linear_extrude(boss_w, center = true)
            hull() {
                translate([0, kr]) circle(r = kr);
                translate([-kr, -0.01]) square([2*kr, 0.01]);
            }
        translate([0, 0, kr]) rotate([0, 90, 0]) cylinder(d = pin_d, h = boss_w + 2, center = true);
    }
}

// knuckle along x, axis at (0, 0, kr)
module knuckle_x(len) {
    difference() {
        translate([0, 0, kr]) rotate([0, 90, 0]) cylinder(r = kr, h = len, center = true);
        translate([0, 0, kr]) rotate([0, 90, 0]) cylinder(d = pin_d_lid, h = len + 2, center = true);
    }
}

// lid outline in panel coordinates (convex): square top over the XT90 and its
// screws, narrowing to a round bottom around the button
module lid_outline() {
    union() {
        offset(r = lid_corner_r) offset(delta = -lid_corner_r)
        hull() {
            translate([-lid_w/2, lid_rect_bottom]) square([lid_w, lid_top - lid_rect_bottom]);
            translate([0, button_y]) circle(r = lid_button_r);
        }
        translate([-lid_w/2, lid_top - lid_corner_r]) square([lid_w, lid_corner_r]);   // square top corners
    }
}

// lid, closed position, z=0 on the panel, hinge axis on the local y=0
module lid() {
    difference() {
        union() {
            knuckle_x(lid_w);
            translate([0, -lid_axis_y, 0]) linear_extrude(lid_h) lid_outline();
            translate([-lid_w/2, -kr - 1, 0]) cube([lid_w, 1.5, lid_h]);                  // into the knuckle
            translate([-lid_w/2, -kr - 0.01, 0]) cube([lid_w, kr - 0.3, lid_t]);          // tray to knuckle
        }
        // inner cavity: straight rim, then the ceiling grows in from the rim (quarter round)
        translate([0, -lid_axis_y, 0]) lid_cavity();
        translate([0, 0, kr]) rotate([0, 90, 0]) cylinder(d = pin_d_lid, h = lid_w + 2, center = true);
    }
}

module lid_cavity() {
    hi = lid_h - lid_wall;                       // cavity height
    translate([0, 0, -1]) linear_extrude(hi - lid_grow_r + 1) offset(delta = -lid_wall) lid_outline();
    // shrink the cavity outline by r - sqrt(r^2 - dz^2) for each slice: quarter-round growup
    n = 8;
    for (i = [0:n-1]) {
        z0 = i*lid_grow_r/n;
        z1 = (i+1)*lid_grow_r/n;
        d0 = lid_grow_r - sqrt(lid_grow_r*lid_grow_r - z0*z0);
        d1 = lid_grow_r - sqrt(lid_grow_r*lid_grow_r - z1*z1);
        translate([0, 0, hi - lid_grow_r + z0 - 0.001])
            hull() {
                linear_extrude(0.001) offset(delta = -lid_wall - d0) lid_outline();
                translate([0, 0, z1 - z0]) linear_extrude(0.001) offset(delta = -lid_wall - d1) lid_outline();
            }
    }
}

// pin: from just inside the left wall's outer face to the right boss's outer face
pin_x0 = -outer/2 + 0.3;
pin_x1 = lid_w/2 + hinge_gap + boss_w;
pin_len = pin_x1 - pin_x0;

// pin along x, lying on its flat side at z=0
module pin() {
    translate([0, 0, pin_print_d/2 - pin_flat]) difference() {
        rotate([0, 90, 0]) cylinder(d = pin_print_d, h = pin_len, $fn = 32);
        translate([-1, -pin_print_d, -pin_print_d/2 - 1 + pin_flat]) cube([pin_len + 2, 2*pin_print_d, 1]);
    }
}

module assembled() {
    insert();
    translate([0, lid_axis_y, face_z]) lid();
    translate([pin_x0, lid_axis_y, face_z + kr - pin_print_d/2 + pin_flat]) pin();
}

// insert on its back, lid rim down next to it
module print_layout() {
    insert();
    translate([outer/2 + lid_w/2 + 5, (lid_axis_y - lid_bottom)/2, 0]) lid();
    translate([outer/2 + 5, -outer/2 + 5, 0]) pin();
}

print_layout();
//insert();
//assembled();
