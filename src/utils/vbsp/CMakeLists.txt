#-----------------------------------------------------------------------------
#	vbsp
#
#	Project Script
#-----------------------------------------------------------------------------

cmake_minimum_required( VERSION 3.20 FATAL_ERROR )

set( VBSP_SOURCE_FILES )
BEGIN_SRC( VBSP_SOURCE_FILES "Source Files" )
	SRC_GRP(
		SOURCES
		#{
			"$<${IS_POSIX}:${SRCDIR}/filesystem/linux_support.cpp>"
			"boundbox.cpp"
			"brushbsp.cpp"
			"${SRCDIR}/public/collisionutils.cpp"
			"csg.cpp"
			"cubemap.cpp"
			"detail.cpp"
			"detailObjects.cpp"
			"${SRCDIR}/public/disp_common.cpp"
			"disp_ivp.cpp"
			"${SRCDIR}/public/disp_powerinfo.cpp"
			"disp_vbsp.cpp"
			"faces.cpp"
			"glfile.cpp"
			"ivp.cpp"
			"leakfile.cpp"
			"${SRCDIR}/public/loadcmdline.cpp"
			"${SRCDIR}/public/lumpfiles.cpp"
			"map.cpp"
			"manifest.cpp"
			"materialpatch.cpp"
			"materialsub.cpp"
			"${SRCDIR}/utils/common/mstristrip.cpp"
			"nodraw.cpp"
			"normals.cpp"
			"overlay.cpp"
			"${SRCDIR}/utils/common/physdll.cpp"
			"portals.cpp"
			"prtfile.cpp"
			"$<${IS_WINDOWS}:${SRCDIR}/public/ScratchPad3D.cpp>"
			"$<${IS_WINDOWS}:${SRCDIR}/utils/common/scratchpad_helpers.cpp>"
			"StaticProp.cpp"
			"textures.cpp"
			"tree.cpp"
			"${SRCDIR}/utils/common/utilmatlib.cpp"
			"vbsp.cpp"
			"worldvertextransitionfixup.cpp"
			"writebsp.cpp"
			"${SRCDIR}/public/zip_utils.cpp"

			"notes.txt"
		#}
	)

	SRC_GRP(
		SUBGROUP "Common Files"
		SOURCES
		#{
			"${SRCDIR}/utils/common/bsplib.cpp"
			"${SRCDIR}/public/builddisp.cpp"
			"${SRCDIR}/public/ChunkFile.cpp"
			"${SRCDIR}/utils/common/cmdlib.cpp"
			"${SRCDIR}/public/filesystem_helpers.cpp"
			"${SRCDIR}/public/filesystem_init.cpp"
			"${SRCDIR}/utils/common/filesystem_tools.cpp"
			"${SRCDIR}/utils/common/map_shared.cpp"
			"${SRCDIR}/utils/common/pacifier.cpp"
			"${SRCDIR}/utils/common/polylib.cpp"
			"${SRCDIR}/utils/common/scriplib.cpp"
			"$<${IS_WINDOWS}:${SRCDIR}/utils/common/threads.cpp>"
			"$<${IS_POSIX}:${SRCDIR}/utils/common/threads_posix.cpp>"
			"$<${IS_WINDOWS}:${SRCDIR}/utils/common/tools_minidump.cpp>"
			"$<${IS_WINDOWS}:${SRCDIR}/utils/common/tools_minidump.h>"
			"${SRCDIR}/common/vmfentitysupport.cpp"
			"${SRCDIR}/common/vmfmeshdatasupport.cpp"
		#}
	)
END_SRC( VBSP_SOURCE_FILES "Source Files" )

set( VBSP_HEADER_FILES )
BEGIN_SRC( VBSP_HEADER_FILES "Header Files" )
	SRC_GRP(
		SOURCES
		#{
			"boundbox.h"
			"csg.h"
			"detail.h"
			"${SRCDIR}/public/disp_powerinfo.h"
			"disp_vbsp.h"
			"${SRCDIR}/public/disp_vertindex.h"
			"faces.h"
			"map.h"
			"manifest.h"
			"materialpatch.h"
			"materialsub.h"
			"${SRCDIR}/utils/common/scratchpad_helpers.h"
			"vbsp.h"
			"worldvertextransitionfixup.h"
			"writebsp.h"
		#}
	)

	SRC_GRP(
		SUBGROUP "Common header files"
		SOURCES
		#{
			"${SRCDIR}/utils/common/bsplib.h"
			"${SRCDIR}/public/builddisp.h"
			"${SRCDIR}/public/chunkfile.h"
			"${SRCDIR}/utils/common/cmdlib.h"
			"disp_ivp.h"
			"${SRCDIR}/public/filesystem.h"
			"${SRCDIR}/public/filesystem_helpers.h"
			"${SRCDIR}/utils/common/filesystem_tools.h"
			"${SRCDIR}/public/gamebspfile.h"
			"${SRCDIR}/utils/common/instancing_helper.h"
			"${SRCDIR}/public/tier1/interface.h"
			"ivp.h"
			"${SRCDIR}/utils/common/map_shared.h"
			"${SRCDIR}/utils/common/pacifier.h"
			"${SRCDIR}/utils/common/polylib.h"
			"${SRCDIR}/public/tier2/tokenreader.h"
			"${SRCDIR}/utils/common/utilmatlib.h"
			"${SRCDIR}/utils/vmpi/vmpi.h"
		#}
	)
END_SRC( VBSP_HEADER_FILES "Header Files" )

BEGIN_SRC( VBSP_HEADER_FILES "Public Header Files" )
	SRC_GRP(
		SOURCES
		#{
			"${SRCDIR}/public/arraystack.h"
			"${SRCDIR}/public/tier0/basetypes.h"
			"${SRCDIR}/public/BSPFILE.H"
			"${SRCDIR}/public/bspflags.h"
			"${SRCDIR}/public/BSPTreeData.h"
			"${SRCDIR}/public/mathlib/bumpvects.h"
			"${SRCDIR}/public/tier1/byteswap.h"
			"${SRCDIR}/public/cmodel.h"
			"${SRCDIR}/public/CollisionUtils.h"
			"${SRCDIR}/public/tier0/commonmacros.h"
			"${SRCDIR}/public/tier0/dbg.h"
			"${SRCDIR}/public/disp_common.h"
			"${SRCDIR}/public/IScratchPad3D.h"
			"${SRCDIR}/Common/lzma/lzma.h"
			"${SRCDIR}/public/mathlib/MATHLIB.H"
			"${SRCDIR}/utils/common/mstristrip.h"
			"${SRCDIR}/public/nmatrix.h"
			"${SRCDIR}/public/NTree.h"
			"${SRCDIR}/public/nvector.h"
			"${SRCDIR}/public/phyfile.h"
			"${SRCDIR}/utils/common/physdll.h"
			"${SRCDIR}/utils/common/qfiles.h"
			"${SRCDIR}/public/ScratchPad3D.h"
			"${SRCDIR}/utils/common/scriplib.h"
			"${SRCDIR}/public/studio.h"
			"$<${IS_WINDOWS}:${SRCDIR}/utils/common/threads.h>"
			"${SRCDIR}/public/tier1/utlbuffer.h"
			"${SRCDIR}/public/tier1/utllinkedlist.h"
			"${SRCDIR}/public/tier1/utlmemory.h"
			"${SRCDIR}/public/tier1/utlrbtree.h"
			"${SRCDIR}/public/tier1/utlsymbol.h"
			"${SRCDIR}/public/tier1/utlvector.h"
			"${SRCDIR}/public/vcollide.h"
			"${SRCDIR}/public/mathlib/vector.h"
			"${SRCDIR}/public/mathlib/vector2d.h"
			"${SRCDIR}/public/mathlib/vector4d.h"
			"${SRCDIR}/public/mathlib/vmatrix.h"
			"${SRCDIR}/public/vphysics_interface.h"
			"${SRCDIR}/public/mathlib/vplane.h"
			"${SRCDIR}/public/wadtypes.h"
			"${SRCDIR}/public/worldsize.h"
		#}
	)
END_SRC( VBSP_HEADER_FILES "Public Header Files" )

add_object(
	TARGET vbsp
	EXECUTABLE LARGEADDRESSAWARE
	PROPERTY_FOLDER "Utils//BSP//Executables"
	INSTALL_DEST "${GAMEDIR}/bin/${PLATFORM_SUBDIR}"
	SOURCES ${VBSP_SOURCE_FILES} ${VBSP_HEADER_FILES}
)

target_include_directories(
	vbsp PRIVATE

	"${SRCDIR}/utils/common"
	"${SRCDIR}/utils/vmpi"
)

target_compile_definitions(
	vbsp PRIVATE

	MACRO_MATHLIB
	PROTECTED_THINGS_DISABLE
)

target_link_libraries(
	vbsp PRIVATE

	$<${IS_WINDOWS}:ws2_32;odbc32;odbccp32;winmm>

	bitmap
	fgdlib
	mathlib
	tier2
	vtf
	$<${IS_WINDOWS}:lzma>
	$<${IS_WINDOWS}:${LIBCOMMON}/vc8/libmad.lib>
)
