extends StaticBody2D

var plantgrowing = false
var plant_grown = false
var plant_type = 0   # jenis tanaman yang ditanam: 1 = carrot, 2 = onion, 3 = berry

func _on_Area2D_area_entered(area):
	if not plantgrowing:
		plant_type = Global.plantselected  # simpan jenis tanaman

		if plant_type == 1:
			plantgrowing = true
			$carrotgrowtime.start()
			$plant.play("carrotgrowing")

		elif plant_type == 2:
			plantgrowing = true
			$oniongrowtime.start()
			$plant.play("oniongrowing")

		elif plant_type == 2:
			plantgrowing = true
			$berrygrowtime.start()
			$plant.play("berrygrowing")
	else:
		print("plant is already growing here")

func _on_carrotgrowtime_timeout():
	var carrot_plant = $plant

	if carrot_plant.frame == 0:
		carrot_plant.frame = 1
		$carrotgrowtime.start()
	elif carrot_plant.frame == 1:
		carrot_plant.frame = 2
		plant_grown = true

func _on_oniongrowtime_timeout():
	var onion_plant = $plant

	if onion_plant.frame == 0:
		onion_plant.frame = 1
		$oniongrowtime.start()
	elif onion_plant.frame == 1:
		onion_plant.frame = 2
		plant_grown = true
		
func _on_berrygrowtime_timeout():
	var berry_plant = $plant

	if berry_plant.frame == 0:
		berry_plant.frame = 1
		$berrygrowtime.start()
	elif berry_plant.frame == 1:
		berry_plant.frame = 2
		plant_grown = true

func _on_Area2D_input_event(_viewport, event, _shape_idx):
	if Input.is_action_just_pressed("click"):
		if plant_grown:
			if plant_type == 1:
				Global.numofcarrots += 1

			elif plant_type == 2:
				Global.numofonions += 1
				
			elif plant_type == 2:
				Global.numofberrys += 1

			plantgrowing = false
			plant_grown = false
			plant_type = 0
			$plant.play("none")
