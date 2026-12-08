/datum/weather/pyraxis/fog
	name = "fog"
	icon_state = "fog"
	wind_high = 1
	wind_low = 0
	light_modifier = 0.7

	transition_chances = list()

	observed_message = "A fogbank has rolled over the region."
	transition_messages = list(
		"Fog rolls in.",
		"Visibility falls as the air becomes dense.",
		"The clouds drift lower, as if to smother the forests."
	)
	imminent_transition_message = "Clouds are drifting down as the area is getting foggy."
	outdoor_sounds_type = /datum/looping_sound/weather/wind
	indoor_sounds_type = /datum/looping_sound/weather/wind/indoors

/datum/weather/pyraxis/fog/New()
	switch(GLOB.world_time_season)
		if("spring")
			transition_chances = list(
				WEATHER_OVERCAST = 10,
				WEATHER_FOG = 5,
				WEATHER_RAIN = 60,
				WEATHER_HAIL = 10,
				WEATHER_LIGHT_SNOW = 10,
				WEATHER_CLEAR = 5,
				)
		if("summer")
			transition_chances = list(
				WEATHER_OVERCAST = 20,
				WEATHER_FOG = 15,
				WEATHER_RAIN = 60,
				WEATHER_CLEAR = 5
				)
		if("autumn")
			transition_chances = list(
				WEATHER_OVERCAST = 10,
				WEATHER_FOG = 5,
				WEATHER_RAIN = 80,
				WEATHER_HAIL = 4,
				WEATHER_CLEAR = 1
				)
		if("winter")
			transition_chances = list(
				WEATHER_OVERCAST = 10,
				WEATHER_RAIN = 40,
				WEATHER_LIGHT_SNOW = 20,
				WEATHER_HAIL = 30
				)
	. = ..()
