// Bullet cooldown

if (fire_timer > 0) {
    fire_timer -= 1;
}


// Q ability

var _q_key = ord("Q");


// Begin the Q ability

if (
    keyboard_check_pressed(_q_key)
    && !w_aiming
    && fire_timer <= 0
    && shoot_delay <= 0
) {
    q_charging = true;
    q_aiming = true;
    q_ranged = false;
    q_hold_steps = 0;

    aimer_angle = point_direction(
        x,
        y,
        mouse_x,
        mouse_y
    );
}


// Update the Q ability while held

if (
    q_charging
    && keyboard_check(_q_key)
) {
    q_hold_steps += 1;

    aimer_angle = point_direction(
        x,
        y,
        mouse_x,
        mouse_y
    );

    q_ranged =
        q_hold_steps >= q_hold_threshold;

    if (q_ranged) {
        var _mouse_distance = point_distance(
            x,
            y,
            mouse_x,
            mouse_y
        );

        aimer_length = clamp(
            _mouse_distance,
            aimer_min_distance,
            aimer_max_distance
        );

        var _ranged_frame_count = max(
            1,
            sprite_get_number(
                spr_q_aimer_head_ranged
            )
        );

        var _distance_range = max(
            1,
            aimer_max_distance
            - aimer_min_distance
        );

        var _distance_amount = clamp(
            (
                aimer_length
                - aimer_min_distance
            ) / _distance_range,
            0,
            1
        );

        aimer_frame = min(
            floor(
                _distance_amount
                * _ranged_frame_count
            ),
            _ranged_frame_count - 1
        );
    } else {
        var _close_frame_count = max(
            1,
            sprite_get_number(
                spr_q_aimer_head_close_1
            )
        );

        var _charge_amount = clamp(
            q_hold_steps / q_hold_threshold,
            0,
            1
        );

        aimer_frame = min(
            floor(
                _charge_amount
                * _close_frame_count
            ),
            _close_frame_count - 1
        );
    }
}


// Activate the selected attack on release

if (
    q_charging
    && keyboard_check_released(_q_key)
) {
    if (q_ranged) {
        var _bullet_x = x + lengthdir_x(
            aimer_start_offset,
            aimer_angle
        );

        var _bullet_y = y + lengthdir_y(
            aimer_start_offset,
            aimer_angle
        );

        var _bullet = instance_create_layer(
            _bullet_x,
            _bullet_y,
            "Instances",
            obj_bullet
        );

        _bullet.direction = aimer_angle;
        _bullet.image_angle = aimer_angle;
        _bullet.speed = q_ranged_speed;
        _bullet.damage = q_ranged_damage;

        _bullet.start_x = _bullet_x;
        _bullet.start_y = _bullet_y;
        _bullet.max_distance = max(
    0,
    aimer_length - aimer_start_offset
);
    } else {
    scr_q_close_attack(
        x,
        y,
        aimer_angle,
        q_close_start_offset,
        q_close_length,
        q_close_half_width,
        q_close_damage
    );

    q_recoil_x = lengthdir_x(
        q_close_recoil,
        aimer_angle + 180
    );

    q_recoil_y = lengthdir_y(
        q_close_recoil,
        aimer_angle + 180
    );

    is_moving = false;
    target_x = x;
    target_y = y;
}

    fire_timer = fire_rate;

    q_charging = false;
    q_aiming = false;
    q_ranged = false;
    q_hold_steps = 0;
}

// Shooting pause

if (shoot_delay > 0) {
    is_moving = false;

    target_x = x;
    target_y = y;

    vel_x = 0;
    vel_y = 0;

    shoot_delay -= 1;

    if (shoot_delay <= 0) {
        if (instance_exists(shoot_target)) {
            var shot_angle = point_direction(
                x,
                y,
                shoot_target.x,
                shoot_target.y
            );

            var b = instance_create_layer(
                x,
                y,
                "Instances",
                obj_bullet
            );

            b.direction = shot_angle;
            b.image_angle = shot_angle;
            b.speed = 12;

            fire_timer = fire_rate;
        }

        shoot_target = noone;
    }

    exit;
}


// Select an enemy to shoot

if (
    !q_charging
    && mouse_check_button_pressed(mb_left)
    && fire_timer <= 0
) {
    var target = instance_position(
        mouse_x,
        mouse_y,
        obj_enemy
    );

    if (target != noone) {
        is_moving = false;

        target_x = x;
        target_y = y;

        vel_x = 0;
        vel_y = 0;

        shoot_target = target;
        shoot_delay = shoot_pause;

        exit;
    }
}


// Holding right click updates the movement target

if (mouse_check_button(mb_right)) {
    target_x = mouse_x;
    target_y = mouse_y;
    is_moving = true;
}


// Calculate desired movement

var desired_x = 0;
var desired_y = 0;

if (is_moving) {
    var dist = point_distance(
        x,
        y,
        target_x,
        target_y
    );

    if (dist > stop_distance) {
        var move_direction = point_direction(
            x,
            y,
            target_x,
            target_y
        );

        desired_x = lengthdir_x(
            move_speed,
            move_direction
        );

        desired_y = lengthdir_y(
            move_speed,
            move_direction
        );
    } else {
        is_moving = false;
    }
}


// Smooth movement

vel_x = lerp(
    vel_x,
    desired_x,
    turn_response
);

vel_y = lerp(
    vel_y,
    desired_y,
    turn_response
);


// Stop tiny drifting

if (
    !is_moving
    && point_distance(0, 0, vel_x, vel_y) < 0.05
) {
    vel_x = 0;
    vel_y = 0;
}


// Horizontal collision and movement

if (vel_x != 0) {
    if (place_meeting(x + vel_x, y, obj_wall)) {
        while (
            !place_meeting(
                x + sign(vel_x),
                y,
                obj_wall
            )
        ) {
            x += sign(vel_x);
        }

        vel_x = 0;
        target_x = x;
    }

    x += vel_x;
}


// Vertical collision and movement

if (vel_y != 0) {
    if (place_meeting(x, y + vel_y, obj_wall)) {
        while (
            !place_meeting(
                x,
                y + sign(vel_y),
                obj_wall
            )
        ) {
            y += sign(vel_y);
        }

        vel_y = 0;
        target_y = y;
    }

    y += vel_y;
}


// Q close attack recoil

if (abs(q_recoil_x) > 0.01) {

    if (place_meeting(
        x + q_recoil_x,
        y,
        obj_wall
    )) {

        while (
            !place_meeting(
                x + sign(q_recoil_x),
                y,
                obj_wall
            )
        ) {
            x += sign(q_recoil_x);
        }

        q_recoil_x = 0;

    } else {
        x += q_recoil_x;
    }
}


if (abs(q_recoil_y) > 0.01) {

    if (place_meeting(
        x,
        y + q_recoil_y,
        obj_wall
    )) {

        while (
            !place_meeting(
                x,
                y + sign(q_recoil_y),
                obj_wall
            )
        ) {
            y += sign(q_recoil_y);
        }

        q_recoil_y = 0;

    } else {
        y += q_recoil_y;
    }
}


q_recoil_x *= q_recoil_friction;
q_recoil_y *= q_recoil_friction;


if (abs(q_recoil_x) < 0.05) {
    q_recoil_x = 0;
}

if (abs(q_recoil_y) < 0.05) {
    q_recoil_y = 0;
}


// ============================================================
// W ABILITY
//
// Hold W:
//     Show the ranged aimer
//     Aim toward the mouse
//     Mouse distance controls throw distance
//
// Release W:
//     Throw the boomerang
//
// The boomerang travels to the end of the aimer,
// then immediately begins returning to the player.
// ============================================================

var _w_key = ord("W");


// ------------------------------------------------------------
// SAFETY RESET
//
// If W thinks a boomerang exists, but that instance was
// destroyed for some reason, allow W to be used again.
// ------------------------------------------------------------

if (
    w_active
    && !instance_exists(w_boomerang)
) {
    w_active = false;
    w_boomerang = noone;
}


// ------------------------------------------------------------
// BEGIN AIMING
//
// Pressing W starts the aiming state.
//
// We do not create the boomerang yet.
// We only begin showing and updating the aimer.
// ------------------------------------------------------------

if (
    keyboard_check_pressed(_w_key)
    && !q_charging
    && !w_active
    && fire_timer <= 0
    && shoot_delay <= 0
) {
    w_aiming = true;


    // Aim from the player toward the mouse

    aimer_angle = point_direction(
        x,
        y,
        mouse_x,
        mouse_y
    );


    // Start with an aimer length based on
    // the current mouse distance

    aimer_length = clamp(
        point_distance(
            x,
            y,
            mouse_x,
            mouse_y
        ),
        aimer_min_distance,
        aimer_max_distance
    );
}


// ------------------------------------------------------------
// UPDATE AIM WHILE W IS HELD
//
// This happens every step while the player holds W.
//
// The direction follows the mouse.
// The arrow gets longer or shorter depending on
// how far the mouse is from the player.
// ------------------------------------------------------------

if (
    w_aiming
    && keyboard_check(_w_key)
) {

    // Continuously rotate toward the mouse

    aimer_angle = point_direction(
        x,
        y,
        mouse_x,
        mouse_y
    );


    // Find how far the mouse currently is from the player

    var _mouse_distance = point_distance(
        x,
        y,
        mouse_x,
        mouse_y
    );


    // Limit the aimer to your allowed minimum
    // and maximum range

	var _close_aimer_length =
	    sprite_get_width(spr_q_aimer_head_close_1);

	var _ranged_min_length = max(
	    aimer_min_distance,
	    _close_aimer_length + 1
	);

	aimer_length = clamp(
	    _mouse_distance,
	    _ranged_min_length,
	    aimer_max_distance
	);


    // --------------------------------------------------------
    // UPDATE THE RANGED AIMER FRAME
    //
    // This uses the same ranged aimer animation as Q.
    //
    // A short aimer uses an early sprite frame.
    // A long aimer uses a later sprite frame.
    // --------------------------------------------------------

    var _frame_count = max(
        1,
        sprite_get_number(
            spr_q_aimer_head_ranged
        )
    );


    // Prevent division by zero

    var _distance_range = max(
        1,
        aimer_max_distance
        - aimer_min_distance
    );


    // Convert current distance into a value from 0 to 1

    var _distance_amount = clamp(
        (
            aimer_length
            - aimer_min_distance
        ) / _distance_range,
        0,
        1
    );


    // Convert the distance percentage into
    // the appropriate sprite frame

    aimer_frame = min(
        floor(
            _distance_amount
            * _frame_count
        ),
        _frame_count - 1
    );
}


// ------------------------------------------------------------
// THROW THE BOOMERANG
//
// Releasing W creates the boomerang.
//
// The aim direction and aim distance are copied into
// the boomerang so it knows exactly where to turn around.
// ------------------------------------------------------------

if (
    w_aiming
    && keyboard_check_released(_w_key)
) {

    // Spawn slightly in front of the player

    var _boom_x = x + lengthdir_x(
        aimer_start_offset,
        aimer_angle
    );

    var _boom_y = y + lengthdir_y(
        aimer_start_offset,
        aimer_angle
    );


    // Create the boomerang

    var _boom = instance_create_layer(
        _boom_x,
        _boom_y,
        "Instances",
        obj_boomerang
    );


    // --------------------------------------------------------
    // GIVE THE BOOMERANG ITS INFORMATION
    // --------------------------------------------------------


    // Store the player instance.
    // This lets the boomerang find the player while returning.

    _boom.owner = id;


    // Store the direction chosen by the player

    _boom.travel_angle = aimer_angle;


    // Store where the boomerang began

    _boom.start_x = _boom_x;
    _boom.start_y = _boom_y;


    // --------------------------------------------------------
    // THROW DISTANCE
    //
    // aimer_length measures from the player.
    //
    // The boomerang begins slightly in front of the player,
    // so subtract aimer_start_offset.
    //
    // This makes the turnaround point match the visible
    // tip of the aiming arrow.
    // --------------------------------------------------------

    _boom.max_distance = max(
        0,
        aimer_length
        - aimer_start_offset
    );


    // Movement speeds

    _boom.out_speed = w_out_speed;
    _boom.return_speed = w_return_speed;

	// Start the boomerang at full outward speed

	_boom.current_speed = w_out_speed;
    // Combat values

    _boom.damage = w_damage;


    // How close the boomerang must get before
    // the player catches it

    _boom.catch_distance = w_catch_distance;


    // Remember which boomerang belongs to this player

    w_boomerang = _boom;


    // W is now active because the boomerang is flying

    w_active = true;


    // Stop displaying the aimer

    w_aiming = false;


    // Apply your normal ability cooldown

    fire_timer = fire_rate;
}