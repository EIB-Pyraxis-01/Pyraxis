/turf/simulated/floor/water/hot
	name = "hot spring"

/turf/simulated/floor/water/hot/Initialize(mapload)
	. = ..()
	add_shared_particles(/particles/hotspring_steam, "hotsprings")
