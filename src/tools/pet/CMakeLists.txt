#-----------------------------------------------------------------------------
#	pet
#
#	Project Script
#-----------------------------------------------------------------------------

cmake_minimum_required( VERSION 3.20 FATAL_ERROR )

set( PET_SOURCE_FILES )
BEGIN_SRC( PET_SOURCE_FILES "Source Files" )
	SRC_GRP(
		SOURCES
		#{
			"${SRCDIR}/public/interpolatortypes.cpp"
			"particlesystemdefinitionbrowser.cpp"
			"particlesystempropertiescontainer.cpp"
			"petdoc.cpp"
			"pettool.cpp"
			"${SRCDIR}/public/registry.cpp"
			"${SRCDIR}/public/vgui_controls/vgui_controls.cpp"
		#}
	)
END_SRC( PET_SOURCE_FILES "Source Files" )

set( PET_HEADER_FILES )
BEGIN_SRC( PET_HEADER_FILES "Header Files" )
	SRC_GRP(
		SOURCES
		#{
			"${SRCDIR}/public/mathlib/mathlib.h"
			"particlesystemdefinitionbrowser.h"
			"particlesystempropertiescontainer.h"
			"petdoc.h"
			"pettool.h"
		#}
	)
END_SRC( PET_HEADER_FILES "Header Files" )

add_object(
	TARGET pet
	MODULE
	INSTALL_DEST "${GAMEDIR}/bin/tools/${PLATFORM_SUBDIR}"
	SOURCES ${PET_SOURCE_FILES} ${PET_HEADER_FILES}
)

target_include_directories(
	pet PRIVATE

	"${SRCDIR}/game/shared"
)

target_compile_definitions(
	pet PRIVATE

	PET_EXPORTS
)

target_link_libraries(
	pet PRIVATE

	Psapi

	bonesetup
	datamodel
	dme_controls
	dmserializers
	dmxloader
	mathlib
	matsys_controls
	movieobjects
	blobulator
	particles
	tier2
	tier3
	toolutils
	vgui_controls
)
