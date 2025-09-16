cylinder_height = 30;
cylinder_outer_radius = 50;
center_hole_diameter = 25;
micro_slide_l = 75;
micro_slide_w = 25;
micro_slide_h = 1.1;
center_hole_radius = center_hole_diameter / 2;
square_size = 12.8;
inch = 25.4;
num_squares = 8;
num_squares_outer = 12;
square_hypo = square_size * sqrt(2);
rim = 0.4;
outer_radius = center_hole_radius + square_hypo + rim;
outer_outer_radius = outer_radius + square_hypo + 1.5;
gap = 0.2;
total_hole_width = 110;
cutout_height = cylinder_height - inch;
platform_holder_height = 2;
cap_height = 6;

module ring_cylinder() {
    difference() {
        cylinder(h = cylinder_height, r = outer_radius, $fn = 300);
        
        translate([0, 0, -0.5])
            cylinder(h = cylinder_height + 1, r = center_hole_radius, $fn = 50);
        
        for (i = [0 : num_squares - 1]) {
            angle = i * (360 / num_squares);
            is_rotated = (i % 2 == 1);
            cutout_radius = center_hole_radius + square_hypo/2; 
            
            rotate([0, 0, angle]) {
                translate([cutout_radius, 0, cylinder_height / 2]) {
                    rotate([0, 0, is_rotated ? 45 : 0]) {
                        cube([square_size, square_size, cylinder_height + 1], center = true);
                    }
                }
            }
        }
        
        for (i = [0 : num_squares - 1]) {
            angle = i * (360 / num_squares);
            is_rotated = (i % 2 == 1);
            cutout_radius = center_hole_radius + square_hypo/2; 

            rotate([0, 0, angle]) {
                translate([cutout_radius, 0, cylinder_height  - cutout_height / 2]) {
                    rotate([0, 0, is_rotated ? 45 : 0]) {
                        cube([square_size / 2, square_size+ 2, cutout_height], center = true);
                    }
                }
            }
        }
    }
    
    difference() {
        translate([0,0,-platform_holder_height])
            cylinder(h = platform_holder_height , r = total_hole_width / 2, $fn = 100);
        
        translate([0, 0, -platform_holder_height - 1])
            cylinder(h = cylinder_height + 1, r = center_hole_radius, $fn = 50);
        
        translate([0,0,-platform_holder_height+micro_slide_h/2 ])
            cube([micro_slide_l, micro_slide_w, micro_slide_h], center=true);
    }
}

module ring_cylinder_outer() {
    difference() {
        cylinder(h = cylinder_height, r = outer_outer_radius, $fn = 100);
	translate([0, 0, -0.5])
         cylinder(h = cylinder_height + 1, r = outer_radius + gap, $fn = 300);
        
        for (i = [0 : num_squares_outer - 1]) {
            angle = i * (360 / num_squares_outer);
            rotation = (i % 3 == 0) ? 0 : (i % 3 == 1) ? 30 : -30;
            cutout_radius = outer_radius + square_hypo/2 + gap; 
            
            rotate([0, 0, angle]) {
                translate([cutout_radius, 0, cylinder_height / 2]) {
                    rotate([0, 0, rotation]) {
                        cube([square_size, square_size, cylinder_height + 1], center = true);
                    }
                }
            }
        }
        
        for (i = [0 : num_squares_outer - 1]) {
            angle = i * (360 / num_squares_outer);
            rotation = (i % 3 == 0) ? 0 : (i % 3 == 1) ? 30 : -30;
            cutout_radius = outer_radius + square_hypo/2 + gap; 
           
            rotate([0, 0, angle]) {
                translate([cutout_radius, 0, cylinder_height - cutout_height/ 2]) {
                    rotate([0, 0, rotation]) {
                        cube([square_size / 2, square_size+ 2, cutout_height * 2], center = true);
                    }
                }
            }
        }
    }
}
module cap_inner() {
    difference() {
        translate([0, 0, cylinder_height])
            cylinder(h = cap_height, r = outer_radius, $fn = 100);
        
        translate([0, 0, cylinder_height - 0.2])
            cylinder(h = cap_height + 1, r = center_hole_radius, $fn = 300);
    }
	for (i = [0 : num_squares - 1]) {
            angle = i * (360 / num_squares);
            is_rotated = (i % 2 == 1);
            cutout_radius = center_hole_radius + square_hypo/2; 
            
            rotate([0, 0, angle]) {
                translate([cutout_radius, 0, cylinder_height - cutout_height / 2]) {
                    rotate([0, 0, is_rotated ? 45 : 0]) {
                        cube([square_size, square_size, cutout_height], center = true);
                    }
                }
            }
        }
        
        for (i = [0 : num_squares - 1]) {
            angle = i * (360 / num_squares);
            is_rotated = (i % 2 == 1);
            cutout_radius = center_hole_radius + square_hypo/2; 

            rotate([0, 0, angle]) {
                translate([cutout_radius, 0, cylinder_height - cutout_height / 2]) {
                    rotate([0, 0, is_rotated ? 45 : 0]) {
                        cube([square_size / 2, square_size+ 2 - gap, cutout_height], center = true);
                    }
                }
            }
        }
}
module cap_outer() {
    difference() {
        translate([0, 0, cylinder_height])
            cylinder(h = cap_height, r = outer_outer_radius, $fn = 100);
        
        translate([0, 0, cylinder_height - 0.2])
            cylinder(h = cap_height + 1, r = outer_radius + gap, $fn = 300);
    }

    for (i = [0 : num_squares_outer - 1]) {
        angle = i * (360 / num_squares_outer);
        rotation = (i % 3 == 0) ? 0 : (i % 3 == 1) ? 30 : -30;
        cutout_radius = outer_radius + square_hypo/2 + gap; 
        
        rotate([0, 0, angle]) {
            translate([cutout_radius, 0, cylinder_height - (cutout_height / 2)]) {
                rotate([0, 0, rotation]) {
                    cube([square_size, square_size, cutout_height], center = true);
                }
            }
        }
    }
    
    for (i = [0 : num_squares_outer - 1]) {
        angle = i * (360 / num_squares_outer);
        rotation = (i % 3 == 0) ? 0 : (i % 3 == 1) ? 30 : -30;
        cutout_radius = outer_radius + square_hypo/2 + gap; 

        rotate([0, 0, angle]) {
            translate([cutout_radius, 0, cylinder_height - cutout_height / 2]) {
                rotate([0, 0, rotation]) {
                    cube([square_size / 2, square_size+ 2-gap, cutout_height], center = true);
                }
            }
        }
    }
}

module magnet_insert_helper() {
    difference() {
        union() {
            translate([0, 0, 0])
                cylinder(h = cap_height, r = outer_outer_radius, $fn = 100);

            translate([0,0,-cutout_height /2])
                cube([square_size / 2, square_size+ 1.8, cutout_height], center = true);
        }
        cube([square_size, square_size, cylinder_height + 1], center = true);
    }
} 

//color("yellow") ring_cylinder();
//color("blue") ring_cylinder_outer();
//color("green") cap_outer();
//color("green") cap_inner();
color("red") magnet_insert_helper();
