if (ForestWindForegroundDraw(id)) exit;

if (room != Forest || !MidgroundChunksDrawSprite(sprite_index, image_index, x, y,
    image_xscale, image_yscale, image_angle, image_blend, image_alpha, false))
    draw_self();
