// ============================================================
// BOOMERANG STEP EVENT
// ============================================================


// ------------------------------------------------------------
// MAKE SURE THE OWNER STILL EXISTS
//
// If the player instance disappeared, there is nothing
// for the boomerang to return to.
// ------------------------------------------------------------

if (!instance_exists(owner)) {
    instance_destroy();
    exit;
}


// ------------------------------------------------------------
// VISUAL SPIN
//
// This only rotates the sprite.
// It does not affect movement direction or movement speed.
// ------------------------------------------------------------

image_angle += spin_speed;


// ============================================================
// OUTGOING
// ============================================================

if (!returning) {

    // --------------------------------------------------------
    // FIND HOW FAR THE BOOMERANG HAS ALREADY TRAVELLED
    // --------------------------------------------------------

    var _travelled = point_distance(
        start_x,
        start_y,
        x,
        y
    );


    // Distance still remaining before reaching
    // the tip of the aimer

    var _remaining =
        max_distance
        - _travelled;


    // --------------------------------------------------------
    // REACHED THE END OF THE THROW
    //
    // If the boomerang would pass the target this step,
    // place it exactly at the target instead.
    //
    // This prevents overshooting.
    // --------------------------------------------------------

    if (_remaining <= out_speed) {

        // Put the boomerang exactly at the selected
        // turnaround point

        x = start_x + lengthdir_x(
            max_distance,
            travel_angle
        );

        y = start_y + lengthdir_y(
            max_distance,
            travel_angle
        );


        // Immediately switch to returning

        returning = true;
    }

    else {

        // ----------------------------------------------------
        // NORMAL OUTWARD MOVEMENT
        //
        // This is a constant amount every single step.
        //
        // There is no slowing down.
        // ----------------------------------------------------

        x += lengthdir_x(
            out_speed,
            travel_angle
        );

        y += lengthdir_y(
            out_speed,
            travel_angle
        );
    }
}


// ============================================================
// RETURNING
// ============================================================

else {

    // --------------------------------------------------------
    // FIND THE PLAYER'S CURRENT POSITION
    //
    // This is recalculated every step.
    //
    // Therefore the player can move while the boomerang
    // is returning and the boomerang will follow them.
    // --------------------------------------------------------

    var _return_angle = point_direction(
        x,
        y,
        owner.x,
        owner.y
    );


    // Current distance between the boomerang and player

    var _distance_to_owner = point_distance(
        x,
        y,
        owner.x,
        owner.y
    );


    // --------------------------------------------------------
    // CATCH THE BOOMERANG
    // --------------------------------------------------------

    if (
        _distance_to_owner
        <= catch_distance
    ) {

        // Tell the player that W is available again

        owner.w_active = false;
        owner.w_boomerang = noone;


        // Remove the boomerang

        instance_destroy();
        exit;
    }


    // --------------------------------------------------------
    // MOVE BACK TOWARD THE PLAYER
    //
    // Again, this is a constant speed.
    //
    // There is no acceleration or slowdown.
    // --------------------------------------------------------

    x += lengthdir_x(
        return_speed,
        _return_angle
    );

    y += lengthdir_y(
        return_speed,
        _return_angle
    );
}