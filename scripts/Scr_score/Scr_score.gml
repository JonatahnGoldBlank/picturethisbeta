function Scr_calculate_score(myscore, target_x, target_y, myx, myy){
	var range_perfect = 3;
	var range_great = 15;
	var range_good = 45;
	var range_ok = 96;
	
	var arr_calc_score = [range_perfect, range_great, range_good, range_ok];
	var score_num = array_length(arr_calc_score);
	
	var final_score = 0;
	
	var arr_score = [0, 1, 2, 3];
	
	for (var i = 0; i < arr_score; i++) {
		
	if (arr_calc_score[i] < myx) && (myx < arr_calc_score[i]) {
		if (arr_calc_score[i] < myy) && (myy < arr_calc_score[i]){
				final_score = arr_score[i];
			}
		}
	}
}