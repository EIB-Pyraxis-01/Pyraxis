/turf/simulated/floor/water/hot
	name = "hot spring"

/turf/simulated/floor/water/hot/Initialize(mapload)
	. = ..()
	add_shared_particles(/particles/hotspring_steam, "hotsprings")

/turf/simulated/floor/water/hot/process()
	for(var/mob/living/carbon/human/human in src)
		if(human.bodytemperature >= T0C+50)
			human.bodytemperature += 5
