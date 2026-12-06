// Teapot modeled with Trifolae primitives (sphere / cube / cylinder + CSG, hull)
// NOTE: cylinder(height, radius) - height first!
// Units: mm, +Z up. Overall approx 110 wide (spout-handle) x 75 tall.

// Body: two blended spheres for a plump profile, bottom cut flat
let body_full = smooth_union(6.0, [
    sphere(31).scale([1, 1, 0.85]).translate([0, 0, 27]),
    sphere(26).scale([1, 1, 0.8]).translate([0, 0, 42])
]);
let body_cut = difference(1.0, [
    body_full,
    cube([160, 160, 12]).translate([0, 0, 0])
]);
let foot = cylinder(6, 19).translate([0, 0, 3]);
let rim = cylinder(7, 18).translate([0, 0, 56]);
let base = smooth_union(3.0, [
    smooth_union(3.0, [foot, body_cut]),
    rim
]);

// Lid: shallow dome + skirt + knob
let lid = smooth_union(1.5, [
    sphere(19.5).scale([1, 1, 0.36]).translate([0, 0, 59.5]),
    cylinder(2.5, 19.8).translate([0, 0, 58]),
    cylinder(5, 3.2).translate([0, 0, 64]),
    sphere(6).translate([0, 0, 68.5])
]);

// Spout: tapered tube from hull of two spheres, tip sliced at an angle
let spout_full = hull([
    sphere(11.5).translate([26, 0, 40]),
    sphere(6.8).translate([49, 0, 57])
]);
let spout = difference(1.0, [
    spout_full,
    cube([30, 30, 30]).rotate([0, -40, 0]).translate([60, 0, 65])
]);

// Handle: ring segment (annulus clipped to the outer half)
let ring = difference(0.5, [
    cylinder(7, 18).rotate([90, 0, 0]).translate([-23, 0, 34]),
    cylinder(12, 11).rotate([90, 0, 0]).translate([-23, 0, 34])
]);
let handle = intersection(0.5, [
    ring,
    cube([34, 20, 72]).translate([-34, 0, 34])
]);

smooth_union(1.5, [
    smooth_union(4.0, [base, spout, handle]),
    lid
]).color(rgb("#6ca"))
