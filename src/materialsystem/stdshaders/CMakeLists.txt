#-----------------------------------------------------------------------------
#	stdshader_dbg / stdshader_dx9
#
#	Project Script
#-----------------------------------------------------------------------------

cmake_minimum_required( VERSION 3.20 FATAL_ERROR )

include( "${SRCDIR}/cmake/misc/parse_shaders.cmake" )


##
## stdshader_dbg
##

set( STDSHADER_DBG_EXCLUDE_SOURCE "" )

set( STDSHADER_DBG_SOURCE_FILES )
BEGIN_SRC( STDSHADER_DBG_SOURCE_FILES "Source Files" )
	SRC_GRP(
		SOURCES
		#{
			"BaseVSShader.cpp"
			"debugdepth.cpp"
			"DebugDrawEnvmapMask.cpp"
			"debugluxel.cpp"
			"debugnormalmap.cpp"
			"debugtangentspace.cpp"
			"fillrate.cpp"
		#}
	)

	if( ${IS_WINDOWS} )
		SRC_GRP(
			SUBGROUP "Remove me when VAC2 is out"
			SOURCES
			#{
				"${SRCDIR}/materialsystem/shader_dll_verify.cpp"
				"${SRCDIR}/materialsystem/shader_dll_verify.h"
			#}
		)
	endif()
END_SRC( STDSHADER_DBG_SOURCE_FILES "Source Files" )

if( ${IS_X360} )
set( STDSHADER_DBG_EXCLUDE_SOURCE "xbox/xbox.def" )

BEGIN_SRC( STDSHADER_DBG_SOURCE_FILES "Xbox" )
	SRC_GRP(
		SOURCES
		#{
			"xbox/xbox_dbg.def"
		#}
	)
END_SRC( STDSHADER_DBG_SOURCE_FILES "Xbox" )
endif()

set( STDSHADER_DBG_HEADER_FILES )
BEGIN_SRC( STDSHADER_DBG_HEADER_FILES "Header Files" )
	SRC_GRP(
		SOURCES
		#{
			"BaseVSShader.h"
		#}
	)
END_SRC( STDSHADER_DBG_HEADER_FILES "Header Files" )

add_object(
	TARGET stdshader_dbg
	MODULE
	INSTALL_DEST "${GAMEDIR}/bin/${PLATFORM_SUBDIR}"
	EXCLUDE_SOURCE ${STDSHADER_DBG_EXCLUDE_SOURCE}
	SOURCES ${STDSHADER_DBG_SOURCE_FILES} ${STDSHADER_DBG_HEADER_FILES}
)

target_include_directories(
	stdshader_dbg PRIVATE

	"${SRCDIR}/materialsystem"

	"$<$<OR:${IS_WINDOWS},${IS_POSIX}>:${CMAKE_CURRENT_LIST_DIR}/fxctmp9>"
	"$<$<OR:${IS_WINDOWS},${IS_POSIX}>:${CMAKE_CURRENT_LIST_DIR}/vshtmp9>"
	"$<${IS_WINDOWS}:${SRCDIR}/thirdparty/dxsdk/Include>"
	"$<${IS_X360}:${CMAKE_CURRENT_LIST_DIR}/fxctmp9_360>"
	"$<${IS_X360}:${CMAKE_CURRENT_LIST_DIR}/vshtmp9_360>"
)

target_compile_definitions(
	stdshader_dbg PRIVATE

	STDSHADER_DBG_DLL_EXPORT
	FAST_MATERIALVAR_ACCESS
)

target_link_libraries(
	stdshader_dbg PRIVATE

	$<${IS_WINDOWS}:version;winmm>

	$<${IS_WINDOWS}:${SRCDIR}/dx9sdk/lib/d3dx9.lib>
	mathlib
	shaderlib
)


##
## stdshader_dx9
##

include( "stdshader_dx9_inc.cmake" )

set( STDSHADER_DX9_SOURCE_FILES )
if( ${IS_X360} )
BEGIN_SRC( STDSHADER_DX9_SOURCE_FILES "Xbox" )
	SRC_GRP(
		SOURCES
		#{
			"xbox/xbox_dx9.def"
		#}
	)
END_SRC( STDSHADER_DX9_SOURCE_FILES "Xbox" )
endif()

BEGIN_SRC( STDSHADER_DX9_SOURCE_FILES "" )
	SRC_GRP(
		SOURCES
		#{
			"${SRCDIR}/devtools/bin/vsh_prep.pl"
			"${SRCDIR}/devtools/bin/psh_prep.pl"
			"${SRCDIR}/devtools/bin/fxc_prep.pl"
			"${SRCDIR}/devtools/bin/updateshaders.pl"
			"${SRCDIR}/devtools/bin/copyshaderincfiles.pl"
			"${SRCDIR}/devtools/bin/copyshaders.pl"
			"${SRCDIR}/devtools/bin/p4autocheckout.pl"
			"${SRCDIR}/devtools/bin/p4revertshadertargets.pl"
			"${SRCDIR}/devtools/bin/valve_perl_helpers.pl"
			"${SRCDIR}/devtools/bin/checkshaderchecksums.pl"
			"buildallshaders.bat"
			"buildshaders.bat"
			"buildincs.bat"
		#}
	)
END_SRC( STDSHADER_DX9_SOURCE_FILES "" )

add_object(
	TARGET stdshader_dx9
	MODULE
	INSTALL_DEST "${GAMEDIR}/bin/${PLATFORM_SUBDIR}"
	SOURCES ${STDSHADER_DX9_SOURCE_FILES}
)

include_stdshaderdx9( stdshader_dx9 "${SRCDIR}/materialsystem/stdshaders" )

target_include_directories(
	stdshader_dx9 PRIVATE

	"$<$<OR:${IS_WINDOWS},${IS_POSIX}>:${CMAKE_CURRENT_LIST_DIR}/fxctmp9>"
	"$<$<OR:${IS_WINDOWS},${IS_POSIX}>:${CMAKE_CURRENT_LIST_DIR}/vshtmp9>"
	"$<${IS_WINDOWS}:${SRCDIR}/dx9sdk/Include>"
	"$<${IS_X360}:${CMAKE_CURRENT_LIST_DIR}/fxctmp9_360>"
	"$<${IS_X360}:${CMAKE_CURRENT_LIST_DIR}/vshtmp9_360>"
	"$<${IS_PS3}:${CMAKE_CURRENT_LIST_DIR}/fxctmp9_ps3>"
	"${SRCDIR}/materialsystem"
)

target_compile_definitions(
	stdshader_dx9 PRIVATE

	STDSHADER_DX9_DLL_EXPORT
	FAST_MATERIALVAR_ACCESS

	$<$<OR:${IS_WINDOWS},${IS_X360}>:USE_ACTUAL_DX>
)

target_link_libraries(
	stdshader_dx9 PRIVATE

	$<${IS_WINDOWS}:version;winmm>
	$<${IS_OSX}:iconv>

	$<${IS_WINDOWS}:${SRCDIR}/dx9sdk/lib/d3dx9.lib>

	mathlib
	shaderlib
)

if( NOT ${IS_PS3} )
parse_shaders( TARGET stdshader_dx9 FXC20 SIMPLE WORKING_DIRECTORY "${SRCDIR}/materialsystem/stdshaders" FILE "stdshader_dx9_20b.txt"     )
parse_shaders( TARGET stdshader_dx9 FXC20 SIMPLE WORKING_DIRECTORY "${SRCDIR}/materialsystem/stdshaders" FILE "stdshader_dx9_20b_new.txt" )
parse_shaders( TARGET stdshader_dx9 FXC30 SIMPLE WORKING_DIRECTORY "${SRCDIR}/materialsystem/stdshaders" FILE "stdshader_dx9_30.txt"      )
#parse_shaders( TARGET stdshader_dx9 FXC40 SIMPLE WORKING_DIRECTORY "${SRCDIR}/materialsystem/stdshaders" FILE "stdshader_dx10.txt"        )
else()
parse_shaders( TARGET stdshader_dx9 PS3   SIMPLE WORKING_DIRECTORY "${SRCDIR}/materialsystem/stdshaders" FILE "stdshader_dx9_ps3.txt"     )
endif()
