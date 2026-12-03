#-----------------------------------------------------------------------------
#	modelbrowser
#
#	Project Script
#-----------------------------------------------------------------------------

cmake_minimum_required( VERSION 3.20 FATAL_ERROR )

set( MODELBROWSER_SOURCE_FILES )
BEGIN_SRC( MODELBROWSER_SOURCE_FILES "Source Files" )
	SRC_GRP(
		SOURCES
		#{
			"${SRCDIR}/public/interpolatortypes.cpp"
			"${SRCDIR}/public/interpolatortypes.h"
			"modelbrowser.cpp"
			"${SRCDIR}/public/vgui_controls/vgui_controls.cpp"
			"${SRCDIR}/public/studio.cpp"
			"${SRCDIR}/public/collisionutils.cpp"
		#}
	)
END_SRC( MODELBROWSER_SOURCE_FILES "Source Files" )

set( MODELBROWSER_HEADER_FILES )
BEGIN_SRC( MODELBROWSER_HEADER_FILES "Header Files" )
	SRC_GRP(
		SOURCES
		#{
			"${SRCDIR}/utils/common/cmdlib.h"
			"${SRCDIR}/public/filesystem.h"
			"${SRCDIR}/utils/common/filesystem_tools.h"
			"${SRCDIR}/public/tier1/interface.h"
			#"modelbrowser.h"
		#}
	)
END_SRC( MODELBROWSER_HEADER_FILES "Header Files" )

add_object(
	TARGET modelbrowser
	EXECUTABLE WIN32
	PROPERTY_FOLDER "Utils//MDL//Executables"
	INTSALL_DEST "${GAMEDIR}/bin"
	SOURCES ${MODELBROWSER_SOURCE_FILES} ${MODELBROWSER_HEADER_FILES}
)

target_include_directories(
	modelbrowser PRIVATE

	"${SRCDIR}/utils/common"
)

target_link_libraries(
	modelbrowser PRIVATE

	$<${IS_WINDOWS}:comctl32>
	$<${IS_WINDOWS}:odbc32>
	$<${IS_WINDOWS}:odbccp32>
	$<${IS_WINDOWS}:Rpcrt4>

	appframework
	bonesetup
	dmxloader
	mathlib
	matsys_controls
	tier2
	tier3
	vgui_controls
	videocfg
)
