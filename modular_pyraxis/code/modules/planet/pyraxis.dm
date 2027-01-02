#define PYRAXIS_ONE_ATMOSPHERE		92.5
#define PYRAXIS_AVG_TEMP			243.15 	// -30ºC
#define PYRAXIS_CAVE_TEMP			293.15	// 20ºC

#define PYRAXIS_PER_N2				0.78
#define PYRAXIS_PER_O2				0.21
#define PYRAXIS_PER_N2O				0.00
#define PYRAXIS_PER_CO2				0.01
#define PYRAXIS_PER_PHORON			0.00

//Math only beyond this point
#define PYRAXIS_MOL_PER_TURF	(PYRAXIS_ONE_ATMOSPHERE*CELL_VOLUME/(PYRAXIS_AVG_TEMP*R_IDEAL_GAS_EQUATION))
#define PYRAXIS_MOL_N2			(PYRAXIS_MOL_PER_TURF * PYRAXIS_PER_N2)
#define PYRAXIS_MOL_O2			(PYRAXIS_MOL_PER_TURF * PYRAXIS_PER_O2)
#define PYRAXIS_MOL_N2O			(PYRAXIS_MOL_PER_TURF * PYRAXIS_PER_N2O)
#define PYRAXIS_MOL_CO2			(PYRAXIS_MOL_PER_TURF * PYRAXIS_PER_CO2)
#define PYRAXIS_MOL_PHORON		(PYRAXIS_MOL_PER_TURF * PYRAXIS_PER_PHORON)

//Turfmakers
#define PYRAXIS_SET_ATMOS	nitrogen=PYRAXIS_MOL_N2;oxygen=PYRAXIS_MOL_O2;carbon_dioxide=PYRAXIS_MOL_CO2;phoron=PYRAXIS_MOL_PHORON;temperature=PYRAXIS_AVG_TEMP
#define PYRAXIS_TURF_CREATE(x)	x/pyraxis/nitrogen=PYRAXIS_MOL_N2;x/pyraxis/oxygen=PYRAXIS_MOL_O2;x/pyraxis/carbon_dioxide=PYRAXIS_MOL_CO2;x/pyraxis/phoron=PYRAXIS_MOL_PHORON;x/pyraxis/temperature=PYRAXIS_AVG_TEMP;x/pyraxis/outdoors=TRUE;x/pyraxis/update_graphic(list/graphic_add = null, list/graphic_remove = null) return 0
#define PYRAXIS_TURF_CREATE_UN(x)	x/pyraxis/nitrogen=PYRAXIS_MOL_N2;x/pyraxis/oxygen=PYRAXIS_MOL_O2;x/pyraxis/carbon_dioxide=PYRAXIS_MOL_CO2;x/pyraxis/phoron=PYRAXIS_MOL_PHORON;x/pyraxis/temperature=PYRAXIS_AVG_TEMP

/turf/unsimulated/wall/planetary/pyraxis
	name = "impassable rock"
	desc = "It's quite impassable"
	icon = 'icons/turf/walls.dmi'
	icon_state = "rock-dark"
	alpha = 0xFF
	PYRAXIS_SET_ATMOS

/turf/unsimulated/wall/planetary/pyraxis/cave
	temperature = PYRAXIS_CAVE_TEMP

PYRAXIS_TURF_CREATE(/turf/simulated/floor/outdoors/newdirt)
PYRAXIS_TURF_CREATE(/turf/simulated/floor/outdoors/snow)
PYRAXIS_TURF_CREATE(/turf/simulated/floor/outdoors/rocks)
PYRAXIS_TURF_CREATE(/turf/simulated/floor/outdoors/road)
PYRAXIS_TURF_CREATE(/turf/simulated/floor/outdoors/sidewalk)
PYRAXIS_TURF_CREATE(/turf/simulated/floor/outdoors/grass)
PYRAXIS_TURF_CREATE(/turf/simulated/mineral/floor)

/turf/simulated/mineral/floor/pyraxis/cave
	temperature = PYRAXIS_CAVE_TEMP

GLOBAL_DATUM(planet_pyraxis, /datum/planet/pyraxis)

/datum/planet/pyraxis
	name = "Pyraxis"
	desc = "A frigid planet, in the edge of SolGov's controlled space. Some stories talk about anomalous activities in it, but it's yet to be proven."
	current_time = new /datum/time/pyraxis()
	planetary_wall_type = /turf/unsimulated/wall/planetary/pyraxis
	cryogenic_temp_shift = TRUE

/datum/planet/pyraxis/New()
	..()
	GLOB.planet_pyraxis = src
	weather_holder = new /datum/weather_holder/pyraxis(src)

/datum/planet/pyraxis/update_sun()
	..()
	var/datum/time/time = current_time
	var/length_of_day = time.seconds_in_day / 10 / 60 / 60
	var/noon = length_of_day / 2
	var/distance_from_noon = abs(text2num(time.show_time("hh")) - noon)
	sun_position = distance_from_noon / noon
	sun_position = abs(sun_position - 1)

	var/low_brightness = null
	var/high_brightness = null

	var/low_color = null
	var/high_color = null
	var/min = 0

	switch(sun_position)
		if(0 to 0.40) // Night
			low_brightness = 0.2
			low_color = "#000066"

			high_brightness = 0.5
			high_color = "#66004D"
			min = 0

		if(0.40 to 0.50) // Twilight
			low_brightness = 0.6
			low_color = "#66004D"

			high_brightness = 0.8
			high_color = "#CC3300"
			min = 0.40

		if(0.50 to 0.70) // Sunrise/set
			low_brightness = 0.8
			low_color = "#CC3300"

			high_brightness = 0.9
			high_color = "#FF9933"
			min = 0.50

		if(0.70 to 1.00) // Noon
			low_brightness = 0.9
			low_color = "#DDDDDD"

			high_brightness = 1.0
			high_color = "#FFFFFF"
			min = 0.70

	var/interpolate_weight = (abs(min - sun_position)) * 4
	var/weather_light_modifier = 1
	if(weather_holder && weather_holder.current_weather)
		weather_light_modifier = weather_holder.current_weather.light_modifier

	var/new_brightness = (LERP(low_brightness, high_brightness, interpolate_weight) ) * weather_light_modifier

	var/new_color = null
	if(weather_holder && weather_holder.current_weather && weather_holder.current_weather.light_color)
		new_color = weather_holder.current_weather.light_color
	else
		var/list/low_color_list = hex2rgb(low_color)
		var/low_r = low_color_list[1]
		var/low_g = low_color_list[2]
		var/low_b = low_color_list[3]

		var/list/high_color_list = hex2rgb(high_color)
		var/high_r = high_color_list[1]
		var/high_g = high_color_list[2]
		var/high_b = high_color_list[3]

		var/new_r = LERP(low_r, high_r, interpolate_weight)
		var/new_g = LERP(low_g, high_g, interpolate_weight)
		var/new_b = LERP(low_b, high_b, interpolate_weight)

		new_color = rgb(new_r, new_g, new_b)

	update_sun_deferred(new_brightness, new_color)

/datum/time/pyraxis
	seconds_in_day = 60 * 60 * 27 * 10 // 972000 seconds - 27 hours

/datum/weather/pyraxis
	var/next_lightning_strike = 0
	var/min_lightning_cooldown = 0
	var/max_lightning_cooldown = 0

/*
/datum/weather/pyraxis/proc/changeTurfs(snowing, fail_chance)
    var/datum/planet/pyraxis/planet = holder.our_planet
    if(!planet.chillable_turfs)
        planet.buildWeatherLists()

    var/list/source = snowing ? planet.chillable_turfs : planet.clearable_turfs
    var/list/destination = snowing ? planet.clearable_turfs : planet.chillable_turfs

    for(var/n in 1 to rand(5, 15))
        if(prob(fail_chance))
            continue
        var/turf/simulated/floor/outdoors/T = pick_n_take(source)
        if(!istype(T))
            continue
        if(!T.is_outdoors())
            source += T
            continue

        var/was_snow = istype(T, /turf/simulated/floor/outdoors/snow)
        if(snowing && !was_snow)
            T.chill()
        else if(!snowing && was_snow && LAZYLEN(T.turf_layers))
            T.demote()

        if(istype(T, /turf/simulated/floor/outdoors/snow) == snowing)
            destination += T

/datum/weather/pyraxis/proc/snow_effect(fail_chance = 90)
	changeTurfs(TRUE, fail_chance)

/datum/weather/pyraxis/proc/clear_effect(fail_chance = 90)
	changeTurfs(FALSE, fail_chance)
*/
