#-----------------------------------------------------------------------------
#	vbsp2lib
#
#	Project Script
#-----------------------------------------------------------------------------

cmake_minimum_required( VERSION 3.20 FATAL_ERROR )

set( VBSP2LIB_SOURCE_FILES )
BEGIN_SRC( VBSP2LIB_SOURCE_FILES "Source Files" )
	SRC_GRP(
		SOURCES
		#{
			"bsp2gl.cpp"
			"lightmaptransfer.cpp"
			"physicsbuild.cpp"
			"serializesimplebspfile.cpp"
			"simplebspfile.cpp"
			"simplemapfile.cpp"
			"vbspmathutil.cpp"
		#}
	)

	SRC_GRP(
		SUBGROUP "Common Files"
		SOURCES
		#{
			"${SRCDIR}/public/builddisp.cpp"
			"${SRCDIR}/public/chunkfile.cpp"
			"${SRCDIR}/public/collisionutils.cpp"
			"${SRCDIR}/public/disp_common.cpp"
			"${SRCDIR}/public/disp_powerinfo.cpp"
			"${SRCDIR}/utils/common/physdll.cpp"
			"${SRCDIR}/utils/common/utilmatlib.cpp"
		#}
	)
END_SRC( VBSP2LIB_SOURCE_FILES "Source Files" )

set( VBSP2LIB_HEADER_FILES )
BEGIN_SRC( VBSP2LIB_HEADER_FILES "Header Files" )
	SRC_GRP(
		SOURCES
		#{
			"physicsbuild.h"
		#}
	)

	SRC_GRP(
		SUBGROUP "Common Header Files"
		SOURCES
		#{
			"${SRCDIR}/public/builddisp.h"
			"${SRCDIR}/public/chunkfile.h"
			"${SRCDIR}/public/disp_tesselate.h"
			"${SRCDIR}/utils/common/cmdlib.h"
			"${SRCDIR}/public/filesystem_helpers.h"
			"${SRCDIR}/utils/common/filesystem_tools.h"
			"${SRCDIR}/utils/common/instancing_helper.h"
			"${SRCDIR}/utils/common/tools_minidump.h"
			"${SRCDIR}/utils/common/utilmatlib.h"
		#}
	)

	SRC_GRP(
		SUBGROUP "Public Header Files"
		SOURCES
		#{
			"${SRCDIR}/public/vbsp2lib/lightmaptransfer.h"
			"${SRCDIR}/public/vbsp2lib/serializesimplebspfile.h"
			"${SRCDIR}/public/vbsp2lib/simplebspfile.h"
			"${SRCDIR}/public/vbsp2lib/simplemapfile.h"
			"${SRCDIR}/public/vbsp2lib/vbspmathutil.h"
		#}
	)
END_SRC( VBSP2LIB_HEADER_FILES "Header Files" )

add_object(
	TARGET vbsp2lib
	STATIC
	SOURCES ${VBSP2LIB_SOURCE_FILES} ${VBSP2LIB_HEADER_FILES}
)

target_include_directories(
	vbsp2lib PRIVATE

	"${SRCDIR}/utils/common"
	"${SRCDIR}/public/vbsp2lib"
)

target_compile_definitions(
	vbsp2lib PRIVATE

	MACRO_MATHLIB
	PROTECTED_THINGS_DISABLE
)
