for (var i = 0; i < spr_num-1; i ++) {
	draw_sprite(sprites[i], 0, pos_x[i] - 80, pos_y[i] - 70);
}

for (var i = 9; i < spr_num; i ++) {
	draw_sprite(sprites[i], 0, pos_x[i] - 520, pos_y[i] - 70);
}



//draw_text(0, 0, [uni_xpos, uni_ypos]);