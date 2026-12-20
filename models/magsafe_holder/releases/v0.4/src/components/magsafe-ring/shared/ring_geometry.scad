// Shared geometry for the plain-recess and indexed ring experiments.
// Derived from the indexed-ring component experiment.
$fn = 96;





// Parameters required by the imported, physically tested holder modules.
magsafe_diameter = 56;
magsafe_edge_thickness = 5.5;
magsafe_protrusion = 0.8;

ring_wall = 4;
pocket_depth = magsafe_edge_thickness - magsafe_protrusion;
flange_radial_width = 4;
flange_thickness = 2;
ring_outer_diameter = magsafe_diameter + 2 * ring_wall;
flange_opening_diameter = magsafe_diameter - 2 * flange_radial_width;
ring_inner_radius = magsafe_diameter / 2;
flange_relief_base_width = 4;
flange_relief_angles = [-90, 90, 180];

block_face_scale = 1.6;
block_radial_width = 20 * block_face_scale;
block_height_z = 22 * block_face_scale;
block_thickness = 6;
block_gap = 5;
block_corner_radius = 16;
removed_ring_width = 2 * block_thickness + block_gap;
block_join_overlap = 0.2;
flange_opening_radius = flange_opening_diameter / 2;
block_outer_y = removed_ring_width / 2 + block_join_overlap;
block_inner_x = sqrt(
    flange_opening_radius * flange_opening_radius
        - block_outer_y * block_outer_y
);
block_front_z = magsafe_protrusion;
block_hole_center_x = block_inner_x + block_radial_width / 2;
block_hole_center_z = block_front_z + block_height_z / 2;

block_hole_diameter = 13;
clamp_alignment_collar_depth = 3;
clamp_alignment_collar_radial_wall = 3;
clamp_alignment_collar_outer_diameter = block_hole_diameter
    + 2 * clamp_alignment_collar_radial_wall;

epsilon = 0.05;
holder_color = "#4F86C6";
insert_color = "#D88932";

// The holder receives only two plain cylindrical recesses. There are no
// teeth, tooth grooves, or insert geometry in the holder itself.
index_recess_diameter = 21;
index_recess_depth = 0.8;

// The loose insert is exactly 1 mm smaller than the recess diameter.
index_insert_diameter = index_recess_diameter - 1; // 20 mm.
index_insert_hole_diameter = block_hole_diameter; // 13 mm.
index_insert_body_thickness = index_recess_depth; // 0.8 mm.

index_tooth_count = 48;
index_tooth_height = 0.7;
index_tooth_valley_height = 0.1;
index_tooth_root_overlap = 0.05;
index_tooth_edge_inset = 0.05;
index_tooth_angular_fill = 0.9;
index_tooth_step_angle = 360 / index_tooth_count;

assert(
    index_insert_diameter == index_recess_diameter - 1,
    "The toothed insert must be 1 mm smaller than the cylindrical recess"
);
assert(
    index_insert_diameter > index_insert_hole_diameter,
    "The toothed insert needs material around the M12 clearance hole"
);
assert(
    index_recess_depth < block_thickness,
    "The cylindrical recess must not cut through a clamp arm"
);

function polar3(radius, angle, normal_position) = [
    radius * cos(angle),
    radius * sin(angle),
    normal_position
];

module cylindrical_recess_positive_y() {
    outer_face_y = block_gap / 2
        + block_thickness
        + block_join_overlap;

    translate([
        block_hole_center_x,
        outer_face_y + epsilon,
        block_hole_center_z
    ])
        rotate([90, 0, 0])
            cylinder(
                d = index_recess_diameter,
                h = index_recess_depth + 2 * epsilon
            );
}

module cylindrical_recesses() {
    cylindrical_recess_positive_y();
    mirror([0, 1, 0])
        cylindrical_recess_positive_y();
}

module holder_with_plain_recesses(outer_edge_radius = 0) {
    color(holder_color)
        difference() {
            circle_holder(outer_edge_radius);
            cylindrical_recesses();
        }
}

module index_tooth(tooth_index) {
    // Keep every tooth fully inside the annular body's inner and outer edges,
    // and leave a narrow angular valley between neighbours. This eliminates
    // coincident walls while the root still overlaps the body vertically.
    inner_radius = index_insert_hole_diameter / 2
        + index_tooth_edge_inset;
    outer_radius = index_insert_diameter / 2
        - index_tooth_edge_inset;
    center_angle = tooth_index * index_tooth_step_angle;
    half_step = index_tooth_step_angle
        * index_tooth_angular_fill / 2;
    left_angle = center_angle - half_step;
    right_angle = center_angle + half_step;
    root_height = index_insert_body_thickness
        - index_tooth_root_overlap;
    valley_height = index_insert_body_thickness
        + index_tooth_valley_height;
    peak_height = index_insert_body_thickness
        + index_tooth_height;

    points = [
        // Six-point planar root embedded in the flat insert body.
        polar3(inner_radius, left_angle, root_height),
        polar3(outer_radius, left_angle, root_height),
        polar3(outer_radius, center_angle, root_height),
        polar3(outer_radius, right_angle, root_height),
        polar3(inner_radius, right_angle, root_height),
        polar3(inner_radius, center_angle, root_height),

        // Two sloped roof facets meeting at the tooth ridge.
        polar3(inner_radius, left_angle, valley_height),
        polar3(outer_radius, left_angle, valley_height),
        polar3(outer_radius, center_angle, peak_height),
        polar3(outer_radius, right_angle, valley_height),
        polar3(inner_radius, right_angle, valley_height),
        polar3(inner_radius, center_angle, peak_height)
    ];

    faces = [
        [6, 7, 8], [6, 8, 11],
        [11, 8, 9], [11, 9, 10],
        [0, 2, 1], [0, 5, 2],
        [5, 3, 2], [5, 4, 3],
        [0, 1, 7], [0, 7, 6],
        [1, 2, 8], [1, 8, 7],
        [2, 3, 9], [2, 9, 8],
        [3, 4, 10], [3, 10, 9],
        [4, 5, 11], [4, 11, 10],
        [5, 0, 6], [5, 6, 11]
    ];

    polyhedron(points = points, faces = faces, convexity = 2);
}

module index_insert() {
    // One closed annular mesh, with a 0.15 mm embedded back face. The previous
    // recess cutter overshot its floor by epsilon, leaving an unintended gap.
    // Preserve the 48 ridges, 20 mm diameter and original exposed ridge height.
    n=4*index_tooth_count;
    function angle(i)=floor(i/4)*index_tooth_step_angle+
        [-0.5,-0.45,0,0.45][i%4]*index_tooth_step_angle;
    function roof(i)=index_insert_body_thickness+
        [0,index_tooth_valley_height,index_tooth_height,index_tooth_valley_height][i%4];
    ri=index_insert_hole_diameter/2-0.1; // Trim the common bore after union.
    ro=index_insert_diameter/2;
    points=concat(
        [for(i=[0:n-1]) polar3(ri,angle(i),-0.15)],
        [for(i=[0:n-1]) polar3(ro,angle(i),-0.15)],
        [for(i=[0:n-1]) polar3(ri,angle(i),roof(i))],
        [for(i=[0:n-1]) polar3(ro,angle(i),roof(i))]);
    faces=[for(i=[0:n-1]) let(j=(i+1)%n) each [
        [i,j,n+j],[i,n+j,n+i],
        [2*n+i,3*n+i,3*n+j],[2*n+i,3*n+j,2*n+j],
        [i,2*n+i,2*n+j],[i,2*n+j,j],
        [n+i,n+j,3*n+j],[n+i,3*n+j,3*n+i]]];
    // OpenSCAD polyhedra use clockwise outward faces.
    color(insert_color) polyhedron(points=points,
        faces=[for(f=faces) [f[2],f[1],f[0]]],convexity=4);
}

module positive_y_positioned_index_insert() {
    outer_face_y = block_gap / 2
        + block_thickness
        + block_join_overlap;
    recess_floor_y = outer_face_y - index_recess_depth;

    translate([
        block_hole_center_x,
        recess_floor_y,
        block_hole_center_z
    ])
        rotate([-90, 0, 0])
            index_insert();
}

module positioned_index_inserts() {
    positive_y_positioned_index_insert();
    mirror([0, 1, 0])
        positive_y_positioned_index_insert();
}

module index_recess_channel_positive_y() {
    // Cut only the clearance moat, retaining an integral solid core under teeth.
    difference() {
        cylindrical_recess_positive_y();
        translate([block_hole_center_x,
            block_gap/2+block_thickness+block_join_overlap-0.1,
            block_hole_center_z])
            rotate([90,0,0]) cylinder(d=index_insert_diameter+0.1,
                h=index_recess_depth+4*epsilon);
    }
}

module holder_with_index_inserts(outer_edge_radius = 0) {
    difference() {
        union() {
            difference() {
                circle_holder(outer_edge_radius);
                index_recess_channel_positive_y();
                mirror([0,1,0]) index_recess_channel_positive_y();
            }
            positioned_index_inserts();
        }
        // One common bore also removes all coincident inner insert surfaces.
        clamp_bolt_hole();
    }
}

module annulus(outer_diameter, inner_diameter, height) {
    difference() {
        cylinder(d = outer_diameter, h = height);
        translate([0, 0, -epsilon])
            cylinder(
                d = inner_diameter,
                h = height + 2 * epsilon
            );
    }
}

module ring_with_flange_raw() {
    union() {
        // The puck projects 0.8 mm above the front edge of this wall.
        translate([0, 0, magsafe_protrusion])
            annulus(
                ring_outer_diameter,
                magsafe_diameter,
                pocket_depth
            );

        // Bottom support: 2 mm thick and projecting 4 mm inward.
        translate([0, 0, magsafe_edge_thickness])
            annulus(
                ring_outer_diameter,
                flange_opening_diameter,
                flange_thickness
            );
    }
}

module ring_outer_rounding_envelope(radius) {
    bottom = magsafe_protrusion;
    top = magsafe_edge_thickness+flange_thickness;
    outer = ring_outer_diameter/2;
    steps = 16;
    assert(radius > 0 && 2*radius < top-bottom);
    assert(radius < ring_wall);
    profile = concat([[0,bottom]], [
        for (i = [0:steps]) let(a = -90+i*90/steps)
            [outer-radius+radius*cos(a),bottom+radius+radius*sin(a)]
    ], [
        for (i = [0:steps]) let(a = i*90/steps)
            [outer-radius+radius*cos(a),top-radius+radius*sin(a)]
    ], [[0,top]]);
    rotate_extrude(convexity = 4) polygon(profile);
}

module closed_ring_with_flange(outer_edge_radius = 0) {
    if (outer_edge_radius > 0) {
        intersection() {
            ring_with_flange_raw();
            ring_outer_rounding_envelope(outer_edge_radius);
        }
    } else {
        ring_with_flange_raw();
    }
}

module flange_relief_cut() {
    translate([0, 0, magsafe_edge_thickness - epsilon])
        linear_extrude(height = flange_thickness + 2 * epsilon)
            polygon([
                [ring_inner_radius, 0],
                [flange_opening_radius-epsilon, -flange_relief_base_width / 2],
                [flange_opening_radius-epsilon, flange_relief_base_width / 2]
            ]);
}

module flange_relief_cuts() {
    for (relief_angle = flange_relief_angles)
        rotate([0, 0, relief_angle])
            flange_relief_cut();
}

module split_ring_with_flange(outer_edge_radius = 0) {
    difference() {
        closed_ring_with_flange(outer_edge_radius);

        // Remove a straight 17 mm section on the +X side of the ring.
        translate([
            0,
            -removed_ring_width / 2,
            -epsilon
        ])
            cube([
                ring_outer_diameter / 2 + epsilon,
                removed_ring_width,
                magsafe_edge_thickness
                    + flange_thickness
                    + 2 * epsilon
            ]);

        // Three triangular flex cuts in the lower retaining flange.
        flange_relief_cuts();
    }
}

// The pivot disk matches the support's 11.5 mm ear radius exactly.
// Its convex tangent wedge ends at the ring seat; pivot and tooth centers stay fixed.
clamp_profile_points = [
    [0.000000000,0.000000000],
    [9.632389488,0.000000000],
    [22.389057680,8.038099459],
    [23.000756434,8.476436587],
    [23.582476874,8.953842214],
    [24.131727984,9.468272016],
    [24.646157786,10.017523126],
    [25.123563413,10.599243566],
    [25.561900541,11.210942320],
    [25.959292144,11.850000000],
    [26.314036528,12.513680062],
    [26.624614624,13.199140528],
    [26.889696489,13.903446149],
    [27.108147002,14.623580981],
    [27.279030725,15.356461297],
    [27.401615906,16.098948789],
    [27.475377617,16.847864014],
    [27.500000000,17.600000000],
    [27.475377617,18.352135986],
    [27.401615906,19.101051211],
    [27.279030725,19.843538703],
    [27.108147002,20.576419019],
    [26.889696489,21.296553851],
    [26.624614624,22.000859472],
    [26.314036528,22.686319938],
    [25.959292144,23.350000000],
    [25.561900541,23.989057680],
    [25.123563413,24.600756434],
    [24.646157786,25.182476874],
    [24.131727984,25.731727984],
    [23.582476874,26.246157786],
    [23.000756434,26.723563413],
    [22.389057680,27.161900541],
    [21.750000000,27.559292144],
    [21.086319938,27.914036528],
    [20.400859472,28.224614624],
    [19.696553851,28.489696489],
    [18.976419019,28.708147002],
    [18.243538703,28.879030725],
    [17.501051211,29.001615906],
    [16.752135986,29.075377617],
    [16.000000000,29.100000000],
    [15.247864014,29.075377617],
    [14.498948789,29.001615906],
    [13.756461297,28.879030725],
    [13.023580981,28.708147002],
    [12.303446149,28.489696489],
    [11.599140528,28.224614624],
    [10.913680062,27.914036528],
    [10.250000000,27.559292144],
    [9.610942320,27.161900541],
    [8.999243566,26.723563413],
    [8.417523126,26.246157786],
    [7.868272016,25.731727984],
    [7.353842214,25.182476874],
    [6.876436587,24.600756434],
    [6.438099459,23.989057680],
    [6.040707856,23.350000000],
    [5.685963472,22.686319938],
    [5.375385376,22.000859472],
    [5.110303511,21.296553851],
    [0.000000000,6.700000000]
];
module clamp_block_profile_2d() { polygon(clamp_profile_points); }

module rounded_clamp_block_solid(thickness) {
    edge = 0.5; // Preserve a solid rim outside the Ø21 indexing recess.
    steps = 8;
    // Convex loft rounds the extrusion edges without changing the arm envelope.
    for (i=[0:steps-1])
        hull() for (j=[i,i+1])
            let(a=j*90/steps, h=edge*(1-cos(a)), inset=edge*(1-sin(a))) {
                translate([0,0,h]) linear_extrude(0.01)
                    offset(delta=-inset) clamp_block_profile_2d();
                translate([0,0,thickness-h-0.01]) linear_extrude(0.01)
                    offset(delta=-inset) clamp_block_profile_2d();
            }
}

module upper_clamp_block() {
    overlap_thickness = block_thickness + block_join_overlap;
    union() {
        translate([block_inner_x,block_gap/2+overlap_thickness,block_front_z])
            rotate([90,0,0]) rounded_clamp_block_solid(overlap_thickness);
        // Unrounded seat bridge has real overlap with the unsplit parent ring.
        // It is clipped to the original outer circumference and cleared by the
        // common charger/flange envelope cuts below, preserving the puck fit.
        intersection() {
            translate([block_inner_x,block_gap/2,block_front_z])
                cube([ring_outer_diameter/2-block_inner_x,
                    block_thickness+block_join_overlap+1.5,
                    magsafe_edge_thickness+flange_thickness-block_front_z]);
            ring_outer_rounding_envelope(1);
        }
    }
}

module clamp_blocks() {
    // The two blocks occupy 6 mm each inside the removed 17 mm section.
    upper_clamp_block();
    mirror([0, 1, 0])
        upper_clamp_block();
}

module holder_inner_envelope_cuts() {
    // Keep the front portion flush with the Ø56 MagSafe circumference.
    translate([0, 0, -epsilon])
        cylinder(
            d = magsafe_diameter,
            h = magsafe_edge_thickness + 2 * epsilon
        );

    // Continue the blocks exactly to the cylindrical Ø48 boundary of the
    // retaining flange throughout their rearward extension.
    translate([0, 0, magsafe_edge_thickness - epsilon])
        cylinder(
            d = flange_opening_diameter,
            h = block_front_z
                + block_height_z
                - magsafe_edge_thickness
                + 2 * epsilon
        );
}

module clamp_bolt_hole() {
    translate([
        block_hole_center_x,
        -removed_ring_width / 2 - block_join_overlap - epsilon,
        block_hole_center_z
    ])
        rotate([-90, 0, 0])
            cylinder(
                d = block_hole_diameter,
                h = removed_ring_width
                    + 2 * block_join_overlap
                    + 2 * epsilon
            );
}

module clamp_alignment_collar() {
    // A single annular guide projects from the +Y clamp arm into the gap.
    // The common bolt-hole subtraction supplies its 13 mm inner diameter.
    translate([
        block_hole_center_x,
        block_gap / 2 + epsilon,
        block_hole_center_z
    ])
        rotate([90, 0, 0])
            cylinder(
                d = clamp_alignment_collar_outer_diameter,
                h = clamp_alignment_collar_depth + epsilon
            );
}

module circle_holder(outer_edge_radius = 0) {
    color(holder_color)
        difference() {
            union() {
                split_ring_with_flange(outer_edge_radius);
                clamp_blocks();
                clamp_alignment_collar();
            }

            clamp_bolt_hole();
            holder_inner_envelope_cuts();
        }
}

