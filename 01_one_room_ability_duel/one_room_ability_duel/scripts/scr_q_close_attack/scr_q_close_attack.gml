function scr_q_close_attack(
    _origin_x,
    _origin_y,
    _angle,
    _start_offset,
    _total_length,
    _half_width,
    _damage
) {
    var _forward_x = lengthdir_x(
        1,
        _angle
    );

    var _forward_y = lengthdir_y(
        1,
        _angle
    );

    var _side_x = lengthdir_x(
        1,
        _angle + 90
    );

    var _side_y = lengthdir_y(
        1,
        _angle + 90
    );

    var _cap_center =
        _start_offset
        + max(
            0,
            _total_length
            - _half_width
        );

    var _attack_end =
        _start_offset
        + _total_length;

    with (obj_enemy) {
        var _difference_x =
            x - _origin_x;

        var _difference_y =
            y - _origin_y;

        // Position in the attack's rotated space

        var _forward_distance =
            _difference_x * _forward_x
            + _difference_y * _forward_y;

        var _side_distance =
            _difference_x * _side_x
            + _difference_y * _side_y;

        var _inside_straight_part =
            _forward_distance >= _start_offset
            && _forward_distance <= _cap_center
            && abs(_side_distance) <= _half_width;

        var _cap_difference =
            _forward_distance
            - _cap_center;

        var _inside_rounded_part =
            _forward_distance >= _cap_center
            && _forward_distance <= _attack_end
            && sqr(_cap_difference)
            + sqr(_side_distance)
            <= sqr(_half_width);

        if (
            _inside_straight_part
            || _inside_rounded_part
        ) {
            hp -= _damage;
        }
    }
}