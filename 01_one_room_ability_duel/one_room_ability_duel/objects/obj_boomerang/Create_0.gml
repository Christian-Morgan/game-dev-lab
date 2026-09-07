// ============================================================
// BOOMERANG CREATE EVENT
// ============================================================


// The player who threw the boomerang

owner = noone;


// ------------------------------------------------------------
// MOVEMENT STATE
//
// false = travelling outward
// true  = returning to the player
// ------------------------------------------------------------

returning = false;


// Direction selected when the boomerang was thrown

travel_angle = 0;


// Position where the boomerang started

start_x = x;
start_y = y;


// Distance selected using the aiming arrow

max_distance = 0;


// ============================================================
// SPEED SETTINGS
// ============================================================


// Full speed while travelling outward

out_speed = 12;


// Current movement speed.
//
// This changes while the boomerang slows down
// and speeds back up.

current_speed = out_speed;


// Full speed while returning

return_speed = 16;


// Lowest speed reached at the turnaround point.
//
// Do not make this 0 unless you want the boomerang
// to briefly appear stationary.

turn_speed = 2;


// How far before the arrow tip the boomerang
// should begin slowing down.

slowdown_distance = 80;


// How quickly the boomerang loses speed
// while approaching the turnaround point.

out_deceleration = 0.7;


// How quickly the boomerang accelerates
// after beginning its return.

return_acceleration = 0.8;


// Distance at which the player catches it

catch_distance = 20;


// Damage

damage = 1;


// Visual sprite rotation speed

spin_speed = 20;

// Enemies hit while travelling outward

hit_outward = ds_list_create();


// Enemies hit while returning

hit_return = ds_list_create();