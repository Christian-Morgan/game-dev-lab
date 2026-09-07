if (!returning) {

    if (
        ds_list_find_index(
            hit_outward,
            other.id
        ) == -1
    ) {

        other.hp -= damage;

        ds_list_add(
            hit_outward,
            other.id
        );
    }

} else {

    if (
        ds_list_find_index(
            hit_return,
            other.id
        ) == -1
    ) {

        other.hp -= damage;

        ds_list_add(
            hit_return,
            other.id
        );
    }
}