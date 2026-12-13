// Indexed ring: textured arm exteriors and outer rim; smooth annular faces.
// Preserve the MagSafe seat, alignment collar, bore and indexing teeth.
include <shared/ring_geometry.scad>

ring_outer_edge_radius = 1;
ring_texture_pitch = 1.6;
ring_texture_cutter_radius = 0.6;
ring_texture_depth = 0.25;
ring_texture_join_keepout_angle = 22;

module ring_outer_dimple_cutters() {
    outer = ring_outer_diameter/2;
    bottom = magsafe_protrusion;
    top = magsafe_edge_thickness+flange_thickness;
    row_pitch = ring_texture_pitch*sqrt(3)/2;
    count = round(2*PI*outer/ring_texture_pitch);
    // Complete cutters remain clear of both flat annular faces.
    for (row = [0:floor((top-bottom)/row_pitch)])
        for (column = [0:count-1])
            let(z = bottom+0.9+row*row_pitch,
                a = (column+(row%2)/2)*360/count,
                radial = outer+ring_texture_cutter_radius-ring_texture_depth)
                if (z+ring_texture_cutter_radius < top-0.2
                    && a > ring_texture_join_keepout_angle
                    && a < 360-ring_texture_join_keepout_angle)
                    translate([radial*cos(a),radial*sin(a),z])
                        sphere(r = ring_texture_cutter_radius,$fn = 16);
}

module clamp_arm_outer_dimples() {
    // Keep the recesses, teeth, bolt bore, collar and inward clamping faces intact.
    outer_y = block_gap/2+block_thickness+block_join_overlap;
    for (side=[-1,1])
        for (row=[0:floor(block_height_z/(ring_texture_pitch*sqrt(3)/2))])
            for (column=[0:ceil(block_radial_width/ring_texture_pitch)])
                let(x=block_inner_x+0.9+(column+(row%2)/2)*ring_texture_pitch,
                    z=block_front_z+0.9+row*ring_texture_pitch*sqrt(3)/2,
                    radial=sqrt(pow(x-block_hole_center_x,2)+pow(z-block_hole_center_z,2)))
                    if (radial > index_recess_diameter/2+ring_texture_cutter_radius+0.4)
                        translate([x,side*(outer_y+ring_texture_cutter_radius-ring_texture_depth),z])
                            sphere(r=ring_texture_cutter_radius,$fn=16);
}


function clamp_segment_length(i) = norm(clamp_profile_points[(i+1)%len(clamp_profile_points)]-clamp_profile_points[i]);
function clamp_perimeter_sum(i) = i<=0 ? 0 : clamp_segment_length(i-1)+clamp_perimeter_sum(i-1);
function clamp_perimeter_sample(s,i=0) =
    s<clamp_segment_length(i) || i==len(clamp_profile_points)-1
    ? let(a=clamp_profile_points[i],b=clamp_profile_points[(i+1)%len(clamp_profile_points)],
        d=b-a,l=norm(d),p=a+d*s/l) [p[0],p[1],d[1]/l,-d[0]/l]
    : clamp_perimeter_sample(s-clamp_segment_length(i),i+1);

module clamp_arm_edge_dimples() {
    // Sample the actual convex outline so no cutters are buried inside the wedge.
    perimeter=clamp_perimeter_sum(len(clamp_profile_points));
    count=round(perimeter/ring_texture_pitch);
    offset=ring_texture_cutter_radius-ring_texture_depth;
    for(side=[-1,1]) for(row=[0:3]) for(i=[0:count-1])
        let(p=clamp_perimeter_sample((i+(row%2)/2)*perimeter/count),
            x=block_inner_x+p[0]+offset*p[2],
            z=block_front_z+p[1]+offset*p[3],
            y=side*(block_gap/2+0.9+row*ring_texture_pitch))
            translate([x,y,z]) sphere(r=ring_texture_cutter_radius,$fn=16);
}

module protected_ring_front_and_seat() {
    // Shield the complete parent ring from arm-edge cutters, including buried
    // wedge/ring overlap.
    translate([0,0,-2]) cylinder(d=ring_outer_diameter+2*ring_texture_cutter_radius,
        h=2+magsafe_edge_thickness+flange_thickness+ring_texture_cutter_radius);
    // Preserve the cylindrical charger fit and the retaining ledge.
    translate([0,0,-2]) cylinder(d=magsafe_diameter+2*epsilon,
        h=2+magsafe_edge_thickness+epsilon);
    translate([0,0,-2]) cylinder(d=flange_opening_diameter+2*epsilon,
        h=2+magsafe_edge_thickness+flange_thickness+epsilon);
}

module protected_arm_dimples() {
    difference() {
        union() { clamp_arm_outer_dimples(); clamp_arm_edge_dimples(); }
        protected_ring_front_and_seat();
    }
}

module ring_indexed_textured() {
    color(holder_color)
        difference() {
            holder_with_index_inserts(outer_edge_radius = ring_outer_edge_radius);
            ring_outer_dimple_cutters();
            protected_arm_dimples();
        }
}

ring_indexed_textured();

