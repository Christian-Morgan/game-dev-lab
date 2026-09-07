// ============================================================
// DRAW PLAYER
// ============================================================

draw_self();


// ============================================================
// CLOSE RANGE Q AIMER
//
// Only draw this when Q is being aimed
// and Q has not reached ranged mode yet.
// ============================================================

if (
    q_aiming
    && !q_ranged
) {
    var _close_width = max(
        1,
        sprite_get_width(
            spr_q_aimer_head_close
        )
    );

    var _close_height = max(
        1,
        sprite_get_height(
            spr_q_aimer_head_close
        )
    );


    // Position the close attack in front of the player

    var _close_x = x + lengthdir_x(
        q_close_start_offset,
        aimer_angle
    );

    var _close_y = y + lengthdir_y(
        q_close_start_offset,
        aimer_angle
    );


    // Draw the close attack preview

    draw_sprite_ext(
        spr_q_aimer_head_close,
        aimer_frame,
        _close_x,
        _close_y,
        q_close_length / _close_width,
        (
            q_close_half_width * 2
        ) / _close_height,
        aimer_angle,
        c_white,
        1
    );
}


// ============================================================
// RANGED AIMER
//
// This arrow is shared by:
//
// Ranged Q
// W boomerang
//
// W always uses this version of the aimer.
// ============================================================

if (
    w_aiming
    || (
        q_aiming
        && q_ranged
    )
) {

    // Width of the long body sprite

    var _body_width = max(
        1,
        sprite_get_width(
            spr_q_aim_body
        )
    );


    // Width of the arrow head
	var _head_width =
	    sprite_get_width(
	        spr_q_aimer_head_ranged
	    )
	    * 0.25;


    // Slight overlap prevents a visible gap
    // between the body and arrow head

    var _overlap = 1;


    // --------------------------------------------------------
    // FIND WHERE THE AIM LINE STARTS
    //
    // The arrow does not begin directly at the center
    // of the player.
    // --------------------------------------------------------

    var _start_x = x + lengthdir_x(
        aimer_start_offset,
        aimer_angle
    );

    var _start_y = y + lengthdir_y(
        aimer_start_offset,
        aimer_angle
    );


    // --------------------------------------------------------
    // CALCULATE THE TOTAL AVAILABLE LENGTH
    //
    // aimer_length is controlled by mouse distance.
    //
    // This is also the distance that W uses when the
    // boomerang is actually thrown.
    // --------------------------------------------------------

    var _available_length = max(
        aimer_length
        - aimer_start_offset,
        _head_width
    );


    // --------------------------------------------------------
    // CALCULATE BODY LENGTH
    //
    // Leave enough room at the end for the arrow head.
    // --------------------------------------------------------

    var _body_length = max(
        0,
        _available_length
        - _head_width
        + _overlap
    );


    // Stretch the body sprite to the required length

    var _body_scale =
        _body_length / _body_width;


    // --------------------------------------------------------
    // FIND THE ARROW HEAD POSITION
    // --------------------------------------------------------

	var _head_xoffset =
	    sprite_get_xoffset(
	        spr_q_aimer_head_ranged
	    )
	    * 0.25;

	var _head_forward =
	    _head_width
	    - _head_xoffset;

	var _head_distance =
	    _available_length
	    - _head_forward;

	var _head_x = _start_x + lengthdir_x(
	    _head_distance,
	    aimer_angle
	);

	var _head_y = _start_y + lengthdir_y(
	    _head_distance,
	    aimer_angle
	);

    // --------------------------------------------------------
    // DRAW AIM BODY
    // --------------------------------------------------------

// DRAW AIM BODY

var _old_filter = gpu_get_texfilter();

gpu_set_texfilter(true);

draw_sprite_ext(
    spr_q_aim_body,
    0,
    _start_x,
    _start_y,
    _body_scale,
    0.25,
    aimer_angle,
    c_white,
    1
);


// DRAW AIM HEAD
draw_sprite_ext(
    spr_q_aimer_head_ranged,
    aimer_frame,
    _head_x,
    _head_y,
    0.25,
    0.25,
    aimer_angle,
    c_white,
    1
);

gpu_set_texfilter(_old_filter);
}