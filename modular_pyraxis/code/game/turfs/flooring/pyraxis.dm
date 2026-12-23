#define TEMPERATURE_PYRAXIS 243.15 // -30ºC

/turf/simulated/floor/outdoors/grass/pyraxis
	name = "growth"
	temperature = TEMPERATURE_PYRAXIS
	icon_state = "grass_sif0"
	initial_flooring = /datum/decl/flooring/grass/sif
	edge_blending_priority = 4
	grass_chance = 5
	turf_layers = list(
		/turf/simulated/floor/outdoors/rocks,
		/turf/simulated/floor/outdoors/newdirt
	)

	grass_types = list(
		/obj/structure/flora/sif/eyes = 1,
		/obj/structure/flora/sif/tendrils = 10,
		/obj/structure/flora/sif/frostbelle = 1
	)

/turf/simulated/floor/outdoors/snow/pyraxis
	temperature = TEMPERATURE_PYRAXIS
	turf_layers = list(
		/turf/simulated/floor/outdoors/rocks,
		/turf/simulated/floor/outdoors/newdirt,
		/turf/simulated/floor/outdoors/grass/pyraxis
	)
