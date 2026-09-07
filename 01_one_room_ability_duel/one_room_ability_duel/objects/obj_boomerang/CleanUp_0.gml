if (ds_exists(
    hit_outward,
    ds_type_list
)) {
    ds_list_destroy(hit_outward);
}

if (ds_exists(
    hit_return,
    ds_type_list
)) {
    ds_list_destroy(hit_return);
}