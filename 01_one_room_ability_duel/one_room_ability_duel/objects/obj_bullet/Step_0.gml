life -= 1;

if (life <= 0) {
    instance_destroy();
}

if (x < 0 || x > room_width || y < 0 || y > room_height) {
    instance_destroy();
}

if (
    point_distance(
        start_x,
        start_y,
        x,
        y
    ) >= max_distance
) {
    instance_destroy();
    exit;
}