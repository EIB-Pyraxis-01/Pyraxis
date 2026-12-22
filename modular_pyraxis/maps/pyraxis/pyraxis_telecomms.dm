// RX/TX
/////////////////////////////////////////////////////////////////////////////////////////
/obj/machinery/telecomms/receiver/preset_right/pyraxis
	id = "pyraxis_rx"
	freq_listening = list(AI_FREQ, MED_FREQ, SUP_FREQ, SRV_FREQ, COMM_FREQ, ENG_FREQ, SEC_FREQ, ENT_FREQ)

/obj/machinery/telecomms/broadcaster/preset_right/pyraxis
	id = "pyraxis_tx"

// RELAYS
/////////////////////////////////////////////////////////////////////////////////////////
/obj/machinery/telecomms/relay/preset/pyraxis/transit
	id = "Road Telecommunications Tower Relay"
	listening_level = Z_LEVEL_PYRAXIS_TRANSIT
	autolinkers = list("road_relay")

/obj/machinery/telecomms/relay/preset/pyraxis/transit
	id = "Town Telecommunications Relay"
	listening_level = Z_LEVEL_PYRAXIS_TOWN
	autolinkers = list("town_relay")

// HUB
/////////////////////////////////////////////////////////////////////////////////////////
/obj/machinery/telecomms/hub/preset/pyraxis
	id = "Hub"
	network = "tcommsat"
	autolinkers = list(
		"hub", "s_relay", "road_relay", "town_relay",
		"medical", "supply", "service", "common", "command", "engineering", "security",
		"receiverA", "broadcasterA"
	)

// BUS
/////////////////////////////////////////////////////////////////////////////////////////
/obj/machinery/telecomms/bus/preset_two/pyraxis
	freq_listening = list(SUP_FREQ, SRV_FREQ, EXP_FREQ)
	autolinkers = list("processor2", "supply", "service", "unused")
