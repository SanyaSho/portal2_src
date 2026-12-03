#-----------------------------------------------------------------------------
#	dedicated_main
#
#	Project Script
#-----------------------------------------------------------------------------

cmake_minimum_required( VERSION 3.20 FATAL_ERROR )

set( OUTBINNAME "srcds" )

set( DEDICATED_MAIN_SOURCE_FILES )
BEGIN_SRC( DEDICATED_MAIN_SOURCE_FILES "Source Files" )
	SRC_GRP(
		SOURCES
		#{
			"main.cpp"
			"${SRCDIR}/common/SteamAppStartup.cpp"
			"${SRCDIR}/common/SteamAppStartup.h"
		#}
	)
END_SRC( DEDICATED_MAIN_SOURCE_FILES "Source Files" )

set( DEDICATED_MAIN_RESOURCE_FILES )
BEGIN_SRC( DEDICATED_MAIN_RESOURCE_FILES "Resources" )
	SRC_GRP(
		SOURCES
		#{
			"${SRCDIR}/launcher/res/launcher.ico"
			"dedicated_main.rc"
		#}
	)
END_SRC( DEDICATED_MAIN_RESOURCE_FILES "Resources" )

set(
	DEDICATED_MAIN_EXCLUDE_SOURCE

	"${SRCDIR}/public/tier0/memoverride.cpp"
	"${SRCDIR}/public/tier0/crtoverride.cpp"
)

set(
	DEDICATED_MAIN_EXCLUDE_LIB

	tier0
	tier1
	vstdlib
	interfaces
)

add_object(
	TARGET dedicated_main
	EXECUTABLE WIN32 LARGEADDRESSAWARE
	INSTALL_OUTNAME "${OUTBINNAME}"
	INSTALL_DEST "${GAMEDIR}"
	EXCLUDE_SOURCE ${DEDICATED_MAIN_EXCLUDE_SOURCE}
	EXCLUDE_LIB ${DEDICATED_MAIN_EXCLUDE_LIB}
	SOURCES ${DEDICATED_MAIN_SOURCE_FILES} ${DEDICATED_MAIN_RESOURCE_FILES}
)

target_link_libraries(
	dedicated_main PRIVATE

	$<${IS_WINDOWS}:Advapi32>
)
