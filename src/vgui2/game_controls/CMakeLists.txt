#-----------------------------------------------------------------------------
#	game_controls
#
#	Project Script
#-----------------------------------------------------------------------------

cmake_minimum_required( VERSION 3.20 FATAL_ERROR )

set( GAME_CONTROLS_SOURCE_FILES )
BEGIN_SRC( GAME_CONTROLS_SOURCE_FILES "Source Files" )
	SRC_GRP(
		SOURCES
		#{
			"animdata.cpp"
			"dynamicrect.cpp"
			"gamegraphic.cpp"
			"gametext.cpp"
			"GameLayer.cpp"
			"gamerect.cpp"
			"gamestage.cpp"
			"gameuidefinition.cpp"
			"gameuidynamictextures.cpp"
			"gameuischeme.cpp"
			"GameUISystem.cpp"
			"gameuisystemmgr.cpp"
			"gameuisystemsurface.cpp"
			"graphicgroup.cpp"
			"hitarea.cpp"
			"inputgameui.cpp"
			"keyrepeat.cpp"
			"textdisplay.cpp"
			"typedlog.cpp"
			"uigeometry.cpp"
		#}
	)

	SRC_GRP(
		SUBGROUP "Scripting Source Files"
		SOURCES
		#{
			"gameuiscriptsystem.cpp"
			"gameuiscriptinterface.cpp"
			"gameuiscript.cpp"
			"graphicscriptinterface.cpp"
		#}
	)
END_SRC( GAME_CONTROLS_SOURCE_FILES "Source Files" )

set( GAME_CONTROLS_HEADER_FILES )
BEGIN_SRC( GAME_CONTROLS_HEADER_FILES "Header Files" )
	SRC_GRP(
		SOURCES
		#{
			"animdata.h"
			"dynamicrect.h"
			"gametext.h"
			"gamelayer.h"
			"gamerect.h"
			"gamestage.h"
			"gameuidefinition.h"
			"gameuidynamictextures.h"
			"gameuischeme.h"
			"gameuisystem.h"
			"gameuisystemmgr.h"
			"gameuisystemsurface.h"
			"graphicgroup.h"
			"hitarea.h"
			"inputgameui.h"
			"gamegraphic.h"
			"keyrepeat.h"
			#"textdisplay.h"
			"typedlog.h"
			"uigeometry.h"
		#}
	)

	SRC_GRP(
		SUBGROUP "Scripting Header Files"
		SOURCES
		#{
			"gameuiscriptsystem.h"
			"gameuiscriptinterface.h"
			"gameuiscript.h"
			"graphicscriptinterface.h"
		#}
	)
END_SRC( GAME_CONTROLS_HEADER_FILES "Header Files" )

BEGIN_SRC( GAME_CONTROLS_HEADER_FILES "Public Header Files" )
	SRC_GRP(
		SOURCES
		#{
			"${SRCDIR}/public/game_controls/igameuisystemmgr.h"
			"${SRCDIR}/common/game_controls/textdisplay.h"
			"${SRCDIR}/public/tier1/utlmemory.h"
			"${SRCDIR}/public/tier1/utlrbtree.h"
			"${SRCDIR}/public/tier1/utlvector.h"
		#}
	)
END_SRC( GAME_CONTROLS_HEADER_FILES "Public Header Files" )

add_object(
	TARGET game_controls
	STATIC
	SOURCES ${GAME_CONTROLS_SOURCE_FILES} ${GAME_CONTROLS_HEADER_FILES}
)

target_include_directories(
	game_controls PRIVATE

	"${SRCDIR}/public/game_controls"
	"${SRCDIR}/common/game_controls"
)

target_compile_definitions(
	game_controls PRIVATE

	GAMECONTROLS_LIB
)
