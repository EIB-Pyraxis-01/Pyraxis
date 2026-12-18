/turf/simulated/floor/outdoors/grass/sif/seasonal
	turf_layers = list(
		/turf/simulated/floor/outdoors/rocks,
		/turf/simulated/floor/outdoors/newdirt
	)

/turf/simulated/floor/outdoors/grass/sif/seasonal/LateInitialize()
	. = ..()
	switch(GLOB.world_time_season)
		if("spring")
			if(prob(75))
				return
		if("summer")
			if(prob(90))
				return
		if("autumn")
			if(prob(85))
				return
		if("winter")
			if(prob(25))
				return

	chill()

/turf/simulated/floor/outdoors/newdirt/seasonal
	turf_layers = list(
		/turf/simulated/floor/outdoors/rocks
	)

/turf/simulated/floor/outdoors/newdirt/seasonal/LateInitialize()
	. = ..()
	switch(GLOB.world_time_season)
		if("spring")
			if(prob(75))
				return
		if("summer")
			if(prob(90))
				return
		if("autumn")
			if(prob(85))
				return
		if("winter")
			if(prob(25))
				return

	chill()
