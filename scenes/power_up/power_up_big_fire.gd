extends PowerUp

func execute():
	Global.big_fire = true
	Player.default.display_message("更大的火焰")
	Player.default.power_up_sfx_player.play()
