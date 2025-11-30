extends PowerUp

# Called when the node enters the scene tree for the first time.
func execute():
	Global.file_burn_seconds += 1.0
	Player.default.display_message("燃烧时长+1s")
	Player.default.power_up_sfx_player.play()
