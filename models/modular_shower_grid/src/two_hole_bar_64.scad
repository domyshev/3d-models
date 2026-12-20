// Separate 64 mm bar with opposite-side knob recesses.
// The holes pass through the 24 mm dimension; dimensions are in millimetres.
length = 64;
width = 8;
through_depth = 24;
hole_diameter = 6;
bottom_recess_axes = [23, 57];
top_recess_axes = [6];
plain_hole_axes = [40];
hole_axes = concat(bottom_recess_axes, top_recess_axes, plain_hole_axes);
recess_diameter = 10;
recess_depth = 6.1;
epsilon = 0.02;
$fn = 96;

assert(hole_diameter < width);
assert(min(hole_axes) > hole_diameter / 2 && max(hole_axes) < length - hole_diameter / 2);

difference() {
    cube([length, width, through_depth]);
    for (x = hole_axes)
        translate([x, width / 2, -epsilon])
            cylinder(h = through_depth + 2 * epsilon, d = hole_diameter);
    // Clearance for a knob at the bottom of each hole.
    for (x = bottom_recess_axes)
        translate([x, width / 2, -epsilon])
            cylinder(h = recess_depth + epsilon, d = recess_diameter);
    // The additional holes have matching recesses on the opposite face.
    for (x = top_recess_axes)
        translate([x, width / 2, through_depth - recess_depth])
            cylinder(h = recess_depth + epsilon, d = recess_diameter);
}

echo("Overall dimensions", [length, width, through_depth]);
echo("Bottom recess axes from the same end", bottom_recess_axes);
echo("Top recess axes from the same end", top_recess_axes);
echo("Plain hole axes from the same end", plain_hole_axes);
echo("Hole diameter", hole_diameter);
echo("Knob recess diameter and depth", [recess_diameter, recess_depth]);
