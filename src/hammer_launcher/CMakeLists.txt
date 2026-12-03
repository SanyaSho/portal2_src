#-----------------------------------------------------------------------------
#	hammer_launcher
#
#	Project Script
#-----------------------------------------------------------------------------

cmake_minimum_required( VERSION 3.20 FATAL_ERROR )

set( HAMMER_LAUNCHER_SOURCE_FILES )
BEGIN_SRC( HAMMER_LAUNCHER_SOURCE_FILES "Source Files" )
	SRC_GRP(
		SOURCES
		#{
			"main.cpp"
		#}
	)
END_SRC( HAMMER_LAUNCHER_SOURCE_FILES "Source Files" )

set( HAMMER_LAUNCHER_RESOURCE_FILES )
BEGIN_SRC( HAMMER_LAUNCHER_RESOURCE_FILES "Resources" )
	SRC_GRP(
		SOURCES
		#{
			"hammer_launcher.rc"
		#}
	)
END_SRC( HAMMER_LAUNCHER_RESOURCE_FILES "Resources" )

set(
	HAMMER_LAUNCHER_EXCLUDE_SOURCE

	"${SRCDIR}/public/tier0/memoverride.cpp"
)

add_object(
	TARGET hammer_launcher
	EXECUTABLE WIN32
	PROPERTY_FOLDER "Hammer//Executables"
	INSTALL_DEST "${GAMEDIR}/bin/${PLATFORM_SUBDIR}"
	INSTALL_OUTNAME "hammer"
	EXCLUDE_SOURCE ${HAMMER_LAUNCHER_EXCLUDE_SOURCE}
	SOURCES ${HAMMER_LAUNCHER_SOURCE_FILES} ${HAMMER_LAUNCHER_RESOURCE_FILES}
)

target_use_exceptions_async( hammer_launcher )

target_link_libraries(
	hammer_launcher PRIVATE

	appframework
	Steam
)
