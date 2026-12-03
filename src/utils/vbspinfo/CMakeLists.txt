#-----------------------------------------------------------------------------
#	vbspinfo
#
#	Project Script
#-----------------------------------------------------------------------------

cmake_minimum_required( VERSION 3.20 FATAL_ERROR )

set( VBSPINFO_SOURCE_FILES )
BEGIN_SRC( VBSPINFO_SOURCE_FILES "Source Files" )
	SRC_GRP(
		SOURCES
		#{
			"${SRCDIR}/utils/common/tools_minidump.cpp"
			"${SRCDIR}/utils/common/bsplib.cpp"
			"${SRCDIR}/utils/common/cmdlib.cpp"
			"${SRCDIR}/public/filesystem_helpers.cpp"
			"${SRCDIR}/public/filesystem_init.cpp"
			"${SRCDIR}/utils/common/filesystem_tools.cpp"
			"${SRCDIR}/public/iscratchpad3d.h"
			"${SRCDIR}/public/lumpfiles.cpp"
			"${SRCDIR}/public/scratchpad3d.cpp"
			"${SRCDIR}/utils/common/scriplib.cpp"
			"vbspinfo.cpp"
			"${SRCDIR}/public/zip_utils.cpp"
			"${SRCDIR}/public/collisionutils.cpp"
		#}
	)
END_SRC( VBSPINFO_SOURCE_FILES "Source Files" )

set( VBSPINFO_HEADER_FILES )
BEGIN_SRC( VBSPINFO_HEADER_FILES "Header Files" )
	SRC_GRP(
		SOURCES
		#{
			"${SRCDIR}/utils/common/bsplib.h"
			"${SRCDIR}/public/tier1/characterset.h"
			"${SRCDIR}/public/tier1/checksum_crc.h"
			"${SRCDIR}/public/filesystem_helpers.h"
			"${SRCDIR}/public/lumpfiles.h"
		#}
	)
END_SRC( VBSPINFO_HEADER_FILES "Header Files" )

set(
	VBSPINFO_EXCLUDE_SOURCE

	"${SRCDIR}/public/tier0/memoverride.cpp"
)

add_object(
	TARGET vbspinfo
	EXECUTABLE LARGEADDRESSAWARE
	PROPERTY_FOLDER "Utils//BSP//Executables"
	EXCLUDE_SOURCE "${VBSPINFO_EXCLUDE_SOURCE}"
	SOURCES ${VBSPINFO_SOURCE_FILES} ${VBSPINFO_HEADER_FILES}
)

target_compile_definitions(
	vbspinfo PRIVATE

	DONT_PROTECT_FILEIO_FUNCTIONS
)

target_include_directories(
	vbspinfo PRIVATE

	"${SRCDIR}/utils/common"
)

target_link_libraries(
	vbspinfo PRIVATE

	odbc32
	odbccp32

	mathlib
	tier2
)
