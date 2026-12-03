#-----------------------------------------------------------------------------
#	matchmaking_portal2_inc
#
#	Project Script
#-----------------------------------------------------------------------------

include_guard( GLOBAL )

include( "${SRCDIR}/matchmaking/matchmaking_inc.cmake" )

function( include_matchmaking_portal2 target GAMESUBDIR )

	set( MATCHMAKING_PORTAL2_SOURCE_FILES )
	BEGIN_SRC( MATCHMAKING_PORTAL2_SOURCE_FILES "portal2" )
		SRC_GRP(
			SOURCES
			#{
				"${GAMESUBDIR}/mm_title.h"
				"${GAMESUBDIR}/mm_title.cpp"
				"${GAMESUBDIR}/mm_title_gamesettingsmgr.cpp"
				"${GAMESUBDIR}/mm_title_main.cpp"
				"${GAMESUBDIR}/mm_title_richpresence.h"
				"${GAMESUBDIR}/mm_title_richpresence.cpp"
				"${GAMESUBDIR}/mm_title_titledata.cpp"
			#}
		)
	END_SRC( MATCHMAKING_PORTAL2_SOURCE_FILES "portal2" )

	target_sources( ${target} PRIVATE ${MATCHMAKING_PORTAL2_SOURCE_FILES} )
	include_matchmaking( ${target} "portal2" )

endfunction()
