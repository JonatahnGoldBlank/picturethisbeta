for (var i = 0; i <= dots_num; i ++) {
	/*
	draw_set_color(c_red);
	draw_point(dot_x[i], dot_y[i]);
	draw_rectangle(dot_x[i], dot_y[i], dot_x[i]+5, dot_y[i]+5, false)
	draw_set_color(c_white);
	draw_text(dot_x[i], dot_y[i], string(dot_x[i]) + " " + string( dot_y[i]));
	*/
	draw_sprite(sprites[i], 0, dot_x[i], dot_y[i]);
	
	//draw_text(x, 30*i, [dot_y[i], dot_x[i]]);
	
}

//draw_text(0, 0, "xpos:" + string(uni_xpos));
//draw_text(0, 20, "ypos:" + string(uni_ypos));

