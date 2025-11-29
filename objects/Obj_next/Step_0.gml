if place_meeting(x, y, Obj_cursor){
	if mouse_check_button(mb_left) && !warped{
//		var w = instance_create_depth(0,0,-999, Obj_warp);
		//show_debug_message("gghshh");
//		if w.image_index == (image_number - 1){
//			if room == Rm_paris {
//				room_goto(Rm_easter_isle);
//			}
//			if room == Rm_easter_isle {
//				room_goto(Rm_giza);
//			}
			global.pic_taken = false;
			room_goto(Rm_liminal);
					warped = true;

//		}
	}
}