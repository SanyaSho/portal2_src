#-----------------------------------------------------------------------------
#	vmpi_transfer
#
#	Project Script
#-----------------------------------------------------------------------------

cmake_minimum_required( VERSION 3.20 FATAL_ERROR )

set( VMPI_TRANSFER_SOURCE_FILES )
BEGIN_SRC( VMPI_TRANSFER_SOURCE_FILES "Source Files" )
	SRC_GRP(
		SOURCES
		#{
			"${SRCDIR}/utils/common/vmpi_tools_shared.cpp"
			"${SRCDIR}/utils/common/vmpi_tools_shared.h"
			"vmpi_transfer.cpp"
		#}
	)

	SRC_GRP(
		SUBGROUP "Common Files"
		SOURCES
		#{
			"${SRCDIR}/utils/common/threads.cpp"
			"${SRCDIR}/utils/common/pacifier.cpp"
			"${SRCDIR}/utils/common/cmdlib.cpp"
			"${SRCDIR}/utils/common/tools_minidump.cpp"
			"${SRCDIR}/utils/common/tools_minidump.h"
		#}
	)

	SRC_GRP(
		SUBGROUP "Public Files"
		SOURCES
		#{
			"${SRCDIR}/public/filesystem_helpers.cpp"
		#}
	)
END_SRC( VMPI_TRANSFER_SOURCE_FILES "Source Files" )

set( VMPI_TRANSFER_HEADER_FILES )
BEGIN_SRC( VMPI_TRANSFER_HEADER_FILES "Header Files" )
	SRC_GRP(
		SOURCES
		#{
			"vmpi_transfer.h"
		#}
	)

	SRC_GRP(
		SUBGROUP "Common Header Files"
		SOURCES
		#{
			"${SRCDIR}/utils/common/cmdlib.h"
			"${SRCDIR}/utils/vmpi/iphelpers.h"
			"${SRCDIR}/utils/vmpi/messbuf.h"
			"${SRCDIR}/utils/vmpi/mysql_wrapper.h"
			"${SRCDIR}/utils/vmpi/threadhelpers.h"
			"${SRCDIR}/utils/vmpi/vmpi_defs.h"
			"${SRCDIR}/utils/vmpi/vmpi_dispatch.h"
			"${SRCDIR}/utils/vmpi/vmpi_distribute_work.h"
			"${SRCDIR}/utils/vmpi/vmpi_filesystem.h"
		#}
	)

	SRC_GRP(
		SUBGROUP "Public Header Files"
		SOURCES
		#{
			#"${SRCDIR}/Public/mathlib/amd3dx.h"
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
			"${SRCDIR}/Public/tier0/commonmacros.h"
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
			"${SRCDIR}/public/tier0/platform.h"
			"${SRCDIR}/public/tier0/protected_things.h"
			"${SRCDIR}/public/vstdlib/random.h"
			#"${SRCDIR}/Public/s3_intrf.h"
			"${SRCDIR}/Public/ScratchPad3D.h"
			"${SRCDIR}/public/ScratchPadUtils.h"
			"${SRCDIR}/Public/string_t.h"
			"${SRCDIR}/public/tier1/strtools.h"
			"${SRCDIR}/Public/studio.h"
			#"${SRCDIR}/public/terrainmod.h"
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
			"${SRCDIR}/Public/vphysics_interface.h"
			"${SRCDIR}/Public/mathlib/vplane.h"
			"${SRCDIR}/public/tier0/vprof.h"
			"${SRCDIR}/public/vstdlib/vstdlib.h"
			"${SRCDIR}/public/vtf/vtf.h"
			"${SRCDIR}/Public/wadtypes.h"
			"${SRCDIR}/Public/worldsize.h"
			"${SRCDIR}/utils/vmpi/vmpi.h"
		#}
	)
END_SRC( VMPI_TRANSFER_HEADER_FILES "Header Files" )

set(
	VMPI_TRANSFER_EXCLUDE_SOURCE
	"${SRCDIR}/public/tier0/memoverride.cpp"
)

add_object(
	TARGET vmpi_transfer
	EXECUTABLE
	PROPERTY_FOLDER "Utils//VMPI//Executables"
	INSTALL_DEST "${GAMEDIR}/bin/${PLATFORM_SUBDIR}"
	EXCLUDE_SOURCE "${VMPI_TRANSFER_EXCLUDE_SOURCE}"
	SOURCES ${VMPI_TRANSFER_SOURCE_FILES} ${VMPI_TRANSFER_HEADER_FILES}
)

target_include_directories(
	vmpi_transfer PRIVATE

	"${SRCDIR}/utils/common"
	"${SRCDIR}/utils/vmpi"
)

target_compile_definitions(
	vmpi_transfer PRIVATE

	MPI
	PROTECTED_THINGS_DISABLE
)

target_link_libraries(
	vmpi_transfer PRIVATE

	ws2_32

	tier2
	vmpi
)
