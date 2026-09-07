// ============================================================
// BOOMERANG STEP EVENT
// ============================================================


// ------------------------------------------------------------
// MAKE SURE THE PLAYER STILL EXISTS
// ------------------------------------------------------------

if (!instance_exists(owner)) {
    instance_destroy();
    exit;
}


// ------------------------------------------------------------
// VISUAL SPIN
//
// This only rotates the sprite.
//
// It does not affect the direction the boomerang
// actually travels.
// ------------------------------------------------------------

image_angle += spin_speed;


// ============================================================
// OUTWARD FLIGHT
// ============================================================

if (!returning) {

    // --------------------------------------------------------
    // FIND HOW FAR THE BOOMERANG HAS TRAVELLED
    // --------------------------------------------------------

    var _travelled = point_distance(
        start_x,
        start_y,
        x,
        y
    );


    // Find how much distance remains before reaching
    // the end of the aiming arrow.

    var _remaining =
        max_distance
        - _travelled;


    // ========================================================
    // SLOWDOWN ZONE
    //
    // Once the boomerang gets close enough to the
    // end of the aiming arrow, begin reducing its speed.
    // ========================================================

    if (_remaining <= slowdown_distance) {

        current_speed = max(
            turn_speed,
            current_speed
            - out_deceleration
        );
    }

    else {

        // Before entering the slowdown zone,
        // travel at full throwing speed.

        current_speed = out_speed;
    }

	// ========================================================
	// MOVE OUTWARD
	//
	// Move in small increments so the boomerang can stop
	// directly against a wall without leaving a large gap.
	// ========================================================

	var _move_amount = min(
	    current_speed,
	    max(0, _remaining)
	);

	var _move_left = _move_amount;
	var _hit_wall = false;


	while (_move_left > 0) {

	    var _step = min(
	        1,
	        _move_left
	    );

	    var _next_x = x + lengthdir_x(
	        _step,
	        travel_angle
	    );

	    var _next_y = y + lengthdir_y(
	        _step,
	        travel_angle
	    );


	    // Check enemy

	    var _enemy = instance_place(
	        _next_x,
	        _next_y,
	        obj_enemy
	    );

	    if (_enemy != noone) {

	        if (
	            ds_list_find_index(
	                hit_outward,
	                _enemy.id
	            ) == -1
	        ) {

	            _enemy.hp -= damage;

	            ds_list_add(
	                hit_outward,
	                _enemy.id
	            );
	        }
	    }


	    // Check wall

	    if (place_meeting(
	        _next_x,
	        _next_y,
	        obj_wall
	    )) {

	        _hit_wall = true;
	        break;
	    }


	    x = _next_x;
	    y = _next_y;

	    _move_left -= _step;
	}


	// ========================================================
	// BEGIN RETURNING
	// ========================================================

	if (_hit_wall) {

	    returning = true;
	    current_speed = turn_speed;

	}
	else if (_remaining <= current_speed) {

	    // Snap exactly to the intended arrow endpoint.
	    // There was no wall blocking it.

	    x = start_x + lengthdir_x(
	        max_distance,
	        travel_angle
	    );

	    y = start_y + lengthdir_y(
	        max_distance,
	        travel_angle
	    );

	    returning = true;
	    current_speed = turn_speed;
	}

}


// ============================================================
// RETURNING TO PLAYER
// ============================================================

else {

    // --------------------------------------------------------
    // FIND THE PLAYER'S CURRENT POSITION
    //
    // This is recalculated every frame.
    //
    // Therefore the boomerang follows the player even
    // if they move after throwing it.
    // ------------------------------------------------------------

    var _return_angle = point_direction(
        x,
        y,
        owner.x,
        owner.y
    );


    // Current distance from the boomerang to the player

    var _distance_to_owner = point_distance(
        x,
        y,
        owner.x,
        owner.y
    );


    // ========================================================
    // CATCH THE BOOMERANG
    // ========================================================

    if (_distance_to_owner <= catch_distance) {

        // Tell the player that W is available again.

        owner.w_active = false;
        owner.w_boomerang = noone;


        // Destroy the caught boomerang.

        instance_destroy();
        exit;
    }


    // ========================================================
    // ACCELERATE DURING THE RETURN
    //
    // The boomerang begins the return at turn_speed.
    //
    // Every frame it gains speed until it reaches
    // return_speed.
    // ========================================================

    current_speed = min(
        return_speed,
        current_speed
        + return_acceleration
    );


    // --------------------------------------------------------
    // MOVE TOWARD THE PLAYER
    // --------------------------------------------------------

    x += lengthdir_x(
        current_speed,
        _return_angle
    );

    y += lengthdir_y(
        current_speed,
        _return_angle
    );
}