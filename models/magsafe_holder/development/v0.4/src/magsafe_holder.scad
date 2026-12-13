// Unreleased development: M10 detachable feet, shorter long legs, rebuilt fork.
use <components/magsafe-ring/ring-indexed-textured.scad>
use <components/vertical-support/support-adjustable-base.scad>
use <components/sculpted-leg/shared/modular-leg.scad>
use <components/m12-clamp-fasteners/shared/fastener_geometry.scad>
part = "assembly"; // assembly, layout, support, ring, leg_x, leg_y, foot, foot_stud, bolt, nut
$fn = 96;
module long_leg() { connector_tube(29.5); }
module short_leg() { connector_tube(25.1); }
module support() { support_adjustable_base(with_leveling_socket=false); }
module assembly() {
    support();
    for(a=[0,180]) rotate([0,0,a]) translate([11.5,0,0]) {
        long_leg(); translate([29.5,0,0]) detachable_foot();
        translate([29.5-8,0,0]) foot_stud();
    }
    for(a=[90,270]) rotate([0,0,a]) translate([15,0,0]) {
        short_leg(); translate([25.1,0,0]) detachable_foot();
        translate([25.1-8,0,0]) foot_stud();
    }
    translate([0,0,62.5]) rotate([0,112.5,0])
        translate([-(sqrt(24*24-8.7*8.7)+16),0,-18.4]) ring_indexed_textured();
    translate([0,22.5,62.5]) rotate([90,0,0]) clamp_bolt_textured();
    translate([0,-15,62.5]) rotate([90,0,0]) clamp_nut_textured();
}
module layout() {
    translate([-75,40,0]) ring_indexed_textured();
    translate([15,40,-5]) support();
    translate([60,40,-6.5]) long_leg();
    translate([-75,-40,-6.5]) short_leg();
    translate([-20,-40,8.25]) rotate([0,90,0]) translate([0,0,-14]) detachable_foot();
    translate([-20,-65,-9]) foot_stud();
    translate([20,-40,0]) clamp_bolt_textured();
    translate([60,-40,0]) clamp_nut_textured();
}
if(part=="assembly") assembly();
else if(part=="layout") layout();
else if(part=="support") translate([0,0,-5]) support();
else if(part=="ring") ring_indexed_textured();
else if(part=="leg_x") translate([0,0,-6.5]) long_leg();
else if(part=="leg_y") translate([0,0,-6.5]) short_leg();
else if(part=="foot") translate([0,0,-14]) detachable_foot();
else if(part=="foot_stud") translate([0,0,-9]) foot_stud();
else if(part=="bolt") clamp_bolt_textured();
else if(part=="nut") clamp_nut_textured();
else assert(false,"Unknown development part");

