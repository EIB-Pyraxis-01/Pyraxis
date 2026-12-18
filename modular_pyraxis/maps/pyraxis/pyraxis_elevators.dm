/obj/turbolift_map_holder/pyraxis/carevator
	icon = 'icons/obj/turbolift_preview_3x3.dmi'
	depth = 3
	lift_size_x = 3
	lift_size_y = 3
	dir = NORTH
	name = "Cargo Elevator map placeholder"

	areas_to_use = list(
		/area/turbolift/pyraxis/cargolow,
		/area/turbolift/pyraxis/cargomid,
		/area/turbolift/pyraxis/cargoup
	)

/obj/turbolift_map_holder/pyraxis/medevator
	icon = 'icons/obj/turbolift_preview_3x3.dmi'
	depth = 3
	lift_size_x = 3
	lift_size_y = 3
	dir = EAST
	name = "Medbay Elevator map placeholder"

	areas_to_use = list(
		/area/turbolift/pyraxis/medlow,
		/area/turbolift/pyraxis/medmid,
		/area/turbolift/pyraxis/medup
	)

/obj/turbolift_map_holder/pyraxis/civevator
	icon = 'icons/obj/turbolift_preview_3x3.dmi'
	depth = 3
	lift_size_x = 3
	lift_size_y = 3
	dir = WEST
	name = "Civilian Elevator map placeholder"

	areas_to_use = list(
		/area/turbolift/pyraxis/civlow,
		/area/turbolift/pyraxis/civmid,
		/area/turbolift/pyraxis/civup
	)

/obj/turbolift_map_holder/pyraxis/engevator
	icon = 'icons/obj/turbolift_preview_5x5.dmi'
	depth = 3
	lift_size_x = 5
	lift_size_y = 5
	dir = WEST
	name = "Engineering Elevator map placeholder"

	areas_to_use = list(
		/area/turbolift/pyraxis/englow,
		/area/turbolift/pyraxis/engmid,
		/area/turbolift/pyraxis/engup
	)

/area/turbolift/pyraxis
	requires_power = FALSE
	dynamic_lighting = TRUE
	delay_time = 2 SECONDS

/area/turbolift/pyraxis/cargolow
	name = "Cargo Underground"
	base_turf = /turf/simulated/floor/plating
	lift_floor_label = "Cargo Basement"
	lift_floor_name = "Basement"
	lift_announce_str = "Arriving at Cargo Basement."
	holomap_color = HOLOMAP_AREACOLOR_CARGO

/area/turbolift/pyraxis/cargomid
	name = "Cargo Ground Floor"
	base_turf = /turf/simulated/open
	lift_floor_label = "Cargo Main"
	lift_floor_name = "Cargo Bay, Delivery Office, Janitorial."
	lift_announce_str = "Arriving at Cargo Primary."
	holomap_color = HOLOMAP_AREACOLOR_CARGO

/area/turbolift/pyraxis/cargoup
	name = "Cargo First Floor"
	base_turf = /turf/simulated/open
	lift_floor_label = "Cargo First Floor"
	lift_floor_name = "Mining, Quartermaster's Office."
	lift_announce_str = "Arriving at Cargo First Floor."
	holomap_color = HOLOMAP_AREACOLOR_CARGO

/area/turbolift/pyraxis/medlow
	name = "Medical Underground"
	base_turf = /turf/simulated/floor/plating
	lift_floor_label = "Medical Basement"
	lift_floor_name = "Basement"
	lift_announce_str = "Arriving at Medical Basement."
	holomap_color = HOLOMAP_AREACOLOR_MEDICAL

/area/turbolift/pyraxis/medmid
	name = "Medical Ground Floor"
	base_turf = /turf/simulated/open
	lift_floor_label = "Medical Main"
	lift_floor_name = "Chemistry, ICU, Surgery, Robotics."
	lift_announce_str = "Arriving at Medical Primary."
	holomap_color = HOLOMAP_AREACOLOR_MEDICAL

/area/turbolift/pyraxis/medup
	name = "Medical First Floor"
	base_turf = /turf/simulated/open
	lift_floor_label = "Medical First Floor"
	lift_floor_name = "CMO Office, Examination Room, Genetics, Resleeving."
	lift_announce_str = "Arriving at Medical First Floor."
	holomap_color = HOLOMAP_AREACOLOR_MEDICAL

/area/turbolift/pyraxis/civlow
	name = "Civilian Underground"
	base_turf = /turf/simulated/floor/plating
	lift_floor_label = "Civilian Basement"
	lift_floor_name = "Basement"
	lift_announce_str = "Arriving at Civilian Basement."
	holomap_color = HOLOMAP_AREACOLOR_CIV

/area/turbolift/pyraxis/civmid
	name = "Civilian Ground Floor"
	base_turf = /turf/simulated/open
	lift_floor_label = "Civilian Ground Floor"
	lift_floor_name = "Bar, Kitchen, The Bridge."
	lift_announce_str = "Arriving at Civilian Ground Floor."
	holomap_color = HOLOMAP_AREACOLOR_CIV

/area/turbolift/pyraxis/civup
	name = "Civilian First floor"
	base_turf = /turf/simulated/open
	lift_floor_label = "Civilian First Floor"
	lift_floor_name = "Dormitories, Gym, Captain's Office."
	lift_announce_str = "Arriving at Civilian First Floor."
	holomap_color = HOLOMAP_AREACOLOR_CIV

/area/turbolift/pyraxis/englow
	name = "Engineering Underground"
	base_turf = /turf/simulated/floor/plating
	lift_floor_label = "Engineering Basement"
	lift_floor_name = "Basement"
	lift_announce_str = "Arriving at Engineering Basement."
	holomap_color = HOLOMAP_AREACOLOR_ENGINEERING

/area/turbolift/pyraxis/engmid
	name = "Engineering Ground Floor"
	base_turf = /turf/simulated/open
	lift_floor_label = "Engineering Ground Floor"
	lift_floor_name = "Garage, Tool Storage, Engine & Power Control."
	lift_announce_str = "Arriving at Engineering Ground Floor."
	holomap_color = HOLOMAP_AREACOLOR_ENGINEERING

/area/turbolift/pyraxis/engup
	name = "Engineering First Floor"
	base_turf = /turf/simulated/open
	lift_floor_label = "Engineering First Floor"
	lift_floor_name = "CE Office, Particle Lab, Circuitry."
	lift_announce_str = "Arriving at Engineering First Floor."
	holomap_color = HOLOMAP_AREACOLOR_ENGINEERING
