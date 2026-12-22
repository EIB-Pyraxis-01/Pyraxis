/turf/simulated/floor/outdoors
	var/chill_on_load = FALSE

/turf/simulated/floor/outdoors/grass/sif/seasonal/Initialize(mapload)
	. = ..()
	chill_on_load = mapload

/turf/simulated/floor/outdoors/grass/sif/seasonal
	tree_chance = 0
	turf_layers = list(
		/turf/simulated/floor/outdoors/rocks,
		/turf/simulated/floor/outdoors/newdirt
	)

/turf/simulated/floor/outdoors/grass/sif/seasonal/LateInitialize()
	. = ..()
	if(chill_on_load)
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
				if(prob(15))
					return

		chill()

/turf/simulated/floor/outdoors/newdirt/seasonal
	turf_layers = list(
		/turf/simulated/floor/outdoors/rocks
	)

/turf/simulated/floor/outdoors/newdirt/seasonal/Initialize(mapload)
	. = ..()
	chill_on_load = mapload

/turf/simulated/floor/outdoors/newdirt/seasonal/LateInitialize()
	. = ..()
	if(chill_on_load)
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
				if(prob(35))
					return

		chill()
