// Double-ended M10 connector tubes and identical detachable round feet.
// Local X is the leg axis; the tabletop is Z=0 in assembled coordinates.
use <../../shared/vendor/dan-kirshner-threads/2.7/threads.scad>
$fn = 96;
connector_diameter = 15;
foot_diameter = 28;
foot_thickness = 8.25; // Extra 0.25 mm permits texture over the blind floor.
foot_edge_radius = 1;
axis_height = 14;
socket_diameter = 10.7; // Same 0.7 mm diametral allowance as the tested M12 pair.
thread_diameter = 10;
thread_pitch = 1.5;
stud_length = 8; // Engagement into the connector tube.
foot_socket_depth = 6;
foot_floor_thickness = 2;
foot_stud_length = foot_socket_depth+stud_length; // 14 mm.
foot_stud_hex_key = 5;
foot_stud_hex_clearance_per_side = 0.05;
foot_stud_hex_depth = 3;
assert(foot_thickness-foot_socket_depth-texture_depth >= foot_floor_thickness);
assert(foot_stud_length-2*foot_stud_hex_depth == 8);
socket_depth = 8.35;
short_tube_length = 25.1; // Tube unchanged; new total reach is 33.35 mm.
long_tube_length = 29.5; // Tube unchanged; new total reach is 37.75 mm.
texture_pitch = 1.6;
texture_radius = 0.6;
texture_depth = 0.25;
eps = 0.05;

module axial_cylinder(d,h) { rotate([0,90,0]) cylinder(d=d,h=h); }
module socket_cutter() {
    translate([-eps,0,0]) rotate([0,90,0])
        metric_thread(diameter=socket_diameter,pitch=thread_pitch,
            length=socket_depth+eps,internal=true,leadin=3,test=$preview);
}
module cylindrical_dimples(d,length,border=0.9) {
    row_pitch=texture_pitch*sqrt(3)/2;
    count=round(PI*d/texture_pitch);
    for(row=[0:floor(length/row_pitch)])
        let(x=border+row*row_pitch)
            if(x<length-border)
                for(column=[0:count-1])
                    let(a=(column+(row%2)/2)*360/count,
                        r=d/2+texture_radius-texture_depth)
                        translate([x,r*cos(a),r*sin(a)])
                            sphere(r=texture_radius,$fn=16);
}
module connector_tube(length) {
    assert(length > 2*socket_depth+4);
    color("#C4D7BF") translate([0,0,axis_height]) difference() {
        axial_cylinder(connector_diameter,length);
        socket_cutter();
        // Reverse the socket axis without reversing the thread handedness.
        translate([length,0,0]) rotate([0,0,180]) socket_cutter();
        cylindrical_dimples(connector_diameter,length);
    }
}
module foot_envelope() {
    r=foot_diameter/2; f=foot_edge_radius; steps=12;
    profile=concat([[0,0]],
        [for(i=[0:steps]) let(a=-90+i*90/steps)
            [r-f+f*cos(a),f+f*sin(a)]],
        [for(i=[0:steps]) let(a=i*90/steps)
            [r-f+f*cos(a),foot_thickness-f+f*sin(a)]],[[0,foot_thickness]]);
    rotate([0,90,0]) rotate_extrude(convexity=4) polygon(profile);
}
module foot_face_dimples(wide_outer_dimples=false) {
    // Keep the outside face smooth by default and the tube contact flat.
    for(side=wide_outer_dimples ? [0,1] : [0])
        for(i=[-9:9]) for(j=[-9:9])
            let(wide=side==1 && wide_outer_dimples,
                pitch=wide ? 2.2 : texture_pitch,
                radius=wide ? 1.05 : texture_radius,
                y=i*pitch+(j%2)*pitch/2,
                z=j*pitch*sqrt(3)/2,rad=sqrt(y*y+z*z))
                if(rad<foot_diameter/2-foot_edge_radius-radius
                    && (side==1 || rad>connector_diameter/2+texture_radius))
                    translate([side==1 ? foot_thickness+radius-texture_depth
                        : -radius+texture_depth,y,z])
                        sphere(r=radius,$fn=wide ? 32 : 16);
}
module foot_blind_socket() {
    // Finish at exactly X=6: 2.25 mm before texture, at least 2 mm under dimples.
    translate([-eps,0,0]) rotate([0,90,0])
        metric_thread(diameter=socket_diameter,pitch=thread_pitch,
            length=foot_socket_depth+eps,internal=true,leadin=3,test=$preview);
}

module detachable_foot(wide_outer_dimples=false) {
    color("#E6CAB6") translate([0,0,axis_height]) difference() {
        foot_envelope();
        foot_blind_socket();
        cylindrical_dimples(foot_diameter,foot_thickness,1.2);
        foot_face_dimples(wide_outer_dimples);
    }
}

module foot_stud() {
    // Local X=0..14. In assembly, X=0..8 sits in the tube and X=8..14 in the foot.
    hex_af=foot_stud_hex_key+2*foot_stud_hex_clearance_per_side;
    color("#CFC6E2") translate([0,0,axis_height]) rotate([0,90,0]) difference() {
        metric_thread(diameter=thread_diameter,pitch=thread_pitch,
            length=foot_stud_length,internal=false,leadin=2,test=$preview);
        translate([0,0,-eps]) cylinder(d=hex_af/cos(30),
            h=foot_stud_hex_depth+eps,$fn=6);
        translate([0,0,foot_stud_length-foot_stud_hex_depth])
            cylinder(d=hex_af/cos(30),h=foot_stud_hex_depth+eps,$fn=6);
    }
}
