#=============================================================================
#	server_swarm.cmake
#
#	Project Script
#=============================================================================

include( "${CMAKE_CURRENT_LIST_DIR}/server_base.cmake" )
include( "${CMAKE_CURRENT_LIST_DIR}/server_portal_base.cmake" )
if( ( ${IS_WINDOWS} OR ${IS_OSX} OR ${IS_LINUX} ) AND NOT ${NO_STEAM} )
include( "${CMAKE_CURRENT_LIST_DIR}/server_econ_base.cmake" )
endif()

set( GENERATED_PROTO_DIR "${SERVER_BASE_DIR}/portal2/generated_proto" )

set( SERVER_PORTAL2_SOURCE_FILES )
BEGIN_SRC( SERVER_PORTAL2_SOURCE_FILES "Source Files" )
	SRC_GRP(
		SOURCES
		#{
			"${SHARED_BASE_DIR}/predicted_viewmodel.cpp"
			"${SHARED_BASE_DIR}/predicted_viewmodel.h"
		#}
	)

	SRC_GRP(
		SUBGROUP "Workshop"
		SOURCES
		#{
			"${SHARED_BASE_DIR}/ugc_request_manager.cpp"
			"${SHARED_BASE_DIR}/ugc_request_manager.h"
			"${SHARED_BASE_DIR}/ugc_utils.cpp"
			"${SHARED_BASE_DIR}/ugc_utils.h"
			"${SHARED_BASE_DIR}/ugc_file_info_manager.cpp"
			"${SHARED_BASE_DIR}/ugc_file_info_manager.h"
			"${SHARED_BASE_DIR}/ugc_workshop_manager.cpp"
			"${SHARED_BASE_DIR}/ugc_workshop_manager.h"
		#}
	)

	SRC_GRP(
		SUBGROUP "Portal"
		SOURCES
		#{
			"${SERVER_BASE_DIR}/portal/portal_client.cpp"
			"${SHARED_BASE_DIR}/portal/portal_gamerules.cpp"
			"${SHARED_BASE_DIR}/portal/portal_gamerules.h"
			"${SHARED_BASE_DIR}/portal/portal_mp_gamerules.cpp"
			"${SHARED_BASE_DIR}/portal/portal_mp_gamerules.h"
		#}
	)

	if( ${IS_WINDOWS} OR ${IS_OSX} OR ${IS_LINUX} AND NOT ${NO_STEAM} )
		SRC_GRP(
			SUBGROUP "Portal//Economy"
			SOURCES
			#{
				"${SHARED_BASE_DIR}/portal2/portal2_item_inventory.cpp"
				"${SHARED_BASE_DIR}/portal2/portal2_item_inventory.h"

				"${SHARED_BASE_DIR}/portal2/portal2_item_schema.cpp"
				"${SHARED_BASE_DIR}/portal2/portal2_item_schema.h"

				"${SHARED_BASE_DIR}/portal2/portal2_item_system.cpp"
				"${SHARED_BASE_DIR}/portal2/portal2_item_system.h"
			#}
		)
	endif()

	SRC_GRP(
		SUBGROUP "Portal//Portal 2"
		SOURCES
		#{
			"${SERVER_BASE_DIR}/portal2/baseprojectedentity.cpp"
			"${SERVER_BASE_DIR}/portal2/baseprojectedentity.h"
			"${SERVER_BASE_DIR}/portal2/baseprojector.cpp"
			"${SERVER_BASE_DIR}/portal2/baseprojector.h"
			"${SERVER_BASE_DIR}/portal2/projected_entity_ambient_sound_proxy.cpp"
			"${SERVER_BASE_DIR}/portal2/projected_entity_ambient_sound_proxy.h"
			"${SERVER_BASE_DIR}/portal2/env_portal_laser.cpp"
			"${SERVER_BASE_DIR}/portal2/env_portal_laser.h"
			"${SERVER_BASE_DIR}/portal2/func_placement_clip.cpp"
			"${SERVER_BASE_DIR}/portal2/info_coop_spawn.cpp"
			"${SERVER_BASE_DIR}/portal2/info_placement_helper.cpp"
			"${SERVER_BASE_DIR}/portal2/info_placement_helper.h"
			"${SERVER_BASE_DIR}/portal2/info_player_ping_detector.cpp"
			"${SERVER_BASE_DIR}/portal2/logic_timescale.cpp"
			"${SERVER_BASE_DIR}/portal2/logic_timescale.h"
			"${SERVER_BASE_DIR}/portal2/item_nugget.cpp"
			"${SERVER_BASE_DIR}/portal2/npc_hover_turret.cpp"
			"${SERVER_BASE_DIR}/portal2/point_laser_target.cpp"
			"${SERVER_BASE_DIR}/portal2/point_laser_target.h"
			"${SERVER_BASE_DIR}/portal2/point_futbol_shooter.cpp"
			"${SERVER_BASE_DIR}/portal2/portal_playerlocaldata.cpp"
			"${SERVER_BASE_DIR}/portal2/portal_playerlocaldata.h"
			"${SERVER_BASE_DIR}/portal2/projectedwallentity.h"
			"${SERVER_BASE_DIR}/portal2/projectedwallentity.cpp"
			"${SERVER_BASE_DIR}/portal2/prop_button.cpp"
			"${SERVER_BASE_DIR}/portal2/prop_floor_button.cpp"
			"${SERVER_BASE_DIR}/portal2/prop_linked_portal_door.cpp"
			"${SERVER_BASE_DIR}/portal2/propglassfutbol.cpp"
			"${SERVER_BASE_DIR}/portal2/propwallprojector.cpp"
			"${SERVER_BASE_DIR}/portal2/propwallprojector.h"
			"${SERVER_BASE_DIR}/portal2/prop_rockettripwire.h"
			"${SERVER_BASE_DIR}/portal2/prop_rockettripwire.cpp"
			"${SERVER_BASE_DIR}/portal2/prop_weightedcube.cpp"
			"${SERVER_BASE_DIR}/portal2/prop_weightedcube.h"
			"${SERVER_BASE_DIR}/portal2/prop_personality_sphere.cpp"
			"${SERVER_BASE_DIR}/portal2/func_portalled.cpp"
			"${SERVER_BASE_DIR}/portal2/func_portalled.h"
			"${SERVER_BASE_DIR}/portal2/npc_personality_core.cpp"
			"${SERVER_BASE_DIR}/portal2/prop_monster_box.cpp"
			"${SERVER_BASE_DIR}/portal2/prop_monster_box.h"
			"${SERVER_BASE_DIR}/portal2/indicator_panel.cpp"
			"${SERVER_BASE_DIR}/portal2/indicator_panel.h"
			"${SERVER_BASE_DIR}/portal2/trigger_catapult.cpp"
			"${SERVER_BASE_DIR}/portal2/trigger_catapult.h"
			"${SERVER_BASE_DIR}/portal2/trigger_playerteam.cpp"
			"${SERVER_BASE_DIR}/portal2/trigger_ping_detector.cpp"
			"${SERVER_BASE_DIR}/portal2/point_changelevel.cpp"
			"${SERVER_BASE_DIR}/portal2/pointsurvey.cpp"
			"${SERVER_BASE_DIR}/portal2/pointsurvey.h"
			"${SERVER_BASE_DIR}/portal2/trigger_tractorbeam.h"
			"${SERVER_BASE_DIR}/portal2/trigger_tractorbeam.cpp"
			"${SERVER_BASE_DIR}/portal2/prop_tractorbeam.h"
			"${SERVER_BASE_DIR}/portal2/prop_tractorbeam.cpp"
			"${SERVER_BASE_DIR}/portal2/rocketprojectile.cpp"
			"${SERVER_BASE_DIR}/portal2/rocketprojectile.h"
			"${SERVER_BASE_DIR}/portal2/level_placard_display.cpp"
			"${SERVER_BASE_DIR}/portal2/mp_lobby_screen.cpp"
			"${SERVER_BASE_DIR}/portal2/portal_race_checkpoint.cpp"
			"${SERVER_BASE_DIR}/portal2/prop_exploding_futbol.cpp"
			"${SERVER_BASE_DIR}/portal2/prop_exploding_futbol.h"
			"${SERVER_BASE_DIR}/portal2/portal_pointpush.h"
			"${SERVER_BASE_DIR}/portal2/portal_pointpush.cpp"
			"${SERVER_BASE_DIR}/portal2/fizzler_effects.h"
			"${SERVER_BASE_DIR}/portal2/fizzler_effects.cpp"
			"${SERVER_BASE_DIR}/portal2/hitbox_damaged_entity.h"
			"${SERVER_BASE_DIR}/portal2/npc_wheatley_boss.cpp"
			"${SERVER_BASE_DIR}/portal2/portal_mp_stats.h"
			"${SERVER_BASE_DIR}/portal2/portal_mp_stats.cpp"
			"${SERVER_BASE_DIR}/portal2/fizzler_multiorigin_sound_player.h"
			"${SERVER_BASE_DIR}/portal2/fizzler_multiorigin_sound_player.cpp"
			"${SERVER_BASE_DIR}/portal2/prop_hot_potato.cpp"
			"${SERVER_BASE_DIR}/portal2/portal_ui_controller.h"
			"${SERVER_BASE_DIR}/portal2/portal_ui_controller.cpp"
			"${SERVER_BASE_DIR}/portal2/portal_procedural_generator.h"
			"${SERVER_BASE_DIR}/portal2/portal_procedural_generator.cpp"
			"${SERVER_BASE_DIR}/portal2/challenge_mode_end_node.cpp"
			"${SERVER_BASE_DIR}/portal2/portal2_research_data_tracker.h"
			"${SERVER_BASE_DIR}/portal2/portal2_research_data_tracker.cpp"

			"${SERVER_BASE_DIR}/portal2/info_portal_score.cpp"
			"${SHARED_BASE_DIR}/portal2/vs_game_shared.h"

			"${SHARED_BASE_DIR}/portal2/hitbox_damaged_entity_shared.h"
			"${SHARED_BASE_DIR}/portal2/hitbox_damaged_entity_shared.cpp"
			"${SHARED_BASE_DIR}/portal2/portal_grabcontroller_shared.h"
			"${SHARED_BASE_DIR}/portal2/portal_grabcontroller_shared.cpp"
			"${SHARED_BASE_DIR}/portal2/player_pickup.h"
			"${SHARED_BASE_DIR}/portal2/player_pickup.cpp"
			"${SHARED_BASE_DIR}/portal2/portal_pointpush_shared.cpp"

			"${SHARED_BASE_DIR}/portal2/weapon_item_base_shared.h"
			"${SHARED_BASE_DIR}/portal2/weapon_item_base_shared.cpp"
			"${SHARED_BASE_DIR}/portal2/weapon_promo_items_shared.h"
			"${SHARED_BASE_DIR}/portal2/weapon_promo_items_shared.cpp"

			"${SHARED_BASE_DIR}/portal/baseprojectedentity_shared.h"
			"${SHARED_BASE_DIR}/portal/baseprojectedentity_shared.cpp"
			"${SHARED_BASE_DIR}/portal/projectedwallentity_shared.cpp"
			"${SHARED_BASE_DIR}/portal/trigger_tractorbeam_shared.h"
			"${SHARED_BASE_DIR}/portal/trigger_tractorbeam_shared.cpp"

			"${SHARED_BASE_DIR}/portal2/damage_database.h"
			"${SHARED_BASE_DIR}/portal2/damage_database.cpp"
			"${SHARED_BASE_DIR}/portal2/trigger_catapult_shared.cpp"

			"${SERVER_BASE_DIR}/portal2/prop_testchamber_door.cpp"
			"${SERVER_BASE_DIR}/portal2/prop_testchamber_door.h"

			"${SHARED_BASE_DIR}/portal2/material_index_data_ops_proxy.h"
			"${SHARED_BASE_DIR}/portal2/material_index_data_ops_proxy.cpp"
		#}
	)

	SRC_GRP(
		SUBGROUP "Portal//Paint"
		SOURCES
		#{
			# shared
			"${SHARED_BASE_DIR}/portal/paintable_entity.h"
			"${SHARED_BASE_DIR}/portal/prop_paint_power_user.h"
			"${SHARED_BASE_DIR}/portal/player_pickup_paint_power_user.h"
			"${SHARED_BASE_DIR}/portal/paint_color_manager.h"
			"${SHARED_BASE_DIR}/portal/paint_color_manager.cpp"
			"${SHARED_BASE_DIR}/portal/paint_power_user_interface.h"
			"${SHARED_BASE_DIR}/portal/paint_power_user_interface.cpp"
			"${SHARED_BASE_DIR}/portal/paint_power_user.h"
			"${SHARED_BASE_DIR}/portal/paint_power_info.h"
			"${SHARED_BASE_DIR}/portal/paint_power_info.cpp"
			"${SHARED_BASE_DIR}/portal/stick_partner.h"
			"${SHARED_BASE_DIR}/portal/stick_partner.cpp"
			"${SHARED_BASE_DIR}/portal/paint_blobs_shared.h"
			"${SHARED_BASE_DIR}/portal/paint_blobs_shared.cpp"
			"${SHARED_BASE_DIR}/portal/paint_stream_manager.h"
			"${SHARED_BASE_DIR}/portal/paint_stream_manager.cpp"
			"${SHARED_BASE_DIR}/portal/paint_sprayer_shared.h"
			"${SHARED_BASE_DIR}/portal/paint_sprayer_shared.cpp"
			"${SHARED_BASE_DIR}/portal/paint_cleanser_manager.h"
			"${SHARED_BASE_DIR}/portal/paint_cleanser_manager.cpp"
			"${SHARED_BASE_DIR}/portal/weapon_paintgun_shared.h"
			"${SHARED_BASE_DIR}/portal/weapon_paintgun_shared.cpp"
			"${SHARED_BASE_DIR}/portal/paint_stream_shared.h"
			"${SHARED_BASE_DIR}/portal/paint_stream_shared.cpp"
			"${SHARED_BASE_DIR}/portal2/paint_saverestore.h"
			"${SHARED_BASE_DIR}/portal2/paint_saverestore.cpp"

			# server
			"${SERVER_BASE_DIR}/portal2/paint_database.h"
			"${SERVER_BASE_DIR}/portal2/paint_database.cpp"
			"${SERVER_BASE_DIR}/portal2/paint_sprayer.h"
			"${SERVER_BASE_DIR}/portal2/paint_sprayer.cpp"
			"${SERVER_BASE_DIR}/portal2/trigger_paint_cleanser.h"
			"${SERVER_BASE_DIR}/portal2/trigger_paint_cleanser.cpp"
			"${SERVER_BASE_DIR}/portal2/weapon_paintgun.h"
			"${SERVER_BASE_DIR}/portal2/weapon_paintgun.cpp"
			"${SERVER_BASE_DIR}/portal2/paint_swap_guns.h"
			"${SERVER_BASE_DIR}/portal2/paint_swap_guns.cpp"
			"${SERVER_BASE_DIR}/portal2/item_paint_power_pickup.cpp"
			"${SERVER_BASE_DIR}/portal2/prop_paint_bomb.h"
			"${SERVER_BASE_DIR}/portal2/prop_paint_bomb.cpp"
			"${SERVER_BASE_DIR}/portal2/paint_bot_temp.h"
			"${SERVER_BASE_DIR}/portal2/paint_bot_temp.cpp"
			"${SERVER_BASE_DIR}/portal2/prop_physics_paintable.cpp"
			"${SERVER_BASE_DIR}/portal2/cpaintblob.h"
			"${SERVER_BASE_DIR}/portal2/cpaintblob.cpp"
			"${SERVER_BASE_DIR}/portal2/paint_stream.h"
			"${SERVER_BASE_DIR}/portal2/paint_stream.cpp"
			"${SERVER_BASE_DIR}/portal2/paint_sphere.h"
			"${SERVER_BASE_DIR}/portal2/paint_sphere.cpp"
		#}
	)

	SRC_GRP(
		SUBGROUP "Portal//Paint//Additional Public Header Files"
		SOURCES
		#{
			"${SRCDIR}/public/meshutils/mesh.h"
		#}
	)
END_SRC( SERVER_PORTAL2_SOURCE_FILES "Source Files" )

set(
	SERVER_PORTAL2_EXCLUDE_SOURCES

	# SanyaSho - From server_base.cmake
	"${SERVER_BASE_DIR}/player_pickup.cpp" #[!$PORTAL2]
	"${SERVER_BASE_DIR}/player_pickup.h" #[!$PORTAL2]
)

add_object(
	TARGET server_portal2
	MODULE
	PROPERTY_FOLDER "Game (Portal 2)"
	INSTALL_OUTNAME "server"
	INSTALL_DEST "${GAMEDIR}/portal2/bin/${PLATFORM_SUBDIR}"
	SOURCES ${SERVER_PORTAL2_SOURCE_FILES}
)

target_include_directories(
	server_portal2 PRIVATE

	"${SHARED_BASE_DIR}/hl2"
	"${SHARED_BASE_DIR}/episodic"
	"${SERVER_BASE_DIR}/hl2"
	"${SERVER_BASE_DIR}/episodic"
	"${SHARED_BASE_DIR}/portal"
	"${SERVER_BASE_DIR}/portal"
	"${SHARED_BASE_DIR}/multiplayer"
	"${SHARED_BASE_DIR}/portal2"
	"${SERVER_BASE_DIR}/portal2"
	"${SRCDIR}/public/meshutils"
)

target_compile_definitions(
	server_portal2 PRIVATE

	USES_SAVERESTORE
	PORTAL2
	PORTAL

	$<$<OR:${IS_WINDOWS},${IS_OSX},${IS_LINUX}>:PORTAL2_PUZZLEMAKER>

	$<$<AND:${IS_WINDOWS},${CEG}>:USE_CEG>
)

target_link_libraries(
	server_portal2 PRIVATE

	meshutils
	$<$<OR:${IS_WINDOWS},${IS_POSIX}>:blobulator>
	$<$<AND:${IS_WINDOWS},${CEG}>:fileextd>
)

target_use_portal_base(
	server_portal2
	SERVER_PORTAL2_EXCLUDE_SOURCES
)

target_use_econ_base(
	server_portal2
	${GENERATED_PROTO_DIR}
)