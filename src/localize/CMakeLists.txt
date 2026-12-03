#-----------------------------------------------------------------------------
#	localize
#
#	Project Script
#-----------------------------------------------------------------------------

cmake_minimum_required( VERSION 3.20 FATAL_ERROR )

set( LOCALIZE_SOURCE_FILES )
BEGIN_SRC( LOCALIZE_SOURCE_FILES "Source Files" )
	SRC_GRP(
		SOURCES
		#{
			"localize.cpp"
			"${SRCDIR}/public/registry.cpp"
			"${SRCDIR}/public/UnicodeFileHelpers.cpp"
		#}
	)
END_SRC( LOCALIZE_SOURCE_FILES "Source Files" )

set( LOCALIZE_HEADER_FILES )
BEGIN_SRC( LOCALIZE_HEADER_FILES "Public Header Files" )
	SRC_GRP(
		SOURCES
		#{
			"${SRCDIR}/public/localize/ilocalize.h"
		#}
	)
END_SRC( LOCALIZE_HEADER_FILES "Public Header Files" )

add_object(
	TARGET localize
	MODULE
	INSTALL_DEST "${GAMEDIR}/bin/${PLATFORM_SUBDIR}"
	SOURCES ${LOCALIZE_SOURCE_FILES} ${LOCALIZE_HEADER_FILES}
)

target_link_libraries(
	localize PRIVATE

	$<${IS_OSX}:iconv>

	tier2
	#$ImplibExternal	steam_api							[ ( $WIN32 || $POSIX || $PS3 ) && !$NO_STEAM ]
	#$ImplibExternal	steam_api64							[ $WIN64 && !$NO_STEAM ]
)

target_use_steamapi( localize )
