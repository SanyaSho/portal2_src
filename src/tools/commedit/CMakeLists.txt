#-----------------------------------------------------------------------------
#	commedit
#
#	Project Script
#-----------------------------------------------------------------------------

cmake_minimum_required( VERSION 3.20 FATAL_ERROR )

set( COMMEDIT_SOURCE_FILES )
BEGIN_SRC( COMMEDIT_SOURCE_FILES "Source Files" )
	SRC_GRP(
		SOURCES
		#{
			"commeditdoc.cpp"
			"commedittool.cpp"
			"commentarynodebrowserpanel.cpp"
			"commentarypropertiespanel.cpp"
			"dmecommentarynodeentity.cpp"
			"${SRCDIR}/public/interpolatortypes.cpp"
			"${SRCDIR}/public/registry.cpp"
			"${SRCDIR}/public/vgui_controls/vgui_controls.cpp"
		#}
	)
END_SRC( COMMEDIT_SOURCE_FILES "Source Files" )

set( COMMEDIT_HEADER_FILES )
BEGIN_SRC( COMMEDIT_HEADER_FILES "Header Files" )
	SRC_GRP(
		SOURCES
		#{
			"commeditdoc.h"
			"commedittool.h"
			"commentarynodebrowserpanel.h"
			"commentarypropertiespanel.h"
			"dmecommentarynodeentity.h"
			"${SRCDIR}/public/mathlib/mathlib.h"
		#}
	)
END_SRC( COMMEDIT_HEADER_FILES "Header Files" )

add_object(
	TARGET commedit
	MODULE
	INSTALL_DEST "${GAMEDIR}/bin/tools/${PLATFORM_SUBDIR}"
	SOURCES ${COMMEDIT_SOURCE_FILES} ${COMMEDIT_HEADER_FILES}
)

target_include_directories(
	commedit PRIVATE

	"${SRCDIR}/game/shared"
)

target_compile_definitions(
	commedit PRIVATE

	COMMEDIT_EXPORTS
)

target_link_libraries(
	commedit PRIVATE

	Psapi

	bonesetup
	datamodel
	dmxloader
	dme_controls
	dmserializers
	dmxloader
	mathlib
	matsys_controls
	movieobjects
	tier2
	tier3
	toolutils
	vgui_controls
)
