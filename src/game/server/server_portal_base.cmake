#=============================================================================
#	server_portal_base.cmake
#
#	Project Script
#=============================================================================

include( "${SRCDIR}/game/server/server_base.cmake" )

set( SERVER_PORTAL_BASE_SOURCE_FILES )
BEGIN_SRC( SERVER_PORTAL_BASE_SOURCE_FILES "Source Files" )
	SRC_GRP(
		SOURCES
		#{
			"${SERVER_BASE_DIR}/ai_eventresponse.cpp"
			"${SERVER_BASE_DIR}/ai_eventresponse.h"
			"${SERVER_BASE_DIR}/ai_relationship.cpp"
			"${SERVER_BASE_DIR}/base_gameinterface.cpp"
			"${SERVER_BASE_DIR}/basegrenade_concussion.cpp"
			"${SERVER_BASE_DIR}/basegrenade_contact.cpp"
			"${SERVER_BASE_DIR}/basegrenade_timed.cpp"
			"${SERVER_BASE_DIR}/entityflame.h"
			"${SERVER_BASE_DIR}/hl2/func_monitor.cpp"
			"${SERVER_BASE_DIR}/grenadethrown.cpp"
			"${SERVER_BASE_DIR}/grenadethrown.h"
			"${SERVER_BASE_DIR}/h_cycler.cpp"
			"${SERVER_BASE_DIR}/h_cycler.h"
			"${SERVER_BASE_DIR}/logic_achievement.cpp"
			"${SERVER_BASE_DIR}/monstermaker.cpp"
			"${SERVER_BASE_DIR}/monstermaker.h"
			"${SERVER_BASE_DIR}/physics_bone_follower.h"
			"${SHARED_BASE_DIR}/ragdoll_shared.h"
			"${SHARED_BASE_DIR}/solidsetdefaults.h"
			"${SERVER_BASE_DIR}/team_spawnpoint.cpp"
			"${SERVER_BASE_DIR}/team_spawnpoint.h"
			"${SHARED_BASE_DIR}/touchlink.h"
			"${SERVER_BASE_DIR}/vehicle_choreo_generic.cpp"
			"${SHARED_BASE_DIR}/vehicle_choreo_generic_shared.h"
			#"${SHARED_BASE_DIR}/weapon_parse_default.cpp"
		#}
	)

	SRC_GRP(
		SUBGROUP "Remove"
		SOURCES
		#{
			"${SERVER_BASE_DIR}/hl2/basehlcombatweapon.cpp"
			"${SERVER_BASE_DIR}/hl2/basehlcombatweapon.h"
			"${SHARED_BASE_DIR}/hl2/basehlcombatweapon_shared.cpp"
			"${SHARED_BASE_DIR}/hl2/basehlcombatweapon_shared.h"
			"${SERVER_BASE_DIR}/hl2/grenade_frag.cpp"
			"${SERVER_BASE_DIR}/hl2/grenade_frag.h"
			"${SERVER_BASE_DIR}/hl2/grenade_beam.cpp"
			"${SERVER_BASE_DIR}/hl2/grenade_beam.h"
		#}
	)

	SRC_GRP(
		SUBGROUP "HL2 DLL"
		SOURCES
		#{
			"${SERVER_BASE_DIR}/hl2/ai_behavior_actbusy.cpp"
			"${SERVER_BASE_DIR}/hl2/ai_behavior_actbusy.h"
			"${SERVER_BASE_DIR}/hl2/ai_behavior_functank.cpp"
			"${SERVER_BASE_DIR}/hl2/ai_behavior_functank.h"
			"${SERVER_BASE_DIR}/hl2/ai_interactions.h"
			"${SERVER_BASE_DIR}/hl2/antlion_dust.cpp"
			"${SERVER_BASE_DIR}/hl2/antlion_dust.h"
			"${SERVER_BASE_DIR}/hl2/ar2_explosion.cpp"
			"${SERVER_BASE_DIR}/hl2/ar2_explosion.h"
			"${SERVER_BASE_DIR}/hl2/cbasespriteprojectile.cpp"
			"${SERVER_BASE_DIR}/hl2/cbasespriteprojectile.h"
			"${SERVER_BASE_DIR}/hl2/citadel_effects.cpp"
			"${SHARED_BASE_DIR}/hl2/citadel_effects_shared.h"
			"${SERVER_BASE_DIR}/hl2/env_speaker.cpp"
			"${SERVER_BASE_DIR}/hl2/func_recharge.cpp"
			"${SERVER_BASE_DIR}/hl2/func_tank.cpp"
			"${SERVER_BASE_DIR}/hl2/func_tank.h"
			"${SERVER_BASE_DIR}/hl2/hl2_eventlog.cpp"
			"${SHARED_BASE_DIR}/hl2/hl2_gamerules.cpp"
			"${SHARED_BASE_DIR}/hl2/hl2_gamerules.h"
			"${SHARED_BASE_DIR}/hl2/hl2_shareddefs.h"
			"${SERVER_BASE_DIR}/hl2/hl2_triggers.cpp"
			"${SHARED_BASE_DIR}/hl2/hl_movedata.h"
			"${SERVER_BASE_DIR}/hl2/hl_playermove.cpp"
			"${SERVER_BASE_DIR}/hl2/item_suit.cpp"
			"${SERVER_BASE_DIR}/hl2/monster_dummy.cpp"
			"${SERVER_BASE_DIR}/hl2/npc_enemyfinder.cpp"
			"${SERVER_BASE_DIR}/npc_talker.cpp"
			"${SERVER_BASE_DIR}/npc_talker.h"
			"${SERVER_BASE_DIR}/hl2/npc_turret_floor.cpp"
			"${SERVER_BASE_DIR}/hl2/npc_bullseye.cpp"
			"${SERVER_BASE_DIR}/hl2/npc_bullseye.h"
			"${SERVER_BASE_DIR}/hl2/prop_combine_ball.cpp"
			"${SERVER_BASE_DIR}/hl2/prop_combine_ball.h"
			"${SERVER_BASE_DIR}/hl2/script_intro.cpp"
			"${SERVER_BASE_DIR}/hl2/script_intro.h"
			"${SHARED_BASE_DIR}/script_intro_shared.cpp"
			"${SERVER_BASE_DIR}/hl2/vehicle_viewcontroller.cpp"
			"${SERVER_BASE_DIR}/weapon_cubemap.cpp"
		#}
	)

	SRC_GRP(
		SUBGROUP "Portal"
		SOURCES
		#{
			"${SHARED_BASE_DIR}/portal/portal_weapon_parse.cpp"
			"${SERVER_BASE_DIR}/portal/cbaseanimatingprojectile.cpp"
			"${SERVER_BASE_DIR}/portal/cbaseanimatingprojectile.h"
			"${SERVER_BASE_DIR}/portal/env_lightrail_endpoint.cpp"
			"${SHARED_BASE_DIR}/portal/env_lightrail_endpoint_shared.h"
			"${SERVER_BASE_DIR}/portal/env_portal_credits.cpp"
			"${SERVER_BASE_DIR}/portal/env_portal_path_track.cpp"
			"${SHARED_BASE_DIR}/portal/env_portal_path_track_shared.h"
			"${SERVER_BASE_DIR}/portal/func_noportal_volume.cpp"
			"${SERVER_BASE_DIR}/portal/func_noportal_volume.h"
			"${SERVER_BASE_DIR}/portal/func_portal_bumper.cpp"
			"${SERVER_BASE_DIR}/portal/func_portal_bumper.h"
			"${SERVER_BASE_DIR}/portal/func_portal_detector.cpp"
			"${SERVER_BASE_DIR}/portal/func_portal_detector.h"
			"${SERVER_BASE_DIR}/portal/func_portal_orientation.cpp"
			"${SERVER_BASE_DIR}/portal/func_portal_orientation.h"
			"${SHARED_BASE_DIR}/multiplayer/multiplayer_animstate.cpp"
			"${SHARED_BASE_DIR}/multiplayer/multiplayer_animstate.h"
			"${SERVER_BASE_DIR}/portal/neurotoxin_countdown.cpp"
			"${SERVER_BASE_DIR}/portal/npc_portal_turret_floor.h"
			"${SERVER_BASE_DIR}/portal/npc_portal_turret_floor.cpp"
			"${SERVER_BASE_DIR}/portal/npc_rocket_turret.cpp"
			"${SERVER_BASE_DIR}/portal/npc_security_camera.h"
			"${SERVER_BASE_DIR}/portal/npc_security_camera.cpp"
			"${SERVER_BASE_DIR}/portal/physicsclonearea.cpp"
			"${SERVER_BASE_DIR}/portal/physicsshadowclone.cpp"
			"${SERVER_BASE_DIR}/portal/physicsshadowclone.h"
			"${SERVER_BASE_DIR}/portal/portal_base2d.cpp"
			"${SERVER_BASE_DIR}/portal/portal_base2d.h"
			"${SHARED_BASE_DIR}/portal/portal_base2d_shared.cpp"
			"${SHARED_BASE_DIR}/portal/portal_base2d_shared.h"
			"${SHARED_BASE_DIR}/portal/portal_collideable_enumerator.cpp"
			"${SHARED_BASE_DIR}/portal/portal_collideable_enumerator.h"
			"${SHARED_BASE_DIR}/portal/portal_gamemovement.cpp"
			"${SERVER_BASE_DIR}/portal/portal_gamestats.cpp"
			"${SERVER_BASE_DIR}/portal/portal_gamestats.h"
			"${SHARED_BASE_DIR}/portal/portal_gamestats_shared.cpp"
			"${SHARED_BASE_DIR}/portal/portal_gamestats_shared.h"				
			"${SERVER_BASE_DIR}/portal/portal_physics_collisionevent.cpp"
			"${SERVER_BASE_DIR}/portal/portal_physics_collisionevent.h"
			"${SHARED_BASE_DIR}/portal/portal_placement.cpp"
			"${SHARED_BASE_DIR}/portal/portal_placement.h"
			"${SERVER_BASE_DIR}/portal/portal_player.cpp"
			"${SERVER_BASE_DIR}/portal/portal_player.h"
			"${SHARED_BASE_DIR}/portal/portal_player_shared.cpp"
			"${SHARED_BASE_DIR}/portal/portal_player_shared.h"
			"${SHARED_BASE_DIR}/portal/portal_playeranimstate.cpp"
			"${SHARED_BASE_DIR}/portal/portal_playeranimstate.h"
			"${SHARED_BASE_DIR}/portal/portal_shareddefs.cpp"
			"${SHARED_BASE_DIR}/portal/portal_shareddefs.h"
			"${SHARED_BASE_DIR}/portal/portal_usermessages.cpp"
			"${SHARED_BASE_DIR}/portal/portal_util_shared.cpp"
			"${SHARED_BASE_DIR}/portal/portal_util_shared.h"
			"${SHARED_BASE_DIR}/portal/portalsimulation.cpp"
			"${SHARED_BASE_DIR}/portal/portalsimulation.h"
			"${SERVER_BASE_DIR}/portal/prop_energy_ball.cpp"
			"${SERVER_BASE_DIR}/portal/prop_glados_core.cpp"
			"${SERVER_BASE_DIR}/portal/prop_mirror.cpp"
			"${SERVER_BASE_DIR}/portal/prop_portal.cpp"
			"${SERVER_BASE_DIR}/portal/prop_portal.h"
			"${SERVER_BASE_DIR}/portal/prop_portal_stats_display.cpp"
			"${SERVER_BASE_DIR}/portal/pvs_extender.cpp"
			"${SERVER_BASE_DIR}/portal/pvs_extender.h"
			"${SHARED_BASE_DIR}/portal/prop_portal_shared.cpp"
			"${SHARED_BASE_DIR}/portal/prop_portal_shared.h"
			"${SERVER_BASE_DIR}/portal/prop_telescopic_arm.cpp"
			"${SHARED_BASE_DIR}/portal/staticcollisionpolyhedroncache.cpp"
			"${SHARED_BASE_DIR}/portal/staticcollisionpolyhedroncache.h"
			"${SERVER_BASE_DIR}/portal/trigger_portal_cleanser.h"
			"${SERVER_BASE_DIR}/portal/trigger_portal_cleanser.cpp"
		#}
	)

	SRC_GRP(
		SUBGROUP "Portal//Weapons"
		SOURCES
		#{
			"${SERVER_BASE_DIR}/portal/weapon_physcannon.cpp"
			"${SERVER_BASE_DIR}/portal/weapon_physcannon.h"
			"${SHARED_BASE_DIR}/portal/weapon_portalbase.cpp"
			"${SHARED_BASE_DIR}/portal/weapon_portalbase.h"
			"${SHARED_BASE_DIR}/portal/weapon_portalbasecombatweapon.cpp"
			"${SERVER_BASE_DIR}/portal/weapon_portalgun.cpp"
			"${SERVER_BASE_DIR}/portal/weapon_portalgun.h"
			"${SHARED_BASE_DIR}/portal/weapon_portalgun_shared.cpp"
			"${SHARED_BASE_DIR}/portal/weapon_portalgun_shared.h"
		#}
	)
END_SRC( SERVER_PORTAL_BASE_SOURCE_FILES "Source Files" )

function( target_use_portal_base target exclude_sources )
	target_sources(
		${target} PRIVATE
		${SERVER_PORTAL_BASE_SOURCE_FILES}
	)

	target_include_directories(
		${target} PRIVATE

		"${SHARED_BASE_DIR}/portal"
		"${SERVER_BASE_DIR}/hl2"
		"${SERVER_BASE_DIR}/episodic"
		"${SHARED_BASE_DIR}/multiplayer"
		"${SHARED_BASE_DIR}/hl2"
		"${SHARED_BASE_DIR}/portal"
		"${SERVER_BASE_DIR}/portal"
	)

	target_compile_definitions(
		${target} PRIVATE

		PORTAL
		USES_SAVERESTORE
	)

	target_use_server_base(
		TARGET ${target}
		EXCLUDE_SOURCES ${exclude_sources}
	)
endfunction()
