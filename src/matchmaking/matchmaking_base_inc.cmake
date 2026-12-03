#-----------------------------------------------------------------------------
#	matchmaking_base_inc
#
#	Project Script
#-----------------------------------------------------------------------------

function( include_matchmaking_base target EXCLUDE_SOURCE )
	set( MATCHMAKING_SOURCE_FILES )
	BEGIN_SRC( MATCHMAKING_SOURCE_FILES "Matchmaking" )
		SRC_GRP(
			SUBGROUP "Headers"
			SOURCES
			#{
				"matchmakingqos.h"
				"mm_framework.h"
				"mm_netmsgcontroller.h"
				"mm_events.h"
				"mm_extensions.h"
				"mm_session.h"
				"mm_title_main.h"
				"mm_voice.h"
			#}
		)

		SRC_GRP(
			SOURCES
			#{
				"matchmakingqos.cpp"
				"mm_events.cpp"
				"mm_extensions.cpp"
				"mm_framework.cpp"
				"mm_netmsgcontroller.cpp"
				"mm_session.cpp"
				"mm_voice.cpp"
			#}
		)
	END_SRC( MATCHMAKING_SOURCE_FILES "Matchmaking" )

	BEGIN_SRC( MATCHMAKING_SOURCE_FILES "Sessions" )
		SRC_GRP(
			SOURCES
			#{
				"ds_searcher.h"
				"ds_searcher.cpp"
				"match_searcher.h"
				"match_searcher.cpp"
				"mm_netmgr.h"
				"mm_netmgr.cpp"
				"mm_session_offline_custom.h"
				"mm_session_offline_custom.cpp"
				"mm_session_online_client.h"
				"mm_session_online_client.cpp"
				"mm_session_online_host.h"
				"mm_session_online_host.cpp"
				"mm_session_online_search.h"
				"mm_session_online_search.cpp"
				"mm_session_online_teamsearch.h"
				"mm_session_online_teamsearch.cpp"
				"sys_session.h"
				"sys_session.cpp"
			#}
		)
	END_SRC( MATCHMAKING_SOURCE_FILES "Sessions" )

	BEGIN_SRC( MATCHMAKING_SOURCE_FILES "Platform - Steam" )
		SRC_GRP(
			SOURCES
			#{
				"steam_apihook.cpp"
				"steam_apihook.h"
				"steam_datacenterjobs.h"
				"steam_datacenterjobs.cpp"
				"steam_lobbyapi.cpp"
				"steam_lobbyapi.h"
			#}
		)
	END_SRC( MATCHMAKING_SOURCE_FILES "Platform - Steam" )

	BEGIN_SRC( MATCHMAKING_SOURCE_FILES "Platform - Xbox 360" )
		SRC_GRP(
			SOURCES
			#{
				"x360_lobbyapi.cpp"
				"x360_lobbyapi.h"
				"x360_netmgr.cpp"
				"x360_netmgr.h"
				"x360_xlsp_cmd.cpp"
				"x360_xlsp_cmd.h"
			#}
		)
	END_SRC( MATCHMAKING_SOURCE_FILES "Platform - Xbox 360" )

	BEGIN_SRC( MATCHMAKING_SOURCE_FILES "Systems" )
		SRC_GRP(
			SUBGROUP "Headers"
			SOURCES
			#{
				"datacenter.h"
				"leaderboards.h"
				"matchsystem.h"
				"mm_dlc.h"
				"player.h"
				"playermanager.h"
				"searchmanager.h"
				"servermanager.h"
			#}
		)

		SRC_GRP(
			SOURCES
			#{
				"datacenter.cpp"
				"mm_dlc.cpp"
				"leaderboards.cpp"
				"matchsystem.cpp"
				"player.cpp"
				"playermanager.cpp"
				"searchmanager.cpp"
				"servermanager.cpp"
			#}
		)
	END_SRC( MATCHMAKING_SOURCE_FILES "Systems" )

	BEGIN_SRC( MATCHMAKING_SOURCE_FILES "Utils" )
		SRC_GRP(
			SOURCES
			#{
				"extkeyvalues.h"
				"extkeyvalues.cpp"
			#}
		)
	END_SRC( MATCHMAKING_SOURCE_FILES "Utils" )

	BEGIN_SRC( MATCHMAKING_SOURCE_FILES "Public Headers" )
		SRC_GRP(
			SOURCES
			#{
				"${SRCDIR}/public/matchmaking/idatacenter.h"
				"${SRCDIR}/public/matchmaking/imatchasync.h"
				"${SRCDIR}/public/matchmaking/imatchextensions.h"
				"${SRCDIR}/public/matchmaking/imatchevents.h"
				"${SRCDIR}/public/matchmaking/imatchframework.h"
				"${SRCDIR}/public/matchmaking/imatchtitle.h"
				"${SRCDIR}/public/matchmaking/imatchnetworkmsg.h"
				"${SRCDIR}/public/matchmaking/imatchsystem.h"
				"${SRCDIR}/public/matchmaking/imatchvoice.h"
				"${SRCDIR}/public/matchmaking/iplayer.h"
				"${SRCDIR}/public/matchmaking/iplayermanager.h"
				"${SRCDIR}/public/matchmaking/isearchmanager.h"
				"${SRCDIR}/public/matchmaking/iservermanager.h"
			#}
		)
	END_SRC( MATCHMAKING_SOURCE_FILES "Public Headers" )

	BEGIN_SRC( MATCHMAKING_SOURCE_FILES "Source Files" )
		SRC_GRP(
			SOURCES
			#{
				"${SRCDIR}/public/filesystem_helpers.cpp"
				"main.cpp"
			#}
		)
	END_SRC( MATCHMAKING_SOURCE_FILES "Source Files" )

	if( ${EXCLUDE_SOURCE} )
		list( REMOVE_ITEM MATCHMAKING_SOURCE_FILES ${${EXCLUDE_SOURCE}} )
	endif()

	target_sources( ${target} PRIVATE ${MATCHMAKING_SOURCE_FILES} )

	target_include_directories(
		${target} PRIVATE

		${SRCDIR}/gcsdk/steamextra
		${SRCDIR}/game/shared
	)

	target_compile_definitions(
		${target} PRIVATE

		NO_STRING_T
		VECTOR
		VERSION_SAFE_STEAM_API_INTERFACES
		PROTECTED_THINGS_ENABLE
		NO_STEAM_GAMECOORDINATOR

		$<$<NOT:${IS_PS3}>:strncpy=use_Q_strncpy_instead;_snprintf=use_Q_snprintf_instead>
	)

	target_link_libraries(
		${target} PRIVATE

		$<$<NOT:$<OR:${IS_X360},${IS_PS3}>>:gcsdk${_STATICLIB_EXT}>
	)
endfunction()
