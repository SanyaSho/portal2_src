#-----------------------------------------------------------------------------
#	shadercompile_launcher
#
#	Project Script
#-----------------------------------------------------------------------------

cmake_minimum_required( VERSION 3.20 FATAL_ERROR )

set( SHADERCOMPILE_LAUNCHER_SOURCE_FILES )
BEGIN_SRC( SHADERCOMPILE_LAUNCHER_SOURCE_FILES "Source Files" )
	SRC_GRP(
		SOURCES
		#{
			"shadercompile_launcher.cpp"
		#}
	)
END_SRC( SHADERCOMPILE_LAUNCHER_SOURCE_FILES "Source Files" )

set(
	SHADERCOMPILE_LAUNCHER_EXCLUDE_SOURCE

	"${SRCDIR}/public/tier0/memoverride.cpp"
)

add_object(
	TARGET shadercompile_launcher
	EXECUTABLE
	PROPERTY_FOLDER "Utils//Shaders//Executables"
	INSTALL_DEST "${GAMEDIR}/bin/${PLATFORM_SUBDIR}"
	INSTALL_OUTNAME "shadercompile"
	EXCLUDE_SOURCE ${SHADERCOMPILE_LAUNCHER_EXCLUDE_SOURCE}
	SOURCES ${SHADERCOMPILE_LAUNCHER_SOURCE_FILES}
)
