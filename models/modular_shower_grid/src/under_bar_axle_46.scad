// Lower bar with two through holes and a transverse half-round beam seat.
// Dimensions in millimetres; Z=0 is the underside.
length = 46;
width = 8;
height = 14;
hole_diameter = 6;
hole_axes = [6, 40];
axle_axis = 20;
axle_diameter = 11.5;
epsilon = 0.02;
$fn = 96;

assert(axle_diameter / 2 < height);
assert(hole_diameter < width);

difference() {
    cube([length, width, height]);
    for (x = hole_axes)
        translate([x, width / 2, -epsilon])
            cylinder(h = height + 2 * epsilon, d = hole_diameter);
    // Axis runs across Y, perpendicular to the bar; the beam is half recessed.
    translate([axle_axis, -epsilon, height])
        rotate([-90, 0, 0])
            cylinder(h = width + 2 * epsilon, d = axle_diameter);
}

echo("Overall dimensions", [length, width, height]);
echo("Hole axes", hole_axes);
echo("Beam seat center / diameter / depth", [axle_axis, axle_diameter, axle_diameter / 2]);
