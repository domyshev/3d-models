// Assembly preview in millimetres. Print the individual parts in parts/.
panel_count = 4;
panel_size = 80;
frame = 8;
length = panel_count * panel_size;
show_mounts = true;
show_reference_rail = false;
show_panel_fasteners = false;
rail_diameter = 11;
rail_y = 20;
rail_z = -38;
$fn = 64;

module floor_panel() {
    import("parts/base-panel.stl", convexity = 10);
}

module long_wall() {
    // Swap the flat panel's axes into length, depth, and height.
    multmatrix([[0, 1, 0, 0], [0, 0, 1, 0], [1, 0, 0, frame], [0, 0, 0, 1]])
        import("parts/long-wall-panel.stl", convexity = 10);
}

module end_wall() {
    multmatrix([[0, 0, 1, 0], [1, 0, 0, 0], [0, 1, 0, frame], [0, 0, 0, 1]])
        import("parts/end-wall.stl", convexity = 10);
}

module rail_mount(x) {
    color("#a23c70")
        multmatrix([[0, 1, 0, x - frame / 2], [1, 0, 0, 0],
                    [0, 0, 1, -24], [0, 0, 0, 1]])
            import("parts/mount-bar.stl", convexity = 10);

    // Matching saddle faces enclose the rail. Their holes share the bar's axes.
    color("#a23c70")
        for (lower = [false, true])
            multmatrix([[0, 1, 0, x - frame / 2], [1, 0, 0, 0],
                        [0, 0, lower ? 1 : -1, lower ? rail_z - 14 : rail_z + 14],
                        [0, 0, 0, 1]])
                import("parts/tube-saddle.stl", convexity = 10);
}

module panel_joint() {
    color("#e8a615") {
        translate([0, 0, -14]) import("parts/stud-28.stl", convexity = 6);
        translate([0, 0, 8]) import("parts/knob.stl", convexity = 6);
        translate([0, 0, -8]) rotate([180, 0, 0])
            import("parts/knob.stl", convexity = 6);
    }
}

for (i = [0 : panel_count - 1]) {
    translate([i * panel_size, 0, 0]) color("#f2e9db") floor_panel();
    for (y = [0, panel_size - frame])
        translate([i * panel_size, y, 0])
            color(i == 0 || i == panel_count - 1 ? "#a23c70" : "#e8a615")
                long_wall();
}

for (x = [-frame, length]) translate([x, 0, 0]) color("#a23c70") end_wall();

if (show_mounts)
    for (x = [frame / 2, length - frame / 2]) rail_mount(x);

if (show_reference_rail)
    translate([-18, rail_y, rail_z]) rotate([0, 90, 0])
        color("silver") cylinder(d = rail_diameter, h = length + 36);

if (show_panel_fasteners) {
    for (i = [0 : panel_count - 1], x = [23, 40, 57], y = [4, 76])
        translate([i * panel_size + x, y, frame]) panel_joint();

    for (i = [1 : panel_count - 1], y = [14.5, 31.5, 48.5, 65.5])
        translate([i * panel_size, y, 4]) rotate([0, 90, 0]) panel_joint();

    for (i = [1 : panel_count - 1], y = [4, 76], z = [22.5, 39.5, 56.5])
        translate([i * panel_size, y, z]) rotate([0, 90, 0]) panel_joint();

    for (x = [0, length]) {
        for (y = [14.5, 31.5, 48.5, 65.5])
            translate([x, y, 4]) rotate([0, 90, 0]) panel_joint();
        for (y = [4, 76], z = [22.5, 39.5, 56.5])
            translate([x, y, z]) rotate([0, 90, 0]) panel_joint();
    }
}
