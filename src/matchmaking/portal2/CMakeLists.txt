#-----------------------------------------------------------------------------
#	matchmaking_portal2 / matchmaking_ds_portal2
#
#	Project Script
#-----------------------------------------------------------------------------

include( "matchmaking_portal2_inc.cmake" )

set( DUMMY_SOURCE_FILES )


##
## matchmaking_portal2
##

add_object(
	TARGET matchmaking_portal2
	MODULE
	PROPERTY_FOLDER "Game (Portal 2)"
	INSTALL_DEST "${GAMEDIR}/portal2/bin/${PLATFORM_SUBDIR}"
	INSTALL_OUTNAME "matchmaking"
	SOURCES ${DUMMY_SOURCE_FILES}
)

target_compile_definitions( matchmaking_portal2 PRIVATE MATCHMAKING_DLL )
target_link_libraries( matchmaking_portal2 PRIVATE matchmakingbase )

include_matchmaking_portal2( matchmaking_portal2 "${CMAKE_CURRENT_LIST_DIR}" )


##
## matchmaking_ds_portal2
##

add_object(
	TARGET matchmaking_ds_portal2
	MODULE
	PROPERTY_FOLDER "Game (Portal 2)"
	INSTALL_DEST "${GAMEDIR}/portal2/bin/${PLATFORM_SUBDIR}"
	INSTALL_OUTNAME "matchmaking_ds"
	SOURCES ${DUMMY_SOURCE_FILES}
)

target_compile_definitions( matchmaking_ds_portal2 PRIVATE MATCHMAKING_DS_DLL SWDS )
target_link_libraries( matchmaking_ds_portal2 PRIVATE matchmakingbase_ds )

include_matchmaking_portal2( matchmaking_ds_portal2 "${CMAKE_CURRENT_LIST_DIR}" )
