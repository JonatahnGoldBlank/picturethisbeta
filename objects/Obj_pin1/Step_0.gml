if place_meeting(x, y, Obj_cursor){
	image_index = 1;
	if mouse_check_button(mb_left) &&!warped{
//		var w = instance_create_depth(0,0, -999, Obj_warp);
//		if w.image_index == (image_number - 2){
			room_goto(Rm_paris);
//		}
//		warped = true;
	}
} else {image_index = 0};

