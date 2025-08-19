// units: mm
//
// about:
//
// 5.25" drive bay bracket for flopxr pcb
//
// dimensions based on ALPS DF35 series floppy drive
//
// export VRML for KiCad with:
//
// openscad --export-format binstl --o bracket.stl bracket.scad
// ctmconv bracket.stl bracket.wrl --calc-normals --scale 0.3937
//
// material Material {
//         diffuseColor 0.8 0.8 0.65
//         ambientIntensity 0.2
//         specularColor 0.0 0.0 0.0
//         shininess 0
//         transparency 0
// }

fn = 32;
pcb_t = 1.6; // bare PCB thickness
bkt_t = 2; // bracket thickness
m3_pilot_dia = 2.5; // pilot (or tapping) hole diameter
m3_hole_dia = 3.2; // M3 mounting hole diameter
m3_boss_dia = 8.0; // M3 mounting hole boss diameter

// back of PCB to top of PCB shield
mod_t = pcb_t + 11.25;

// pattern for PCB mounting holes
mod_pattern_w = 92.6;
mod_pattern_h = 18;

// pattern for drive bottom mounting holes
bkt_pattern_w = 94;
bkt_pattern_d = 70;

// offset from front surface of bezel for bottom mounting holes
bkt_setback = 70;

// OEM drive body width and height
drive_w = 102;
drive_h = 25.4;

// module mounting screw caps
// color("#f00") {
//     translate([-mod_pattern_w/2, -mod_pattern_h/2, 0]) {
//         for (i=[0:1]) {
//             for (j=[0:1]) {
//                 translate([i*mod_pattern_w, j*mod_pattern_h, 8]) {
//                     cylinder(h=4, r=5.5/2, center=true, $fn=fn);
//                 }
//             }
//         }
//     }
// }
color("#f0e7c4")
union() {
    // module mounting hole bosses and holes
    translate([-mod_pattern_w/2, -mod_pattern_h/2, 0]) {
        for (i=[0:1]) {
            for (j=[0:1]) {
                difference() {
                    hull() {
                        translate([i*mod_pattern_w, j*mod_pattern_h, 3]) {
                            cylinder(h=6, r=3.7, center=true, $fn=fn);
                        }
                        translate([i*(mod_pattern_w - 2.6) + 1.3,
                                   j*(mod_pattern_h - 12) + 6, 4]) {
                            cube([2, 1, 4], center=true);
                        }
                    }
                    translate([i*mod_pattern_w, j*mod_pattern_h, 4]) {
                        cylinder(h=8, r=m3_hole_dia/2,
                                 center=true, $fn=fn);
                    }
                }
            }
        }
    }
    // drive mounting hole bosses and holes
    rotate([90,0,0]) {
        translate([-bkt_pattern_w/2,
                   bkt_setback - bkt_pattern_d/2 - mod_t,
                   2 - drive_h/2]) {
            for (i=[0:1]) {
                for (j=[0:1]) {
                    translate([i*bkt_pattern_w, j*bkt_pattern_d, 0]) {
                        difference() {
                            hull() {
                                cylinder(4, r=m3_boss_dia/2,
                                         center=true, $fn=fn);
                                translate([-i*10 + 5, -j*10 + 5, 0]) {
                                    cube([bkt_t, bkt_t, 4], center=true);
                                }
                            }
                            cylinder(4, r=m3_hole_dia/2,
                                     center=true, $fn=fn);
                        }
                    }
                }
            }
        }
    }
    // drive rails
    for (i=[-1:2:1]) {
        union() {
            // front section
            hull() {
                translate([i * drive_w/2 - i * 6, -0.25, 3]) {
                    cube([bkt_t, 12.5, bkt_t], center=true);
                }
                translate([i * drive_w/2 - i * 6, 0, 8]) {
                    rotate([28,0,0]) {
                        cube([bkt_t, 12.5, bkt_t], center=true);
                    }
                }
            }
            hull() {
                translate([i * drive_w/2 - i * 6, 0, 8]) {
                    rotate([28,0,0]) {
                        cube([bkt_t, 12.5, bkt_t], center=true);
                    }
                }
                translate([i * drive_w/2 - i * 9, drive_h/2 - 4.2, 24]) {
                    cube([bkt_t, 8.4, bkt_t], center=true);
                }
            }
            // rear section
            hull() {
                translate([i * drive_w/2 - i * 9, drive_h/2 - 4.2, 24]) {
                    cube([bkt_t, 8.4, bkt_t], center=true);
                }
                translate([i * drive_w/2 - i * 9, drive_h/2 - 2, 92]) {
                    cube([bkt_t, 4, bkt_t], center=true);
                }
            }
        }
    }
}

// // exported pcb outline
// translate([0, 0, -pcb_t/2]) {
//     color("#046307"){
//         difference(){
//             linear_extrude(height=pcb_t, convexity=10, center=true, $fn=fn) {
//                 import("cam/flopxr-Edge_Cuts.dxf");
//             }
//             linear_extrude(height=2*pcb_t, convexity=10, center=true, $fn=fn) {
//                 import("cam/flopxr-User_1.dxf");
//             }
//         }
//     }
// }
