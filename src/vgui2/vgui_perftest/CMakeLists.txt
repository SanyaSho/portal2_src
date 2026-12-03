#-----------------------------------------------------------------------------
#	vgui_perftest
#
#	Project Script
#-----------------------------------------------------------------------------

cmake_minimum_required( VERSION 3.20 FATAL_ERROR )

set( VGUI_PERFTEST_SOURCE_FILES )
BEGIN_SRC( VGUI_PERFTEST_SOURCE_FILES "Source Files" )
	SRC_GRP(
		SOURCES
		#{
			"amalg_texture_parser.cpp"
			"${SRCDIR}/public/interpolatortypes.cpp"
			"${SRCDIR}/public/interpolatortypes.h"
			"vgui_perftest.cpp"
			"vguimaterial.cpp"
			"${SRCDIR}/public/vgui_controls/vgui_controls.cpp"
			"${SRCDIR}/public/studio.cpp"
			"${SRCDIR}/public/collisionutils.cpp"
			"${SRCDIR}/public/materialobjects/materialobjects.cpp"
			"mksutil.cpp"
		#}
	)
END_SRC( VGUI_PERFTEST_SOURCE_FILES "Source Files" )

set( VGUI_PERFTEST_HEADER_FILES )
BEGIN_SRC( VGUI_PERFTEST_HEADER_FILES "Header Files" )
	SRC_GRP(
		SOURCES
		#{
			"amalg_texture_parser.h"
			"${SRCDIR}/utils/common/cmdlib.h"
			"${SRCDIR}/common/console_logging.h"
			"${SRCDIR}/Public/FileSystem.h"
			#"${SRCDIR}/Public/FileSystem_Tools.h"
			"${SRCDIR}/Public/tier1/interface.h"
			"vguimaterial.h"
			"${SRCDIR}/public/pixelwriter.h"
			"mksutil.h"
			"${SRCDIR}/vgui2/game_controls/GameUISystem.h"
		#}
	)
END_SRC( VGUI_PERFTEST_HEADER_FILES "Header Files" )

add_object(
	TARGET vguiPerfTest
	EXECUTABLE WIN32
	INSTALL_DEST "${GAMEDIR}/bin/${PLATFORM_SUBDIR}"
	SOURCES ${VGUI_PERFTEST_SOURCE_FILES} ${VGUI_PERFTEST_HEADER_FILES}
)

target_link_libraries(
	vguiPerfTest PRIVATE

	comctl32
	odbc32
	odbccp32
	Rpcrt4
	Imm32

	bitmap
	datamodel
	dmserializers
	raytrace
	appframework
	dmxloader
	game_controls
	materialobjects
	mathlib
	matsys_controls
	resourcefile
	tier2
	tier3
	vtf
	vgui_controls
	vgui_surfacelib
	videocfg
)
