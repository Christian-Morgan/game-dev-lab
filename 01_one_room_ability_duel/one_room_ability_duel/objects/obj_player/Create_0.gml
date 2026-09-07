move_speed = 3;

target_x = x;
target_y = y;

is_moving = false;
stop_distance = 4;

vel_x = 0;
vel_y = 0;

turn_response = 0.5;

collision_buffer = 0.75;

// Bullet stats
fire_rate = 10;
fire_timer = 0;

shoot_delay = 0;
shoot_target = noone;
shoot_pause = 3;

q_aiming = false;

aimer_angle = 0;
aimer_frame = 0;
aimer_max_distance = 250;

aimer_length = 0;

aimer_start_offset = 20;
aimer_head_overlap = 2;

aimer_min_distance =
    aimer_start_offset
    + sprite_get_width(spr_q_aimer_head_ranged);

aimer_min_distance = 40;

aimer_head_length = 28;

aimer_body_height =
    sprite_get_height(spr_q_aim_body);

aimer_head_height =
    sprite_get_height(spr_q_aimer_head_ranged);


q_charging = false;
q_aiming = false;

q_hold_steps = 0;
q_hold_threshold = 12;

// Quick tap attack

q_tap_damage = 40;
q_tap_reach = 24;
q_tap_radius = 36;

// Held ranged attack

q_range_damage = 15;
q_range_blast_radius = 12;
q_range_speed = 12;
q_range_max_distance = 320;

// Aimer settings

aimer_angle = 0;
aimer_length = 0;
aimer_frame = 0;

aimer_start_offset = 20;
aimer_min_distance = 48;
aimer_max_distance = q_range_max_distance;

q_tap_damage = 40;

// Shape settings
q_tap_start_offset = 12;
q_tap_straight_length = 48;
q_tap_half_width = 32;

q_charging = false;
q_aiming = false;
q_ranged = false;

q_hold_steps = 0;
q_hold_threshold = 10;


// Close attack

q_close_damage = 40;
q_close_start_offset = 10;
q_close_length = 72;
q_close_half_width = 28;


// Ranged attack

q_ranged_damage = 1;
q_ranged_speed = 12;


// Aimer

aimer_angle = 0;
aimer_length = 0;
aimer_frame = 0;

aimer_start_offset = 16;
aimer_min_distance = 48;
aimer_max_distance = 320;

q_recoil_x = 0;
q_recoil_y = 0;

q_close_recoil = 12;
q_recoil_friction = 0.75;


// boomerang variables
w_aiming = false;
w_active = false;
w_boomerang = noone;

w_out_speed = 12;
w_return_speed = 16;

w_damage = 1;
w_catch_distance = 20;

w_start_offset = aimer_start_offset;





if ((display_aa & 8) != 0) {
    display_reset(8, true);
}
else if ((display_aa & 4) != 0) {
    display_reset(4, true);
}
else if ((display_aa & 2) != 0) {
    display_reset(2, true);
}