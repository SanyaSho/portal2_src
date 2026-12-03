#-----------------------------------------------------------------------------
#	serverbrowser
#
#	Project Script
#-----------------------------------------------------------------------------

cmake_minimum_required( VERSION 3.20 FATAL_ERROR )

set( SERVERBROWSER_SOURCE_FILES )
BEGIN_SRC( SERVERBROWSER_SOURCE_FILES "Source Files" )
	SRC_GRP(
		SOURCES
		#{
			"basegamespage.cpp"
			"blacklistedservers.cpp"
			"customgames.cpp"
			"dialogaddserver.cpp"
			"dialoggameinfo.cpp"
			"dialogserverpassword.cpp"
			"favoritegames.cpp"
			"friendsgames.cpp"
			"historygames.cpp"
			"internetgames.cpp"
			"langames.cpp"
			"modlist.cpp"
			"serverbrowser.cpp"
			"serverbrowserdialog.cpp"
			"servercontextmenu.cpp"
			"serverlistcompare.cpp"
			"spectategames.cpp"
			"vacbannedconnrefuseddialog.cpp"
			"vacbannedconnrefuseddialog.h"

			"quicklistpanel.cpp"

			"${SRCDIR}/public/vgui_controls/vgui_controls.cpp"
		#}
	)
END_SRC( SERVERBROWSER_SOURCE_FILES "Source Files" )

set( SERVERBROWSER_HEADER_FILES )
BEGIN_SRC( SERVERBROWSER_HEADER_FILES "Header Files" )
	SRC_GRP(
		SOURCES
		#{
			"basegamespage.h"
			"blacklistedservers.h"
			"customgames.h"
			"dialogaddserver.h"
			"dialoggameinfo.h"
			"dialogserverpassword.h"
			"favoritegames.h"
			"friendsgames.h"
			"historygames.h"
			"internetgames.h"
			"langames.h"
			"modlist.h"
			"serverbrowser.h"
			"serverbrowserdialog.h"
			"servercontextmenu.h"
			"serverlistcompare.h"
			"spectategames.h"
			"quicklistpanel.h"
		#}
	)
END_SRC( SERVERBROWSER_HEADER_FILES "Header Files" )

BEGIN_SRC( SERVERBROWSER_HEADER_FILES "Exposed interfaces" )
	SRC_GRP(
		SOURCES
		#{
			"${SRCDIR}/common/serverbrowser/iserverbrowser.h"
		#}
	)
END_SRC( SERVERBROWSER_HEADER_FILES "Exposed interfaces" )

add_object(
	TARGET serverbrowser
	MODULE
	INSTALL_DEST "${GAMEDIR}/bin/${PLATFORM_SUBDIR}"
	SOURCES ${SERVERBROWSER_SOURCE_FILES} ${SERVERBROWSER_HEADER_FILES}
)

target_compile_definitions(
	serverbrowser PRIVATE

	VERSION_SAFE_STEAM_API_INTERFACES
	SERVERBROWSER_EXPORTS
	GAME_SRC

	$<$<AND:${IS_WINDOWS},${IS_32BIT}>:_USE_32BIT_TIME_T>
)

target_link_libraries(
	serverbrowser PRIVATE

	$<${IS_WINDOWS}:Advapi32;wsock32;Ws2_32;User32>
	$<${IS_X360}:Xonline>
	$<${IS_OSX}:iconv>

	#steam_api
	tier2
	tier3
	vgui_controls
	$<$<OR:${IS_WINDOWS},${IS_POSIX}>:mathlib>
	$<$<OR:${IS_WINDOWS},${IS_POSIX}>:dmxloader>
)

target_use_steamapi( serverbrowser )
