#=============================================================================
#	client_portal_base.cmake
#
#	Project Script
#=============================================================================

include( "${SRCDIR}/game/client/client_base.cmake" )

set( CLIENT_PORTAL_BASE_SOURCE_FILES )
BEGIN_SRC( CLIENT_PORTAL_BASE_SOURCE_FILES "Source Files" )
	SRC_GRP(
		SOURCES
		#{
			"${CLIENT_BASE_DIR}/hud_chat.cpp"
			"${CLIENT_BASE_DIR}/c_team_objectiveresource.cpp"
			"${CLIENT_BASE_DIR}/c_team_objectiveresource.h"
		#}
	)

	SRC_GRP(
		SUBGROUP "HL2 DLL"
		SOURCES
		#{
			"${CLIENT_BASE_DIR}/episodic/flesh_internal_material_proxy.cpp"
			"${SHARED_BASE_DIR}/hl2/basehlcombatweapon_shared.cpp"
			"${CLIENT_BASE_DIR}/hl2/c_antlion_dust.cpp"
			"${CLIENT_BASE_DIR}/hl2/c_ar2_explosion.cpp"
			"${CLIENT_BASE_DIR}/hl2/c_barney.cpp"
			"${CLIENT_BASE_DIR}/hl2/c_basehlcombatweapon.cpp"
			"${CLIENT_BASE_DIR}/hl2/c_basehlcombatweapon.h"
			"${CLIENT_BASE_DIR}/hl2/c_basehlplayer.cpp"
			"${CLIENT_BASE_DIR}/hl2/c_basehlplayer.h"
			"${CLIENT_BASE_DIR}/hl2/c_citadel_effects.cpp"
			"${CLIENT_BASE_DIR}/hl2/c_corpse.cpp"
			"${CLIENT_BASE_DIR}/hl2/c_corpse.h"
			"${CLIENT_BASE_DIR}/hl2/c_func_tankmortar.cpp"
			"${CLIENT_BASE_DIR}/hl2/c_hl2_playerlocaldata.cpp"
			"${CLIENT_BASE_DIR}/hl2/c_hl2_playerlocaldata.h"
			"${CLIENT_BASE_DIR}/hl2/c_info_teleporter_countdown.cpp"
			"${CLIENT_BASE_DIR}/hl2/c_plasma_beam_node.cpp"
			"${CLIENT_BASE_DIR}/hl2/c_prop_combine_ball.cpp"
			"${CLIENT_BASE_DIR}/hl2/c_prop_combine_ball.h"
			"${CLIENT_BASE_DIR}/hl2/c_script_intro.cpp"
			"${SHARED_BASE_DIR}/script_intro_shared.cpp"
			"${CLIENT_BASE_DIR}/hl2/c_weapon_stunstick.cpp"
			"${SHARED_BASE_DIR}/hl2/citadel_effects_shared.h"
			"${CLIENT_BASE_DIR}/hl2/clientmode_hlnormal.h"
			"${SHARED_BASE_DIR}/hl2/env_headcrabcanister_shared.cpp"
			"${SHARED_BASE_DIR}/hl2/env_headcrabcanister_shared.h"
			"${CLIENT_BASE_DIR}/hl2/fx_bugbait.cpp"
			"${CLIENT_BASE_DIR}/hl2/fx_hl2_impacts.cpp"
			"${CLIENT_BASE_DIR}/hl2/fx_hl2_tracers.cpp"
			"${SHARED_BASE_DIR}/hl2/hl2_gamerules.cpp"
			"${SHARED_BASE_DIR}/hl2/hl2_gamerules.h"
			"${SHARED_BASE_DIR}/hl2/hl2_shareddefs.h"
			"${SHARED_BASE_DIR}/hl2/hl_gamemovement.cpp"
			"${SHARED_BASE_DIR}/hl2/hl_gamemovement.h"
			"${CLIENT_BASE_DIR}/hl2/hl_in_main.cpp"
			"${CLIENT_BASE_DIR}/hl2/hl_prediction.cpp"
			"${CLIENT_BASE_DIR}/hl2/vgui_rootpanel_hl2.cpp"
		#}
	)

	SRC_GRP(
		SUBGROUP "Portal"
		SOURCES
		#{
			"${CLIENT_BASE_DIR}/portal/c_env_lightraill_endpoint.cpp"
			"${CLIENT_BASE_DIR}/portal/c_env_portal_path_track.cpp"
			"${CLIENT_BASE_DIR}/portal/c_func_noportal_volume.cpp"
			"${CLIENT_BASE_DIR}/portal/c_func_noportal_volume.h"
			"${CLIENT_BASE_DIR}/portal/c_func_portal_bumper.cpp"
			"${CLIENT_BASE_DIR}/portal/c_func_portal_bumper.h"
			"${CLIENT_BASE_DIR}/portal/c_neurotoxin_countdown.cpp"
			"${CLIENT_BASE_DIR}/portal/c_neurotoxin_countdown.h"
			"${CLIENT_BASE_DIR}/portal/c_npc_portal_turret_floor.h"
			"${CLIENT_BASE_DIR}/portal/c_npc_portal_turret_floor.cpp"
			"${CLIENT_BASE_DIR}/portal/c_npc_rocket_turret.cpp"
			"${CLIENT_BASE_DIR}/portal/c_portal_base2d.cpp"
			"${CLIENT_BASE_DIR}/portal/c_portal_base2d.h"
			"${CLIENT_BASE_DIR}/portal/c_portal_gamestats.cpp"
			"${CLIENT_BASE_DIR}/portal/c_portal_gamestats.h"
			"${CLIENT_BASE_DIR}/portal/c_portal_player.cpp"
			"${CLIENT_BASE_DIR}/portal/c_portal_player.h"
			"${CLIENT_BASE_DIR}/portal/c_portalghostrenderable.cpp"
			"${CLIENT_BASE_DIR}/portal/c_portalghostrenderable.h"
			"${CLIENT_BASE_DIR}/portal/c_prop_energy_ball.cpp"
			"${CLIENT_BASE_DIR}/portal/c_prop_mirror.cpp"
			"${CLIENT_BASE_DIR}/portal/c_prop_portal.cpp"
			"${CLIENT_BASE_DIR}/portal/c_prop_portal.h"
			"${CLIENT_BASE_DIR}/portal/c_prop_portal_stats_display.cpp"
			"${CLIENT_BASE_DIR}/portal/c_prop_portal_stats_display.h"
			"${CLIENT_BASE_DIR}/portal/c_trigger_portal_cleanser.cpp"
			"${CLIENT_BASE_DIR}/portal/c_trigger_portal_cleanser.h"
			"${CLIENT_BASE_DIR}/portal/clientmode_portal.cpp"
			"${CLIENT_BASE_DIR}/portal/clientmode_portal.h"
			"${SHARED_BASE_DIR}/portal/env_lightrail_endpoint_shared.h"
			"${SHARED_BASE_DIR}/portal/env_portal_path_track_shared.h"
			"${CLIENT_BASE_DIR}/portal/fx_portal.cpp"
			"${CLIENT_BASE_DIR}/portal/hud_quickinfo.cpp"
			"${CLIENT_BASE_DIR}/portal/materialproxy_portal_pickalphamask.cpp"
			"${CLIENT_BASE_DIR}/portal/materialproxy_portalstatic.cpp"
			"${SHARED_BASE_DIR}/multiplayer/multiplayer_animstate.cpp"
			"${SHARED_BASE_DIR}/multiplayer/multiplayer_animstate.h"
			"${SHARED_BASE_DIR}/portal/portal_base2d_shared.cpp"
			"${SHARED_BASE_DIR}/portal/portal_base2d_shared.h"
			"${SHARED_BASE_DIR}/portal/portal_collideable_enumerator.cpp"
			"${SHARED_BASE_DIR}/portal/portal_collideable_enumerator.h"
			"${CLIENT_BASE_DIR}/portal/portal_credits.cpp"
			"${CLIENT_BASE_DIR}/portal/portal_dynamicmeshrenderingutils.cpp"
			"${CLIENT_BASE_DIR}/portal/portal_dynamicmeshrenderingutils.h"
			"${SHARED_BASE_DIR}/portal/portal_gamemovement.cpp"
			"${SHARED_BASE_DIR}/portal/portal_gamestats_shared.cpp"
			"${SHARED_BASE_DIR}/portal/portal_gamestats_shared.h"
			"${CLIENT_BASE_DIR}/portal/portal_hud_crosshair.cpp"
			"${CLIENT_BASE_DIR}/portal/portal_hud_crosshair.h"
			"${SHARED_BASE_DIR}/portal/portal_placement.cpp"
			"${SHARED_BASE_DIR}/portal/portal_placement.h"
			"${SHARED_BASE_DIR}/portal/portal_player_shared.cpp"
			"${SHARED_BASE_DIR}/portal/portal_player_shared.h"
			"${SHARED_BASE_DIR}/portal/portal_playeranimstate.cpp"
			"${SHARED_BASE_DIR}/portal/portal_playeranimstate.h"
			"${CLIENT_BASE_DIR}/portal/portal_render_targets.cpp"
			"${CLIENT_BASE_DIR}/portal/portal_render_targets.h"
			"${SHARED_BASE_DIR}/portal/portal_shareddefs.cpp"
			"${SHARED_BASE_DIR}/portal/portal_shareddefs.h"
			"${SHARED_BASE_DIR}/portal/portal_usermessages.cpp"
			"${SHARED_BASE_DIR}/portal/portal_util_shared.cpp"
			"${SHARED_BASE_DIR}/portal/portal_util_shared.h"
			"${SHARED_BASE_DIR}/portal/prop_portal_shared.cpp"
			"${SHARED_BASE_DIR}/portal/prop_portal_shared.h"
			"${SHARED_BASE_DIR}/portal/portalsimulation.cpp"
			"${SHARED_BASE_DIR}/portal/portalsimulation.h"
			"${SHARED_BASE_DIR}/portal/staticcollisionpolyhedroncache.cpp"
			"${SHARED_BASE_DIR}/portal/staticcollisionpolyhedroncache.h"
			"${CLIENT_BASE_DIR}/portal/portalrender.cpp"
			"${CLIENT_BASE_DIR}/portal/portalrender.h"
			"${CLIENT_BASE_DIR}/portal/portalrenderable_flatbasic.cpp"
			"${CLIENT_BASE_DIR}/portal/portalrenderable_flatbasic.h"
			"${CLIENT_BASE_DIR}/portal/vgui_portal_stats_display_screen.cpp"
			"${CLIENT_BASE_DIR}/portal/vgui_neurotoxin_countdown_screen.cpp"
		#}
	)

	SRC_GRP(
		SUBGROUP "Portal//Weapons"
		SOURCES
		#{
			"${CLIENT_BASE_DIR}/portal/c_weapon_physcannon.cpp"
			"${CLIENT_BASE_DIR}/portal/c_weapon_portalgun.cpp"
			"${CLIENT_BASE_DIR}/portal/c_weapon_portalgun.h"
			"${CLIENT_BASE_DIR}/portal/c_weapon_stubs_portal.cpp"
			"${SHARED_BASE_DIR}/portal/weapon_portalbase.cpp"
			"${SHARED_BASE_DIR}/portal/weapon_portalbase.h"
			"${SHARED_BASE_DIR}/portal/weapon_portalbasecombatweapon.cpp"
			"${SHARED_BASE_DIR}/portal/weapon_portalbasecombatweapon.h"
			"${SHARED_BASE_DIR}/portal/weapon_portalgun_shared.cpp"
			"${SHARED_BASE_DIR}/portal/weapon_portalgun_shared.h"
		#}
	)
END_SRC( CLIENT_PORTAL_BASE_SOURCE_FILES "Source Files" )

function( target_use_portal_base target exclude_sources )
	target_sources(
		${target} PRIVATE
		${CLIENT_PORTAL_BASE_SOURCE_FILES}
	)

	target_include_directories(
		${target} PRIVATE

		"${CLIENT_BASE_DIR}/hl2"
		"${CLIENT_BASE_DIR}/hl2/elements"
		"${CLIENT_BASE_DIR}/portal"
		"${CLIENT_BASE_DIR}/portal/vgui"
		"${SHARED_BASE_DIR}/hl2"
		"${SHARED_BASE_DIR}/multiplayer"
		"${SHARED_BASE_DIR}/portal"
	)

	target_compile_definitions(
		${target} PRIVATE

		PORTAL
	)

	target_use_client_base(
		TARGET ${target}
		EXCLUDE_SOURCES ${exclude_sources}
	)
endfunction()
