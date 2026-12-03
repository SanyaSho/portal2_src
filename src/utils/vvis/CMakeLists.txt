#-----------------------------------------------------------------------------
#	vvis_dll
#
#	Project Script
#-----------------------------------------------------------------------------

cmake_minimum_required( VERSION 3.20 FATAL_ERROR )

set( VVIS_DLL_SOURCE_FILES )
BEGIN_SRC( VVIS_DLL_SOURCE_FILES "Source Files" )
	SRC_GRP(
		SOURCES
		#{
			"$<${IS_POSIX}:${SRCDIR}/filesystem/linux_support.cpp>"
			"${SRCDIR}/utils/common/bsplib.cpp"
			"${SRCDIR}/utils/common/cmdlib.cpp"
			"${SRCDIR}/public/collisionutils.cpp"
			"${SRCDIR}/public/filesystem_init.cpp"
			"${SRCDIR}/utils/common/filesystem_tools.cpp"
			"${SRCDIR}/public/filesystem_helpers.cpp"
			"flow.cpp"
			"${SRCDIR}/public/loadcmdline.cpp"
			"${SRCDIR}/public/lumpfiles.cpp"
			"$<${IS_WINDOWS}:${SRCDIR}/utils/common/mpi_stats.cpp>"
			"$<${IS_WINDOWS}:mpivis.cpp>"
			"$<${IS_WINDOWS}:${SRCDIR}/utils/common/MySqlDatabase.cpp>"
			"$<${IS_WINDOWS}:${SRCDIR}/utils/common/pacifier.cpp>"
			"$<${IS_WINDOWS}:${SRCDIR}/public/scratchpad3d.cpp>"
			"$<${IS_WINDOWS}:${SRCDIR}/utils/common/scratchpad_helpers.cpp>"
			"$<${IS_WINDOWS}:${SRCDIR}/utils/common/scriplib.cpp>"
			"$<${IS_WINDOWS}:${SRCDIR}/utils/common/threads.cpp>"
			"$<${IS_POSIX}:${SRCDIR}/utils/common/threads_posix.cpp>"
			"$<${IS_WINDOWS}:${SRCDIR}/utils/common/tools_minidump.cpp>"
			"$<${IS_WINDOWS}:${SRCDIR}/utils/common/tools_minidump.h>"
			"$<${IS_WINDOWS}:${SRCDIR}/utils/common/vmpi_tools_shared.cpp>"
			"vvis.cpp"
			"WaterDist.cpp"
			"${SRCDIR}/public/zip_utils.cpp"
		#}
	)
END_SRC( VVIS_DLL_SOURCE_FILES "Source Files" )

set( VVIS_DLL_HEADER_FILES )
BEGIN_SRC( VVIS_DLL_HEADER_FILES "Header Files" )
	SRC_GRP(
		SOURCES
		#{
			"${SRCDIR}/Public/tier0/basetypes.h"
			"${SRCDIR}/Public/BSPFILE.H"
			"${SRCDIR}/Public/bspflags.h"
			"${SRCDIR}/utils/common/bsplib.h"
			"${SRCDIR}/Public/BSPTreeData.h"
			"${SRCDIR}/Public/mathlib/bumpvects.h"
			"${SRCDIR}/public/tier1/byteswap.h"
			"${SRCDIR}/public/tier1/checksum_crc.h"
			"${SRCDIR}/public/tier1/checksum_md5.h"
			"${SRCDIR}/utils/common/cmdlib.h"
			"${SRCDIR}/Public/cmodel.h"
			"${SRCDIR}/public/tier0/commonmacros.h"
			"${SRCDIR}/Public/GameBSPFile.h"
			"${SRCDIR}/utils/common/ISQLDBReplyTarget.h"
			"${SRCDIR}/Public/mathlib/MATHLIB.H"
			"mpivis.h"
			"${SRCDIR}/utils/common/MySqlDatabase.h"
			"${SRCDIR}/utils/common/pacifier.h"
			"${SRCDIR}/utils/common/scriplib.h"
			"${SRCDIR}/public/tier1/strtools.h"
			"${SRCDIR}/utils/common/threads.h"
			"${SRCDIR}/public/tier1/utlbuffer.h"
			"${SRCDIR}/public/tier1/utllinkedlist.h"
			"${SRCDIR}/public/tier1/utlmemory.h"
			"${SRCDIR}/public/tier1/utlrbtree.h"
			"${SRCDIR}/public/tier1/utlsymbol.h"
			"${SRCDIR}/public/tier1/utlvector.h"
			"${SRCDIR}/Public/vcollide.h"
			"${SRCDIR}/Public/mathlib/vector.h"
			"${SRCDIR}/Public/mathlib/vector2d.h"
			"vis.h"
			"${SRCDIR}/utils/vmpi/vmpi_distribute_work.h"
			"${SRCDIR}/utils/common/vmpi_tools_shared.h"
			"${SRCDIR}/public/vstdlib/vstdlib.h"
			"${SRCDIR}/Public/wadtypes.h"
		#}
	)
END_SRC( VVIS_DLL_HEADER_FILES "Header Files" )

set(
	VVIS_DLL_EXCLUDE_SOURCE

	"${SRCDIR}/public/tier0/memoverride.cpp"
	"${SRCDIR}/public/tier0/crtoverride.cpp"
)

add_object(
	TARGET vvis_dll
	MODULE LARGEADDRESSAWARE
	PROPERTY_FOLDER "Utils//BSP//Shared Libs"
	INSTALL_DEST "${GAMEDIR}/bin/${PLATFORM_SUBDIR}"
	EXCLUDE_SOURCE "${VVIS_DLL_EXCLUDE_SOURCE}"
	SOURCES ${VVIS_DLL_SOURCE_FILES} ${VVIS_DLL_HEADER_FILES}
)

target_include_directories(
	vvis_dll PRIVATE

	"${SRCDIR}/utils/common"
	"${SRCDIR}/utils/vmpi"
	"${SRCDIR}/utils/vmpi/mysql/include"
)

target_compile_definitions(
	vvis_dll PRIVATE

	PROTECTED_THINGS_DISABLE
	$<${IS_WINDOWS}:MPI>
)

target_link_libraries(
	vvis_dll PRIVATE

	$<${IS_WINDOWS}:odbc32;odbccp32;ws2_32>

	mathlib
	tier2
	$<${IS_WINDOWS}:vmpi>
)
