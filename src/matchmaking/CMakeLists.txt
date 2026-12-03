#-----------------------------------------------------------------------------
#	matchmaking_base / matchmaking_base_ds
#
#	Project Script
#-----------------------------------------------------------------------------

include( "matchmaking_base_inc.cmake" )

set( DUMMY_SOURCE_FILES )


##
## matchmaking_base
##

set(
	MATCHMAKING_BASE_EXCLUDE_SOURCE
)

add_object(
	TARGET matchmakingbase
	STATIC
	SOURCE ${DUMMY_SOURCE_FILES}
)

include_matchmaking_base( matchmakingbase MATCHMAKING_BASE_EXCLUDE_SOURCE )

target_compile_definitions(
	matchmakingbase PRIVATE

	MATCHMAKING_DLL
)


##
## matchmaking_base_ds
##

set(
	MATCHMAKING_BASE_DS_EXCLUDE_SOURCE

	"mm_session.cpp"

	"ds_searcher.h"
	"ds_searcher.cpp"
	"match_searcher.h"
	"match_searcher.cpp"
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

	"leaderboards.h"
	"player.h"
	"searchmanager.h"
	"leaderboards.cpp"
	"player.cpp"
	"searchmanager.cpp"
)

add_object(
	TARGET matchmakingbase_ds
	STATIC
	SOURCE ${DUMMY_SOURCE_FILES}
)

include_matchmaking_base( matchmakingbase_ds MATCHMAKING_BASE_DS_EXCLUDE_SOURCE )

target_compile_definitions(
	matchmakingbase_ds PRIVATE

	MATCHMAKING_DS_DLL
	SWDS
)
