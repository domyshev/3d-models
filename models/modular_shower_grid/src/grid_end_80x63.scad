// End wall for the four-panel basket. All dimensions are in millimetres.
// X spans the base width, Y becomes height when upright, Z is thickness.
// Y=-8..0 overlaps the base edge; Y=0..63 stands above the base.
width = 80;
height = 63;
frame_width = 8;
frame_height = 8;
bar_width = 4;
bar_height = 4;
hole_diameter = 6;
pitch = 17;
epsilon = 0.02;
$fn = 64;
bar_z = (frame_height - bar_height) / 2;

function bar_axis(i) = frame_width + i * pitch - bar_width / 2;
function cell_axis(i) = frame_width + i * pitch + (pitch - bar_width) / 2;

module wall() {
    union() {
        // External lower strip overlaps the base end to align its side holes.
        translate([0, -frame_width, 0]) cube([width, frame_width + epsilon, frame_height]);
        difference() {
            cube([width, height, frame_height]);
            // The opening reaches the base-overlap strip: no extra lower rail.
            translate([frame_width, -epsilon, -epsilon])
                cube([width - 2 * frame_width, height - frame_width + epsilon,
                      frame_height + 2 * epsilon]);
        }
        // Two horizontal bars at the heights of the existing long walls.
        for (i = [1 : 2])
            translate([frame_width - epsilon, bar_axis(i) - bar_width / 2, bar_z])
                cube([width - 2 * frame_width + 2 * epsilon, bar_width, bar_height]);
    }
}

module holes() {
    // Four lower face holes match the square base panel's end-facing holes.
    for (i = [0 : 3], side = [-frame_width / 2, height - frame_width / 2])
        translate([cell_axis(i), side, -epsilon])
            cylinder(h = frame_height + 2 * epsilon, d = hole_diameter);
    // Three face holes per upright rail match the long walls' end-facing holes.
    for (i = [0 : 2], side = [frame_width / 2, width - frame_width / 2])
        translate([side, cell_axis(i), -epsilon])
            cylinder(h = frame_height + 2 * epsilon, d = hole_diameter);
    // Preserve the complementary edge-facing pattern on the frame.
    for (i = [1 : 3], side = [height - frame_width / 2])
        translate([bar_axis(i), side, frame_height / 2])
            rotate([90, 0, 0])
                cylinder(h = frame_width + 2 * epsilon, d = hole_diameter, center = true);
}

difference() {
    wall();
    holes();
}

echo("Outer dimensions including base overlap", [width, height + frame_width, frame_height]);
echo("Height above base", height);
echo("Base edge hole axes", [for (i = [0 : 3]) cell_axis(i)]);
echo("Long-wall end hole axes", [for (i = [0 : 2]) cell_axis(i)]);
