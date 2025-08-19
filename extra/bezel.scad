// units: mm
//
// dimensions given as [x=width, y=height, z=depth]
//
// export VRML for KiCad with:
//
// openscad --export-format binstl --o bezel.stl bezel.scad
// ctmconv bezel.stl bezel.wrl --calc-normals --scale 0.3937
//
// material Material {
//         diffuseColor 0.2 0.2 0.2
//         ambientIntensity 0.2
//         specularColor 1.0 1.0 1.0
//         shininess 0.8
//         transparency 0.2
// }

fn = 32;

// exported face plate outline, 3/16" (4.7625mm)
color("#222a") {
    linear_extrude(height=4.7625, convexity=10, center=true, $fn=fn) {
        import("cam/flopxr-User_2.dxf");
    }
}
