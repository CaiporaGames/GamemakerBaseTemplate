lifetime--;
if (lifetime <= 0) {
    scr_pool_return(id);
    lifetime = 60;
}
