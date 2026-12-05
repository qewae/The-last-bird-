// Outline is presentation-only: sprite_index, collision mask and click bounds stay intact.
if (!global.BBirdDeath && global.WormCount > 0)
{
    draw_sprite_ext(FeedingLightingSprite(spr_BabyAlive_Clickable, spr_BabyAlive_M_Clickable, spr_BabyAlive_N_Clickable), image_index, x, y,
                    image_xscale, image_yscale, image_angle, image_blend, image_alpha);
}
else
{
    draw_self();
}
