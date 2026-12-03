#-----------------------------------------------------------------------------
#	dmxconvert
#
#	Project Script
#-----------------------------------------------------------------------------

cmake_minimum_required( VERSION 3.20 FATAL_ERROR )

set( DMXCONVERT_SOURCE_FILES )
BEGIN_SRC( DMXCONVERT_SOURCE_FILES "Source Files" )
	SRC_GRP(
		SOURCES
		#{
			"dmxconvert.cpp"
		#}
	)
END_SRC( DMXCONVERT_SOURCE_FILES "Source Files" )

add_object(
	TARGET dmxconvert
	EXECUTABLE
	PROPERTY_FOLDER "Utils//DMX//Executables"
	INSTALL_DEST "${GAMEDIR}/bin/${PLATFORM_SUBDIR}"
	SOURCES ${DMXCONVERT_SOURCE_FILES}
)

target_link_libraries(
	dmxconvert PRIVATE

	appframework
	datamodel
	dmserializers
	mathlib
	tier2
)
