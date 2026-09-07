life -= 1;

if (life <= 0) {
    instance_destroy();
    exit;
}

if (
    x < 0
    || x > room_width
    || y < 0
    || y > room_height
) {
    instance_destroy();
    exit;
}

var _distance_travelled = point_distance(
    start_x,
    start_y,
    x,
    y
);

var _distance_remaining =
    max_distance - _distance_travelled;

if (_distance_remaining <= speed) {
    instance_destroy();
    exit;
}