// Two-colour P1S PRO badge. Black backing, red flush inlay.
// Default size: 130 x 28 mm.
// 1.2 mm thick, with a 0.4 mm inlay.
PART="both";
SCALE=2;
FACE_DOWN=true;
W=65*SCALE;
H=14*SCALE;
R=0.8*SCALE;
T=1.2;
INLAY=0.4;
$fn=48;
include <P1S-PRO-polygons.scad>
module outline(){
    hull() for(x=[R,W-R]) for(y=[R,H-R])
        translate([x,y]) circle(r=R);
}
module art2d() { scale([SCALE,SCALE]) artwork(); }
module lettering(){
    translate([0,0,T-INLAY]) linear_extrude(INLAY) art2d();
}
module base(){
    difference(){
        linear_extrude(T) outline();
        translate([0,0,T-INLAY]) linear_extrude(INLAY+.02) art2d();
    }
}
module orient(){
    if(FACE_DOWN) translate([0,H,T]) rotate([180,0,0]) children();
    else children();
}
orient(){
    if(PART=="base" || PART=="both") color("#101010") base();
    if(PART=="lettering" || PART=="both") color("#e14042") lettering();
}
