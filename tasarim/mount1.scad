// BIQU H2 V2S Lite Revo - MGN12H Direct-Drive Toolhead Mount
// Parametric OpenSCAD, single-piece concept
// Units: mm
//
// IMPORTANT:
// Verify the physical H2 V2S Lite Revo and EBB36 V1.2 dimensions
// against your actual hardware before printing a final part.

$fn = 64;

// ---------------- USER PARAMETERS ----------------

mgn_hole_pitch = 20;
mgn_hole_d = 3.4;
mgn_plate_w = 34;
mgn_plate_h = 34;
mgn_plate_t = 4.5;

h2_pitch = 35;
h2_hole_d = 3.4;

spine_w = 42;
spine_h = 72;
spine_t = 7;

revo_clear_d = 20.5;
revo_center_x = 0;
revo_center_z = 44;
revo_air_gap = 3.0;

blower_w = 50;
blower_h = 50;
blower_t = 10;
blower_mount_z = 16;

axial_w = 35;
axial_t = 10;
axial_mount_spacing = 29;
axial_center_z = 53;

board_w = 36;
board_h = 50;
board_t = 3;
ebb_mount_z = 39;
ebb_hole_d = 3.2;

rib_t = 3.2;
rib_depth = 5;
edge_r = 3;

duct_outer_d = 13;
duct_inner_d = 9;
duct_len = 22;
duct_angle = 18;
nozzle_z = 2.5;

lever_clearance = 8;


// ---------------- HELPERS ----------------

module rounded_box(size=[10,10,10], r=2, center=true) {
    x=size[0];
    y=size[1];
    z=size[2];

    hull() {
        for (sx=[-1,1], sy=[-1,1], sz=[-1,1])
            translate([
                sx*(x/2-r),
                sy*(y/2-r),
                sz*(z/2-r)
            ])
                sphere(r=r);
    }
}

module cyl_x(d,h) {
    rotate([0,90,0])
        cylinder(d=d,h=h,center=true);
}

module cyl_y(d,h) {
    rotate([90,0,0])
        cylinder(d=d,h=h,center=true);
}

module cyl_z(d,h) {
    cylinder(d=d,h=h,center=true);
}

module tapered_duct(d1=13,d2=9,len=22) {
    rotate([-90,0,0])
        cylinder(
            d1=d1,
            d2=d2,
            h=len,
            center=false
        );
}


// ---------------- MGN12H + H2 MAIN BODY ----------------

module mgn_adapter() {

    difference() {

        union() {

            // MGN12H carriage mounting pad

            translate([
                0,
                -spine_t/2 - mgn_plate_t/2,
                mgn_plate_h/2 - 2
            ])
                rounded_box(
                    [mgn_plate_w,mgn_plate_t,mgn_plate_h],
                    r=2.5
                );


            // Main structural spine

            translate([
                0,
                0,
                spine_h/2
            ])
                rounded_box(
                    [spine_w,spine_t,spine_h],
                    r=edge_r
                );


            // H2 mounting boss

            translate([
                0,
                spine_t/2 + 3.5,
                revo_center_z
            ])
                rounded_box(
                    [spine_w-4,10,50],
                    r=3
                );


            // Lower structural bridge

            translate([
                0,
                2,
                6
            ])
                rounded_box(
                    [spine_w+10,14,12],
                    r=3
                );
        }


        // ---------------- MGN12H 20x20 M3 PATTERN ----------------

        for (x=[
            -mgn_hole_pitch/2,
             mgn_hole_pitch/2
        ])

            for (z=[
                -mgn_hole_pitch/2,
                 mgn_hole_pitch/2
            ])

                translate([
                    x,
                    -spine_t/2 - mgn_plate_t/2 - 1,
                    mgn_plate_h/2 - 2 + z
                ])

                    rotate([90,0,0])
                        cylinder(
                            d=mgn_hole_d,
                            h=mgn_plate_t+4,
                            center=true
                        );


        // ---------------- H2 35x35 M3 PATTERN ----------------

        for (x=[
            -h2_pitch/2,
             h2_pitch/2
        ])

            for (z=[
                revo_center_z-h2_pitch/2,
                revo_center_z+h2_pitch/2
            ])

                translate([
                    x,
                    spine_t/2 + 4,
                    z
                ])

                    rotate([90,0,0])
                        cylinder(
                            d=h2_hole_d,
                            h=14,
                            center=true
                        );


        // ---------------- REVO CENTRAL CLEARANCE ----------------

        translate([
            0,
            0,
            revo_center_z
        ])
            cyl_y(
                revo_clear_d,
                spine_t+14
            );


        // Upper filament path

        translate([
            0,
            0,
            spine_h-9
        ])
            cyl_y(
                9,
                spine_t+14
            );


        // Side tension lever clearance

        translate([
            spine_w/2-2,
            1,
            revo_center_z+4
        ])

            rounded_box(
                [lever_clearance,spine_t+16,20],
                r=2
            );


        // Lightweighting windows

        for (x=[-9,9])

            translate([
                x,
                0,
                28
            ])

                rounded_box(
                    [7,spine_t+8,19],
                    r=2
                );


        // Critical hot-zone clearance

        translate([
            0,
            4,
            7
        ])

            cyl_y(
                revo_clear_d + 2*revo_air_gap,
                spine_t+18
            );
    }
}


// ---------------- 3510 REVO FAN SHROUD ----------------

module axial_fan_mount() {

    difference() {

        union() {

            translate([
                0,
                2.5,
                axial_center_z
            ])

                rounded_box(
                    [
                        axial_w+6,
                        axial_t+5,
                        axial_w+6
                    ],
                    r=3
                );


            // Side ribs

            translate([
                -19,
                3,
                axial_center_z
            ])

                rounded_box(
                    [4,axial_t+7,34],
                    r=1.5
                );


            translate([
                19,
                3,
                axial_center_z
            ])

                rounded_box(
                    [4,axial_t+7,34],
                    r=1.5
                );
        }


        // Fan opening

        translate([
            0,
            0,
            axial_center_z
        ])

            cyl_y(
                31,
                axial_t+12
            );


        // Fan mounting holes

        for (
            x=[-axial_mount_spacing/2,
                axial_mount_spacing/2],

            z=[
                axial_center_z-axial_mount_spacing/2,
                axial_center_z+axial_mount_spacing/2
            ]
        )

            translate([
                x,
                -2,
                z
            ])

                rotate([90,0,0])
                    cylinder(
                        d=3.2,
                        h=axial_t+10,
                        center=true
                    );
    }
}


// ---------------- 5010 BLOWER ----------------

module blower_mount() {

    difference() {

        union() {

            // Fan frame

            translate([
                0,
                9,
                blower_mount_z
            ])

                rounded_box(
                    [
                        blower_w+5,
                        blower_t+6,
                        blower_h+5
                    ],
                    r=3
                );


            // Main plenum

            translate([
                0,
                7,
                17
            ])

                rounded_box(
                    [35,14,18],
                    r=4
                );


            // Left duct trunk

            translate([
                -16,
                7,
                8
            ])

                rounded_box(
                    [10,14,22],
                    r=4
                );


            // Right duct trunk

            translate([
                16,
                7,
                8
            ])

                rounded_box(
                    [10,14,22],
                    r=4
                );
        }


        // 5010 fan opening

        translate([
            0,
            4,
            blower_mount_z
        ])

            cyl_y(
                43,
                blower_t+10
            );


        // Four mounting holes

        for (
            x=[-20,20],
            z=[
                blower_mount_z-20,
                blower_mount_z+20
            ]
        )

            translate([
                x,
                5,
                z
            ])

                rotate([90,0,0])
                    cylinder(
                        d=3.4,
                        h=blower_t+12,
                        center=true
                    );


        // Hollow plenum

        translate([
            0,
            7,
            17
        ])

            rounded_box(
                [25,20,12],
                r=4
            );


        // Hollow trunks

        translate([
            -16,
            9,
            8
        ])

            rounded_box(
                [6,20,17],
                r=3
            );


        translate([
            16,
            9,
            8
        ])

            rounded_box(
                [6,20,17],
                r=3
            );
    }
}


// ---------------- DUAL NOZZLE AIR DUCTS ----------------

module nozzle_duct_pair() {

    for (side=[-1,1]) {

        translate([
            side*12,
            5,
            5
        ])

            rotate([
                0,
                side*duct_angle,
                0
            ])

                difference() {

                    tapered_duct(
                        duct_outer_d,
                        duct_inner_d,
                        duct_len
                    );

                    translate([
                        0,
                        -0.5,
                        0
                    ])

                        tapered_duct(
                            duct_inner_d-1.4,
                            duct_inner_d-1.8,
                            duct_len+2
                        );
                }


        // Outlet shoe

        translate([
            side*14,
            -2,
            nozzle_z+1.5
        ])

            rotate([
                0,
                side*12,
                0
            ])

                difference() {

                    rounded_box(
                        [12,12,6],
                        r=3
                    );

                    cyl_z(
                        7,
                        10
                    );
                }
    }
}


// ---------------- EBB36 BRACKET ----------------

module ebb_bracket() {

    difference() {

        union() {

            // Side mounting spine

            translate([
                spine_w/2 + 5,
                2,
                ebb_mount_z
            ])

                rounded_box(
                    [
                        10,
                        board_t+8,
                        board_h+8
                    ],
                    r=2.5
                );


            // Board support

            translate([
                spine_w/2 + 5,
                6,
                ebb_mount_z
            ])

                rounded_box(
                    [
                        board_t+10,
                        8,
                        board_h+4
                    ],
                    r=2
                );


            // Upper anti-flex rib

            translate([
                spine_w/2+1,
                0,
                ebb_mount_z+20
            ])

                rounded_box(
                    [10,11,4],
                    r=1.5
                );


            // Lower anti-flex rib

            translate([
                spine_w/2+1,
                0,
                ebb_mount_z-20
            ])

                rounded_box(
                    [10,11,4],
                    r=1.5
                );
        }


        // PCB cavity

        translate([
            spine_w/2+6,
            6,
            ebb_mount_z
        ])

            rounded_box(
                [board_w+2,12,board_h],
                r=1.5
            );


        // Mounting holes
        // Change this pattern after measuring your board.

        for (
            x=[-14,14],
            z=[-21,21]
        )

            translate([
                spine_w/2+1,
                6,
                ebb_mount_z+z
            ])

                rotate([0,90,0])
                    cylinder(
                        d=ebb_hole_d,
                        h=14,
                        center=true
                    );


        // Cable clearance

        translate([
            spine_w/2+4,
            2,
            ebb_mount_z
        ])

            rounded_box(
                [14,10,28],
                r=3
            );
    }
}


// ---------------- STRUCTURAL RIBS ----------------

module structural_ribs() {

    for (s=[-1,1]) {

        hull() {

            translate([
                s*(spine_w/2-4),
                spine_t/2+1,
                14
            ])

                cube(
                    [rib_t,rib_depth,rib_t],
                    center=true
                );


            translate([
                s*(spine_w/2-4),
                spine_t/2+1,
                40
            ])

                cube(
                    [rib_t,rib_depth,rib_t],
                    center=true
                );
        }


        hull() {

            translate([
                s*(spine_w/2-4),
                spine_t/2+1,
                40
            ])

                cube(
                    [rib_t,rib_depth,rib_t],
                    center=true
                );


            translate([
                s*(spine_w/2-4),
                spine_t/2+1,
                64
            ])

                cube(
                    [rib_t,rib_depth,rib_t],
                    center=true
                );
        }
    }
}


// ---------------- COMPLETE BODY ----------------

module toolhead_mount() {

    union() {

        mgn_adapter();

        axial_fan_mount();

        blower_mount();

        nozzle_duct_pair();

        ebb_bracket();

        structural_ribs();
    }
}


// ---------------- OUTPUT ----------------

show_mount = true;
show_clearance = false;

if (show_mount)
    toolhead_mount();

if (show_clearance)

    %translate([
        0,
        0,
        revo_center_z
    ])

        cyl_y(
            revo_clear_d,
            60
        );