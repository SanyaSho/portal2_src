#-----------------------------------------------------------------------------
#	bsppack
#
#	Project Script
#-----------------------------------------------------------------------------

cmake_minimum_required( VERSION 3.20 FATAL_ERROR )

set( BSPPACK_SOURCE_FILES )
BEGIN_SRC( BSPPACK_SOURCE_FILES "Source Files" )
	SRC_GRP(
		SOURCES
		#{
			"${SRCDIR}/utils/common/bsplib.cpp"
			"${SRCDIR}/utils/common/cmdlib.cpp"
			"${SRCDIR}/utils/common/datalinker.cpp"
			"${SRCDIR}/utils/common/scriplib.cpp"
			"${SRCDIR}/utils/common/filesystem_tools.cpp"
			"${SRCDIR}/utils/common/filesystem_tools.h"
			"${SRCDIR}/public/collisionutils.cpp"
			"${SRCDIR}/public/filesystem_helpers.cpp"
			"${SRCDIR}/public/filesystem_helpers.h"
			"${SRCDIR}/public/filesystem_init.cpp"
			"${SRCDIR}/public/lumpfiles.cpp"
			"${SRCDIR}/public/zip_utils.cpp"
			"bsppack.cpp"
			"$<${IS_POSIX}:${SRCDIR}/filesystem/linux_support.cpp>"
		#}
	)
END_SRC( BSPPACK_SOURCE_FILES "Source Files" )

set( BSPPACK_HEADER_FILES )
BEGIN_SRC( BSPPACK_HEADER_FILES "Public Header Files" )
	SRC_GRP(
		SOURCES
		#{
			"${SRCDIR}/public/ibsppack.h"
			"${SRCDIR}/public/bspfile.h"
			"${SRCDIR}/common/lzma/lzma.h"
		#}
	)
END_SRC( BSPPACK_HEADER_FILES "Public Header Files" )

add_object(
	TARGET bsppack
	MODULE
	PROPERTY_FOLDER "Utils//BSP//Shared Libs"
	INSTALL_DEST "${GAMEDIR}/bin/${PLATFORM_SUBDIR}"
	SOURCES ${BSPPACK_SOURCE_FILES} ${BSPPACK_HEADER_FILES}
)

target_compile_definitions(
	bsppack PRIVATE

	BSPPACK_EXPORTS
	$<${IS_WINDOWS}:WIN_ERROR;_USRDLL>
	$<${IS_X360}:WIN_ERROR;_USRDLL;BSP_USE_LESS_MEMORY>
)

target_include_directories(
	bsppack PRIVATE

	"${SRCDIR}/utils/common"
)

target_link_libraries(
	bsppack PRIVATE

	$<${IS_OSX}:iconv>

	mathlib
	tier2
	lzma
	$<${IS_WINDOWS}:${LIBCOMMON}/vc8/libmad.lib>
)
