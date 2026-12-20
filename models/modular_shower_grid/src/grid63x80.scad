// Rectangular companion to grid.scad, with two parallel internal bars.
// Dimensions are in millimetres; the origin is the lower outer corner.

short_size = 63;
long_size = 80;
frame_width = 8;
frame_height = 8;
grid_width = 4;
grid_height = 4;
bolt_hole_diameter = 6;
pitch = 17;

$fn = 64;
epsilon = 0.02;
short_cells = 3;
long_cells = 4;
short_inner = short_size - 2 * frame_width;
long_inner = long_size - 2 * frame_width;
clear_opening = pitch - grid_width;
grid_z = (frame_height - grid_height) / 2;
frame_axis = frame_width / 2;

assert(short_inner == short_cells * clear_opening + (short_cells - 1) * grid_width);
assert(long_inner == long_cells * clear_opening + (long_cells - 1) * grid_width);

function bar_axis(i) = frame_width + i * pitch - grid_width / 2;
function cell_axis(i) = frame_width + i * pitch + clear_opening / 2;

module frame_and_grid() {
    union() {
        difference() {
            cube([short_size, long_size, frame_height]);
            translate([frame_width, frame_width, -epsilon])
                cube([short_inner, long_inner, frame_height + 2 * epsilon]);
        }
        // Bars divide the short side and run the length of the panel.
        for (i = [1 : short_cells - 1])
            translate([bar_axis(i) - grid_width / 2, frame_width - epsilon, grid_z])
                cube([grid_width, long_inner + 2 * epsilon, grid_height]);
    }
}

module vertical_holes() {
    // On each short rail, keep the original pattern.
    for (i = [1 : short_cells - 1])
        for (side = [frame_axis, long_size - frame_axis])
            translate([bar_axis(i), side, -epsilon])
                cylinder(h = frame_height + 2 * epsilon, d = bolt_hole_diameter);
    // Four holes through each long rail face, between the edge holes.
    for (i = [0 : long_cells - 1])
        for (side = [frame_axis, short_size - frame_axis])
            translate([side, cell_axis(i), -epsilon])
                cylinder(h = frame_height + 2 * epsilon, d = bolt_hole_diameter);
}

module horizontal_holes() {
    for (i = [0 : short_cells - 1])
        for (side = [frame_axis, long_size - frame_axis])
            translate([cell_axis(i), side, frame_height / 2])
                rotate([90, 0, 0])
                    cylinder(h = frame_width + 2 * epsilon,
                             d = bolt_hole_diameter, center = true);
    // Three edge-facing holes align with the square panel when upright.
    for (i = [1 : long_cells - 1])
        for (side = [frame_axis, short_size - frame_axis])
            translate([side, bar_axis(i), frame_height / 2])
                rotate([0, 90, 0])
                    cylinder(h = frame_width + 2 * epsilon,
                             d = bolt_hole_diameter, center = true);
}

difference() {
    frame_and_grid();
    vertical_holes();
    horizontal_holes();
}

echo("Outer dimensions", [short_size, long_size, frame_height]);
echo("Grid axes", [for (i = [1 : short_cells - 1]) bar_axis(i)]);
