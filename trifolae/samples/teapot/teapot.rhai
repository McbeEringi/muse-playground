// Teapot modeled with Trifolae primitives (sphere / cube / cylinder + CSG, line)
// NOTE: cylinder(radius, height) - radius first!
// Units: mm, +Z up. Overall approx 110 wide (spout-handle) x 75 tall.

// Body: two blended spheres for a plump profile, bottom cut flat
let body_full = union(6.0, [
    sphere(31).scale([1, 1, 0.85]).move([0, 0, 27]),
    sphere(26).scale([1, 1, 0.8]).move([0, 0, 42])
]);
let body_cut = body_full.difference(1.0, [
    cube([160, 160, 12]).move([0, 0, 0])
]);
let foot = cylinder(19, 6).move([0, 0, 3]);
let rim = cylinder(18, 7).move([0, 0, 56]);
let base = union(3.0, [
    union(3.0, [foot, body_cut]),
    rim
]);

// Lid: shallow dome + skirt + knob
let lid = union(1.5, [
    sphere(19.5).scale([1, 1, 0.36]).move([0, 0, 59.5]),
    cylinder(19.8, 2.5).move([0, 0, 58]),
    cylinder(3.2, 5).move([0, 0, 64]),
    sphere(6).move([0, 0, 68.5])
]);

// Spout: tapered tube (line with end radii), tip sliced at an angle
let spout_full = line(#{a: [26, 0, 40], b: [49, 0, 57], ra: 11.5, rb: 6.8});
let spout = spout_full.difference(1.0, [
    cube([30, 30, 30]).rotate(deg2rad([0, -40, 0])).move([60, 0, 65])
]);

// Handle: ring segment (annulus clipped to the outer half)
let ring = cylinder(18, 7).rotate(deg2rad([90, 0, 0])).move([-23, 0, 34])
    .difference(0.5, [
        cylinder(11, 12).rotate(deg2rad([90, 0, 0])).move([-23, 0, 34])
    ]);
let handle = intersection(0.5, [
    ring,
    cube([34, 20, 72]).move([-34, 0, 34])
]);

union(1.5, [
    union(4.0, [base, spout, handle]),
    lid
]).color("#6ca")
