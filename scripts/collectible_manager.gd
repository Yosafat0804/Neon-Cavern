# CollectibleManager.gd (Updated dengan Sound)
extends Node

static var total_award_amount : int

signal on_collectible_award_received

func give_pickup_award(collectible_award : int):
	# SOUND: Play coin sound saat dapat collectible
	SoundManager.play_coin()
	
	total_award_amount += collectible_award
	on_collectible_award_received.emit(total_award_amount)
