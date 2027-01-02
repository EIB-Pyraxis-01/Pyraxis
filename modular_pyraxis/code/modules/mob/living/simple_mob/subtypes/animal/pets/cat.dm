// Horribly shitcoded but I was laughing my ass off while making this, keep for future shenanigans

/mob/living/simple_mob/animal/passive/cat/meme
	name = "cat?"
	var/started = FALSE
	var/list/cue_timers = list()
	var/list/kittens = list()

/mob/living/simple_mob/animal/passive/cat/meme/Destroy()
	endShow()
	return ..()

/mob/living/simple_mob/animal/passive/cat/meme/attack_hand(mob/user)
	. = ..()
	if(!started && user.a_intent == I_HELP && stat == CONSCIOUS)
		startShow()

/mob/living/simple_mob/animal/passive/cat/meme/proc/startShow()
	started = TRUE
	playsound(src, 'modular_pyraxis/sound/oiiai_rave.ogg', 25, FALSE)

	cue(0.3, PROC_REF(setSpin), TRUE)
	cue(1.8, PROC_REF(setSpin), FALSE)
	cue(3.1, PROC_REF(setSpin), TRUE)
	cue(5.1, PROC_REF(setSpin), FALSE)
	cue(6.1, PROC_REF(startRave))
	cue(6.1, PROC_REF(setSpin), TRUE)

	for(var/second in list(12, 14, 16, 18))
		cue(second, PROC_REF(changeLight))

	cue(30.2, PROC_REF(kittenBreak))
	cue(31.4, PROC_REF(endKittenBreak))

	for(var/second in list(34.4, 37.6, 40.6))
		cue(second, PROC_REF(setSpin), FALSE)
		VARSET_IN(src, dir, WEST, second)
		cue(second + 0.2, PROC_REF(setSpin), TRUE)

	cue(43.2, PROC_REF(vanish))

/mob/living/simple_mob/animal/passive/cat/meme/proc/cue(second, procref, argument)
	cue_timers += addtimer(CALLBACK(src, procref, argument), second SECONDS, TIMER_STOPPABLE)

/mob/living/simple_mob/animal/passive/cat/meme/proc/setSpin(new_state)
	if(new_state)
		SpinAnimation(5, -1)
		lay_down()
	else
		animate(src, transform = transform, time = 0)
		lay_down()

/mob/living/simple_mob/animal/passive/cat/meme/proc/startRave()
	changeLight()
	setSpin(TRUE)

/mob/living/simple_mob/animal/passive/cat/meme/proc/changeLight()
	var/list/colors = list("#ff4fd8", "#4fd8ff", "#7dff6a", "#ffd84f")
	for(var/obj/machinery/light/light in range(5, src))
		light.flicker(2)
	set_light(6, 1.5, pick(colors))

/mob/living/simple_mob/animal/passive/cat/meme/proc/kittenBreak()
	var/second = 0.025
	setSpin(FALSE)
	for(var/turf/T in orange(3, src))
		if(second >= 1)
			continue
		second = second + 0.025
		if(!T.density && prob(25))
			cue(second, PROC_REF(spawnKitten), T)

/mob/living/simple_mob/animal/passive/cat/meme/proc/spawnKitten(turf/kittyTurf)
	kittens += new /mob/living/simple_mob/animal/passive/cat/kitten(kittyTurf)

/mob/living/simple_mob/animal/passive/cat/meme/proc/endKittenBreak()
	QDEL_LIST(kittens)
	setSpin(TRUE)

/mob/living/simple_mob/animal/passive/cat/meme/proc/vanish()
	qdel(src)

/mob/living/simple_mob/animal/passive/cat/meme/proc/endShow()
	new /obj/effect/decal/cleanable/ash(loc)
	for(var/id in cue_timers)
		deltimer(id)
	cue_timers.Cut()
	QDEL_LIST(kittens)
	started = FALSE

/mob/living/simple_mob/animal/passive/cat/meme/SelfMove(turf/n, direct, movetime)
	if(started)
		return FALSE
	return ..()

/mob/living/simple_mob/animal/passive/cat/meme/death()
	endShow()
	setSpin(FALSE)
	set_light(0)
	update_transform()
	return ..()
