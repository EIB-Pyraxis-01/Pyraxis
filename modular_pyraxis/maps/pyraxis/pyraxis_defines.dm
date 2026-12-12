/datum/map/pyraxis
	name = "Pyraxis 01"
	full_name = "EIB Pyraxis 01"
	path = "pyraxis"

	zlevel_datum_type = /datum/map_z_level/pyraxis

	lobby_screens = list('html/lobby/logo1.png')
	id_hud_icons = 'icons/mob/hud_jobs_vr.dmi'

	holomap_smoosh = list(list(
		Z_LEVEL_PYRAXIS_UNDERGROUND,
		Z_LEVEL_PYRAXIS_FLOOR,
		Z_LEVEL_PYRAXIS_UPPER
	))

	station_name = "EIB Pyraxis 01"
	station_short = "Pyraxis 01"
	dock_name = "Pyraxis"
	boss_name = "Pyraxis Local Government"
	boss_short = "Local Government"
	company_name = "Einstein Engines"
	company_short = "EE"
	starsys_name = "TBD"
	use_overmap = FALSE

	shuttle_docked_message = "The scheduled transport to town has arrived. It will depart in approximately %ETD%"
	shuttle_leaving_dock = "The employee transfer transport has left the stop. Estimate %ETA% until the transport arrives at town."
	shuttle_called_message = "An employee transfer transport to town has been scheduled. The transport has been called. Those leaving should proceed to the stop in approximately %ETA%."
	shuttle_recall_message = "The scheduled employee transfer has been cancelled."

	station_networks = list(
		NETWORK_CARGO,
		NETWORK_CIRCUITS,
		NETWORK_CIVILIAN,
		NETWORK_COMMAND,
		NETWORK_ENGINE,
		NETWORK_ENGINEERING,
		NETWORK_FIRST_DECK,
		NETWORK_SECOND_DECK,
		NETWORK_THIRD_DECK,
		NETWORK_MEDICAL,
		NETWORK_ROBOTS,
		NETWORK_SECURITY,
		NETWORK_TELECOM,
	)

	secondary_networks = list(
		NETWORK_ERT,
		NETWORK_MERCENARY,
		NETWORK_THUNDER,
		NETWORK_COMMUNICATORS,
		NETWORK_ALARM_ATMOS,
		NETWORK_ALARM_POWER,
		NETWORK_ALARM_FIRE,
		NETWORK_SUPPLY,
		)

	usable_email_tlds = list("freemail.ee", "protonmail.py")
	allowed_spawns = list("Town")
	default_skybox = /datum/skybox_settings/pyraxis

	planet_datums_to_make = list(
		/datum/planet/pyraxis
		)

	meteor_strike_areas = list(/area/pyraxis/station/outside)

	unit_test_z_levels = list(
		Z_LEVEL_PYRAXIS_UNDERGROUND,
		Z_LEVEL_PYRAXIS_FLOOR,
		Z_LEVEL_PYRAXIS_UPPER
	)

	lateload_z_levels = list(
		list(Z_NAME_PYRAXIS_TRANSIT, Z_NAME_PYRAXIS_TOWN)
	)

	ai_shell_restricted = TRUE
	ai_shell_allowed_levels = list(
		Z_LEVEL_PYRAXIS_UNDERGROUND,
		Z_LEVEL_PYRAXIS_FLOOR,
		Z_LEVEL_PYRAXIS_UPPER
	)

/*
/datum/map/pyraxis/perform_map_generation()
	// First, place a bunch of submaps. This comes before tunnel/forest generation as to not interfere with the submap.(This controls POI limit generation, increase or lower its values to have more or less POI's)

	// Cave submaps are first.
	var/surface_mine_z = GLOB.map_templates_loaded[Z_NAME_ALIAS_SURFACE_MINES]
	seed_submaps(list(surface_mine_z), 140, /area/surface/cave/unexplored/normal, /datum/map_template/surface/mountain_ch/normal)  //CHOMPEdit bumped up from 60 to 80
	seed_submaps(list(surface_mine_z), 140, /area/surface/cave/unexplored/deep, /datum/map_template/surface/mountain_ch/deep)  //CHOMPEdit bumped up from 60 to 80

	// Plains to make them less plain.
	var/surface_z = GLOB.map_templates_loaded[Z_NAME_ALIAS_SURFACE]
	seed_submaps(list(surface_z), 220, /area/surface/outside/plains/normal, /datum/map_template/surface/plains_ch) // Center area is WIP until map editing settles down.  //CHOMPEdit bumped up from 80 to 140

	// Wilderness is next.
	var/surface_wild_z = GLOB.map_templates_loaded[Z_NAME_ALIAS_SURFACE_WILDS]
	seed_submaps(list(surface_wild_z), 240, /area/surface/outside/wilderness/normal, /datum/map_template/surface/wilderness_ch/normal)  //CHOMPEdit bumped up from 60 to 150
	seed_submaps(list(surface_wild_z), 240, /area/surface/outside/wilderness/deep, /datum/map_template/surface/wilderness_ch/deep)  //CHOMPEdit bumped up from 60 to 150
	// If Space submaps are made, add a line to make them here as well.

	// Now for the tunnels. (This decides the load order of ore generation and cave generation. Check Random_Map to see % )
	new /datum/random_map/automata/cave_system/(null, 1, 1, surface_mine_z, world.maxx, world.maxy) // Create the mining Z-level.
	new /datum/random_map/noise/ore(null, 1, 1, surface_mine_z, 64, 64)         // Create the mining ore distribution map.
	return TRUE
*/

/datum/map/pyraxis/get_map_info()
	. = list()
	. += "EIB Pyraxis 01 is a recently built power plant built in the now colonized frigid planet Pyraxis.<br>"
	. += "Though Pyraxis seems like a peaceful colony, there seems to be something off about it."
	return jointext(., "<br>")

/datum/skybox_settings/pyraxis
	icon_state = "dyable"

#define PYRAXIS_MAP_SIZE 255
#define PYRAXIS_MAP_CENTER_GUTTER 40
#define PYRAXIS_HOLOMAP_MARGIN_X ((HOLOMAP_ICON_SIZE - (2*PYRAXIS_MAP_SIZE) - PYRAXIS_MAP_CENTER_GUTTER) / 2)
#define PYRAXIS_HOLOMAP_MARGIN_Y ((HOLOMAP_ICON_SIZE - (2*PYRAXIS_MAP_SIZE)) / 2)

/datum/map_z_level/pyraxis
	flags = MAP_LEVEL_STATION|MAP_LEVEL_CONTACT|MAP_LEVEL_PLAYER|MAP_LEVEL_CONSOLES|MAP_LEVEL_CONSOLES
	holomap_legend_x = 255
	holomap_legend_y = 255

/datum/map_z_level/pyraxis/underground
	z = Z_LEVEL_PYRAXIS_UNDERGROUND
	name = Z_NAME_PYRAXIS_UNDERGROUND
	base_turf = /turf/simulated/floor/outdoors/rocks
	holomap_offset_x = PYRAXIS_HOLOMAP_MARGIN_X
	holomap_offset_y = PYRAXIS_HOLOMAP_MARGIN_Y - PYRAXIS_MAP_CENTER_GUTTER / 2

/datum/map_z_level/pyraxis/floor
	z = Z_LEVEL_PYRAXIS_FLOOR
	name = Z_NAME_PYRAXIS_FLOOR
	base_turf = /turf/simulated/open
	holomap_offset_y = PYRAXIS_HOLOMAP_MARGIN_Y - PYRAXIS_MAP_CENTER_GUTTER / 2 + PYRAXIS_MAP_SIZE

/datum/map_z_level/pyraxis/upper
	z = Z_LEVEL_PYRAXIS_UPPER
	name = Z_NAME_PYRAXIS_UPPER
	base_turf = /turf/simulated/open
	holomap_offset_y = PYRAXIS_HOLOMAP_MARGIN_Y - PYRAXIS_MAP_CENTER_GUTTER / 2 + PYRAXIS_MAP_SIZE

/datum/map_template/pyraxis_lateload
	allow_duplicates = FALSE
	var/associated_map_datum

/datum/map_template/pyraxis_lateload/on_map_loaded(z)
	if(!associated_map_datum || !ispath(associated_map_datum))
		log_game("Extra z-level [src] has no associated map datum")
		return

	new associated_map_datum(using_map, z)
	return ..()

/datum/map_z_level/pyraxis_lateload/New(datum/map/map, mapZ)
	z = mapZ
	return ..(map)

/datum/map_template/pyraxis_lateload/transit
	name = Z_NAME_PYRAXIS_TRANSIT
	desc = "The road between the town and the station."
	mappath = "modular_pyraxis/maps/pyraxis/transit.dmm"

	associated_map_datum = /datum/map_z_level/pyraxis/transit

/datum/map_z_level/pyraxis/transit
	name = Z_NAME_PYRAXIS_TRANSIT
	flags = MAP_LEVEL_CONTACT|MAP_LEVEL_PLAYER|MAP_LEVEL_SEALED|MAP_LEVEL_VORESPAWN
	base_turf = /turf/simulated/floor/outdoors/rocks

/datum/map_template/pyraxis_lateload/town
	name = Z_NAME_PYRAXIS_TOWN
	desc = "The town where most, if not all, workers reside."
	mappath = "modular_pyraxis/maps/pyraxis/town.dmm"

	associated_map_datum = /datum/map_z_level/pyraxis/town

/datum/map_z_level/pyraxis/town
	name = Z_NAME_PYRAXIS_TOWN
	flags = MAP_LEVEL_CONTACT|MAP_LEVEL_PLAYER|MAP_LEVEL_SEALED|MAP_LEVEL_VORESPAWN
	base_turf = /turf/simulated/floor/outdoors/rocks

/datum/planet/pyraxis
	expected_z_levels = list(
		Z_LEVEL_PYRAXIS_UNDERGROUND,
		Z_LEVEL_PYRAXIS_FLOOR,
		Z_LEVEL_PYRAXIS_UPPER,
		Z_LEVEL_PYRAXIS_TRANSIT,
		Z_LEVEL_PYRAXIS_TOWN
	)
