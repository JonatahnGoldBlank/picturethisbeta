if place_meeting(x, y, Obj_cursor){
	if mouse_check_button(mb_left){
		global.pic_taken = false;
	//	global.button_showed = false;
		room_restart();
		global.pic_taken = false;
	}
}