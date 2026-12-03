#-----------------------------------------------------------------------------
#	shadercompile_dll
#
#	Project Script
#-----------------------------------------------------------------------------

cmake_minimum_required( VERSION 3.20 FATAL_ERROR )

set( SHADERCOMPILE_DLL_SOURCE_FILES )
BEGIN_SRC( SHADERCOMPILE_DLL_SOURCE_FILES "Source Files" )
	SRC_GRP(
		SOURCES
		#{
			"${SRCDIR}/utils/common/cmdlib.cpp"
			"cmdsink.cpp"
			"d3dxfxc.cpp"
			"${SRCDIR}/public/filesystem_helpers.cpp"
			"${SRCDIR}/utils/common/pacifier.cpp"
			"shadercompile.cpp"
			"shadercompile_ps3_helpers.cpp"
			"subprocess.cpp"
			"cfgprocessor.cpp"
			"${SRCDIR}/utils/common/threads.cpp"
			"${SRCDIR}/utils/common/vmpi_tools_shared.cpp"
			"${SRCDIR}/utils/common/tools_minidump.cpp"
		#}
	)
END_SRC( SHADERCOMPILE_DLL_SOURCE_FILES "Source Files" )

set( SHADERCOMPILE_DLL_HEADER_FILES )
BEGIN_SRC( SHADERCOMPILE_DLL_HEADER_FILES "Header Files" )
	SRC_GRP(
		SOURCES
		#{
			"cmdsink.h"
			"d3dxfxc.h"
			"${SRCDIR}/public/ishadercompiledll.h"
			"shadercompile.h"
			"shadercompile_ps3_helpers.h"
			"utlnodehash.h"
			"cfgprocessor.h"
			"${SRCDIR}/public/tier1/UtlStringMap.h"
			"${SRCDIR}/common/dx_proxy/dx_proxy.h"
			"${SRCDIR}/common/dx_proxy/scecgc_proxy.h"
		#}
	)
END_SRC( SHADERCOMPILE_DLL_HEADER_FILES "Header Files" )

add_object(
	TARGET shadercompile_dll
	MODULE
	PROPERTY_FOLDER "Utils//Shaders//Shared Libs"
	INSTALL_DEST "${GAMEDIR}/bin/${PLATFORM_SUBDIR}"
	SOURCES ${SHADERCOMPILE_DLL_SOURCE_FILES} ${SHADERCOMPILE_DLL_HEADER_FILES}
)

target_include_directories(
	shadercompile_dll PRIVATE

	"${SRCDIR}/utils/common"
	"${SRCDIR}/utils/vmpi"
	"${SRCDIR}/dx9sdk/Include"
)

target_compile_definitions(
	shadercompile_dll PRIVATE

	SHADERCOMPILE_EXPORTS
	MPI
)

target_link_libraries(
	shadercompile_dll PRIVATE

	ws2_32
	odbc32
	odbccp32

	tier2
	vmpi
	lzma
)
