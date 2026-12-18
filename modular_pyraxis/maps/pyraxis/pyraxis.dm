#if !defined(USING_MAP_DATUM)

	#include "pyraxis_defines.dm"

	#include "pyraxis_areas/station/cargo.dm"
	#include "pyraxis_areas/station/civilian.dm"
	#include "pyraxis_areas/station/command.dm"
	#include "pyraxis_areas/station/elevators.dm"
	#include "pyraxis_areas/station/engineering.dm"
	#include "pyraxis_areas/station/maintenance.dm"
	#include "pyraxis_areas/station/medical.dm"
	#include "pyraxis_areas/station/security.dm"
	#include "pyraxis_areas/station/station.dm"
	#include "pyraxis_areas/town.dm"
	#include "pyraxis_areas/transit.dm"

	#include "pyraxis_shuttles.dm"
	#include "pyraxis_telecomms.dm"
	#include "pyraxis_portals.dm"
	#include "pyraxis_elevators.dm"
	#include "pyraxis_poi_maps.dm"

	#ifndef AWAY_MISSION_TEST //Don't include these for just testing away missions
		#include "pyraxismap.dmm"
	#endif

	#define USING_MAP_DATUM /datum/map/pyraxis

#elif !defined(MAP_OVERRIDE)

	#warn A map has already been included, ignoring Pyraxis

#endif
