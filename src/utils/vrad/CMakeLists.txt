#-----------------------------------------------------------------------------
#	vrad_dll
#
#	Project Script
#-----------------------------------------------------------------------------

cmake_minimum_required( VERSION 3.20 FATAL_ERROR )

set( VRAD_DLL_SOURCE_FILES )
BEGIN_SRC( VRAD_DLL_SOURCE_FILES "Source Files" )
	SRC_GRP(
		SOURCES
		#{
			"$<${IS_POSIX}:${SRCDIR}/filesystem/linux_support.cpp>"
			"${SRCDIR}/Public/BSPTreeData.cpp"
			"${SRCDIR}/public/disp_common.cpp"
			"${SRCDIR}/public/disp_powerinfo.cpp"
			"disp_vrad.cpp"
			"imagepacker.cpp"
			"incremental.cpp"
			"leaf_ambient_lighting.cpp"
			"lightmap.cpp"
			"${SRCDIR}/public/loadcmdline.cpp"
			"${SRCDIR}/public/lumpfiles.cpp"
			"macro_texture.cpp"
			"$<${IS_WINDOWS}:${SRCDIR}/utils/common/mpi_stats.cpp>"
			"$<${IS_WINDOWS}:mpivrad.cpp>"
			"$<${IS_WINDOWS}:${SRCDIR}/utils/common/MySqlDatabase.cpp>"
			"${SRCDIR}/utils/common/pacifier.cpp"
			"${SRCDIR}/utils/common/physdll.cpp"
			"radial.cpp"
			"SampleHash.cpp"
			"trace.cpp"
			"${SRCDIR}/utils/common/utilmatlib.cpp"
			"vismat.cpp"
			"$<${IS_WINDOWS}:${SRCDIR}/utils/common/vmpi_tools_shared.cpp>"
			"$<${IS_WINDOWS}:${SRCDIR}/utils/common/vmpi_tools_shared.h>"
			"vrad.cpp"
			"VRAD_DispColl.cpp"
			"VradDetailProps.cpp"
			"VRadDisps.cpp"
			"vraddll.cpp"
			"VRadStaticProps.cpp"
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
			"${SRCDIR}/Public/ChunkFile.cpp"
			"${SRCDIR}/utils/common/cmdlib.cpp"
			"${SRCDIR}/public/DispColl_Common.cpp"
			"${SRCDIR}/utils/common/map_shared.cpp"
			"${SRCDIR}/utils/common/polylib.cpp"
			"${SRCDIR}/utils/common/scriplib.cpp"
			"$<${IS_WINDOWS}:${SRCDIR}/utils/common/threads.cpp>"
			"$<${IS_POSIX}:${SRCDIR}/utils/common/threads_posix.cpp>"
			"$<${IS_WINDOWS}:${SRCDIR}/utils/common/tools_minidump.cpp>"
			"${SRCDIR}/utils/common/tools_minidump.h"
			"${SRCDIR}/utils/common/filesystem_tools.cpp"
		#}
	)

	SRC_GRP(
		SUBGROUP "Public Files"
		SOURCES
		#{
			"${SRCDIR}/Public/CollisionUtils.cpp"
			"${SRCDIR}/public/filesystem_helpers.cpp"
			"${SRCDIR}/public/filesystem_init.cpp"
			"${SRCDIR}/Public/ScratchPad3D.cpp"
			"${SRCDIR}/public/ScratchPadUtils.cpp"
		#}
	)
END_SRC( VRAD_DLL_SOURCE_FILES "Source Files" )

set( VRAD_DLL_HEADER_FILES )
BEGIN_SRC( VRAD_DLL_HEADER_FILES "Header Files" )
	SRC_GRP(
		SOURCES
		#{
			"disp_vrad.h"
			"iincremental.h"
			"imagepacker.h"
			"incremental.h"
			"leaf_ambient_lighting.h"
			"lightmap.h"
			"macro_texture.h"
			"${SRCDIR}/public/map_utils.h" 
			"$<${IS_WINDOWS}:mpivrad.h>"
			"radial.h"
			"${SRCDIR}/public/bitmap/tgawriter.h"
			"vismat.h"
			"vrad.h"
			"VRAD_DispColl.h"
			"vraddetailprops.h"
			"vraddll.h"
		#}
	)

	SRC_GRP(
		SUBGROUP "Common Header Files"
		SOURCES
		#{
			"${SRCDIR}/utils/common/bsplib.h"
			"${SRCDIR}/utils/common/cmdlib.h"
			"${SRCDIR}/utils/common/consolewnd.h"
			"$<${IS_WINDOWS}:${SRCDIR}/utils/vmpi/ichannel.h>"
			"$<${IS_WINDOWS}:${SRCDIR}/utils/vmpi/imysqlwrapper.h>"
			"$<${IS_WINDOWS}:${SRCDIR}/utils/vmpi/iphelpers.h>"
			"$<${IS_WINDOWS}:${SRCDIR}/utils/vmpi/messbuf.h>"
			"$<${IS_WINDOWS}:${SRCDIR}/utils/vmpi/mysql_wrapper.h>"
			"$<${IS_WINDOWS}:${SRCDIR}/utils/vmpi/threadhelpers.h>"
			"$<${IS_WINDOWS}:${SRCDIR}/utils/vmpi/vmpi_defs.h>"
			"$<${IS_WINDOWS}:${SRCDIR}/utils/vmpi/vmpi_dispatch.h>"
			"$<${IS_WINDOWS}:${SRCDIR}/utils/vmpi/vmpi_distribute_work.h>"
			"$<${IS_WINDOWS}:${SRCDIR}/utils/vmpi/vmpi_filesystem.h>"
			"${SRCDIR}/utils/common/ISQLDBReplyTarget.h"
			"${SRCDIR}/utils/common/map_shared.h"
			"${SRCDIR}/utils/common/mpi_stats.h"
			"${SRCDIR}/utils/common/MySqlDatabase.h"
			"${SRCDIR}/utils/common/pacifier.h"
			"${SRCDIR}/utils/common/polylib.h"
			"${SRCDIR}/utils/common/scriplib.h"
			"${SRCDIR}/utils/common/utilmatlib.h"
		#}
	)

	SRC_GRP(
		SUBGROUP "Public Files"
		SOURCES
		#{
			"${SRCDIR}/Public/mathlib/ANORMS.H"
			"${SRCDIR}/public/basehandle.h"
			"${SRCDIR}/Public/tier0/basetypes.h"
			"${SRCDIR}/public/tier1/bitbuf.h"
			"${SRCDIR}/Public/bitvec.h"
			"${SRCDIR}/Public/BSPFILE.H"
			"${SRCDIR}/Public/bspflags.h"
			"${SRCDIR}/Public/BSPTreeData.h"
			"${SRCDIR}/public/builddisp.h"
			"${SRCDIR}/Public/mathlib/bumpvects.h"
			"${SRCDIR}/public/tier1/byteswap.h"
			"${SRCDIR}/public/tier1/characterset.h"
			"${SRCDIR}/public/tier1/checksum_crc.h"
			"${SRCDIR}/public/tier1/checksum_md5.h"
			"${SRCDIR}/Public/ChunkFile.h"
			"${SRCDIR}/Public/cmodel.h"
			"${SRCDIR}/Public/CollisionUtils.h"
			"${SRCDIR}/public/tier0/commonmacros.h"
			"${SRCDIR}/public/mathlib/compressed_vector.h"
			"${SRCDIR}/Public/const.h"
			"${SRCDIR}/Public/coordsize.h"
			"${SRCDIR}/public/tier0/dbg.h"
			"${SRCDIR}/public/disp_common.h"
			"${SRCDIR}/public/disp_powerinfo.h"
			"${SRCDIR}/public/disp_vertindex.h"
			"${SRCDIR}/public/DispColl_Common.h"
			"${SRCDIR}/public/tier0/fasttimer.h"
			"${SRCDIR}/Public/FileSystem.h"
			"${SRCDIR}/public/filesystem_helpers.h"
			"${SRCDIR}/Public/GameBSPFile.h"
			"${SRCDIR}/public/gametrace.h"
			"${SRCDIR}/public/mathlib/halton.h"
			"${SRCDIR}/public/materialsystem/hardwareverts.h"
			"${SRCDIR}/public/appframework/IAppSystem.h"
			"${SRCDIR}/public/tier0/ICommandLine.h"
			"${SRCDIR}/public/ihandleentity.h"
			"${SRCDIR}/public/materialsystem/imaterial.h"
			"${SRCDIR}/public/materialsystem/imaterialsystem.h"
			"${SRCDIR}/public/materialsystem/imaterialvar.h"
			"${SRCDIR}/public/tier1/interface.h"
			"${SRCDIR}/public/iscratchpad3d.h"
			"${SRCDIR}/public/ivraddll.h"
			"${SRCDIR}/public/materialsystem/materialsystem_config.h"
			"${SRCDIR}/Public/mathlib/MATHLIB.H"
			"${SRCDIR}/public/tier0/memdbgon.h"
			"${SRCDIR}/public/optimize.h"
			"${SRCDIR}/Public/phyfile.h"
			"${SRCDIR}/utils/common/physdll.h"
			"${SRCDIR}/public/tier0/platform.h"
			"${SRCDIR}/public/tier0/protected_things.h"
			"${SRCDIR}/public/vstdlib/random.h"
			"${SRCDIR}/Public/ScratchPad3D.h"
			"${SRCDIR}/public/ScratchPadUtils.h"
			"${SRCDIR}/Public/string_t.h"
			"${SRCDIR}/public/tier1/strtools.h"
			"${SRCDIR}/Public/studio.h"
			"${SRCDIR}/public/tier2/tokenreader.h"
			"${SRCDIR}/Public/trace.h"
			"${SRCDIR}/public/tier1/utlbuffer.h"
			"${SRCDIR}/public/tier1/utldict.h"
			"${SRCDIR}/public/tier1/utlhash.h"
			"${SRCDIR}/public/tier1/utllinkedlist.h"
			"${SRCDIR}/public/tier1/utlmemory.h"
			"${SRCDIR}/public/tier1/utlrbtree.h"
			"${SRCDIR}/public/tier1/utlsymbol.h"
			"${SRCDIR}/public/tier1/utlvector.h"
			"${SRCDIR}/Public/vcollide.h"
			"${SRCDIR}/Public/mathlib/vector.h"
			"${SRCDIR}/Public/mathlib/vector2d.h"
			"${SRCDIR}/Public/mathlib/vector4d.h"
			"${SRCDIR}/Public/mathlib/vmatrix.h"
			"$<${IS_WINDOWS}:${SRCDIR}/utils/vmpi/vmpi.h>"
			"${SRCDIR}/Public/vphysics_interface.h"
			"${SRCDIR}/Public/mathlib/vplane.h"
			"${SRCDIR}/public/tier0/vprof.h"
			"${SRCDIR}/public/vstdlib/vstdlib.h"
			"${SRCDIR}/public/vtf/vtf.h"
			"${SRCDIR}/Public/wadtypes.h"
			"${SRCDIR}/Public/worldsize.h"
		#}
	)
END_SRC( VRAD_DLL_HEADER_FILES "Header Files" )

add_object(
	TARGET vrad_dll
	MODULE LARGEADDRESSAWARE
	PROPERTY_FOLDER "Utils//BSP//Shared Libs"
	INSTALL_DEST "${GAMEDIR}/bin/${PLATFORM_SUBDIR}"
	SOURCES ${VRAD_DLL_SOURCE_FILES} ${VRAD_DLL_HEADER_FILES}
)

target_include_directories(
	vrad_dll PRIVATE

	"${SRCDIR}/utils/common"
	"$<${IS_WINDOWS}:${SRCDIR}/utils/vmpi>"
	"$<${IS_WINDOWS}:${SRCDIR}/utils/vmpi/mysql/mysqlpp/include>"
	"$<${IS_WINDOWS}:${SRCDIR}/utils/vmpi/mysql/include>"
)

target_compile_definitions(
	vrad_dll PRIVATE

	PROTECTED_THINGS_DISABLE
	VRAD
	$<${IS_WINDOWS}:MPI>
)

target_link_libraries(
	vrad_dll PRIVATE

	$<${IS_WINDOWS}:ws2_32>

	bitmap
	mathlib
	raytrace
	tier2
	$<${IS_WINDOWS}:vmpi>
	vtf
)
