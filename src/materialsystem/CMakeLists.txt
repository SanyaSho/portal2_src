#-----------------------------------------------------------------------------
#	materialsystem
#
#	Project Script
#-----------------------------------------------------------------------------

cmake_minimum_required( VERSION 3.20 FATAL_ERROR )

#///////////////////////////////////////////////
#//
#// PS3 conglomerates all shader modules here
#//
if( ${IS_PS3} )
include( "shaderapidx9/shaderapidx9_inc.cmake" )
include( "shaderlib/shaderlib_inc.cmake" )
include( "stdshaders/stdshader_dx9_inc.cmake" )
endif()
#//
#//
#///////////////////////////////////////////////

set( SHADERAPIDX9DIR "shaderapidx9" )
set( SHADERLIBDIR "shaderlib" )
set( STDSHADERSDIR "stdshaders" )

set( MATERIALSYSTEM_SOURCE_FILES )
BEGIN_SRC( MATERIALSYSTEM_SOURCE_FILES "Source Files" )
	SRC_GRP(
		SOURCES
		#{
			"ccolorcorrection.cpp"
			"cmaterial.cpp"
			"cmaterial_queuefriendly.cpp"
			"cmaterialsubrect.cpp"
			"cmaterialvar.cpp"
			"cmatnullrendercontext.cpp"
			"colorspace.cpp"
			"ctexture.cpp"
			"${SRCDIR}/public/filesystem_helpers.cpp"
			"imagepacker.cpp"
			"mat_stub.cpp"
			"materialsystem_global.cpp"
			"morph.cpp"
			"$<$<NOT:$<OR:${IS_X360},${IS_PS3}>>:subdmgr.cpp>"
			"occlusionquerymgr.cpp"
			"shadersystem.cpp"
			"texturemanager.cpp"
			"$<${IS_PS3}:cmaterialsystem_ps3fonts.cpp>"

			"$<$<NOT:${IS_PS3}>:pch_materialsystem.cpp>"
			#{
			#	$Configuration
			#	{
			#		$Compiler [!$LINUX && !$OSXALL]
			#		{
			#			$Create/UsePrecompiledHeader	"Create Precompiled Header (/Yc)"
			#		}
			#	}
			#}

			"cmaterialdict.cpp"
			"cmaterialsystem.cpp"
			"cmatlightmaps.cpp"
			"cmatpaintmaps.cpp"
			"cmatrendercontext.cpp"
			"cmatqueuedrendercontext.cpp"
		#}
		CREATE_PCH
		#{
			"pch_materialsystem.cpp"
			"pch_materialsystem.h"
			"$(IntDir)/pch_materialsystem.pch"
		#}
	)
END_SRC( MATERIALSYSTEM_SOURCE_FILES "Source Files" )

set( MATERIALSYSTEM_HEADER_FILES )
BEGIN_SRC( MATERIALSYSTEM_HEADER_FILES "Public Header Files" )
	SRC_GRP(
		SOURCES
		#{
			"${SRCDIR}/public/tier0/basetypes.h"
			"${SRCDIR}/public/mathlib/bumpvects.h"
			"${SRCDIR}/public/const.h"
			"${SRCDIR}/public/tier1/convar.h"
			"${SRCDIR}/public/crtmemdebug.h"
			"${SRCDIR}/common/cstringhash.h"
			"${SRCDIR}/public/filesystem.h"
			"${SRCDIR}/public/appframework/iappsystem.h"
			"${SRCDIR}/public/materialsystem/icolorcorrection.h"
			"${SRCDIR}/public/materialsystem/imaterial.h"
			"${SRCDIR}/public/materialsystem/imaterialproxy.h"
			"${SRCDIR}/public/materialsystem/imaterialproxyfactory.h"
			"${SRCDIR}/public/materialsystem/imaterialsystem.h"
			"${SRCDIR}/public/materialsystem/imaterialsystemhardwareconfig.h"
			"${SRCDIR}/public/materialsystem/imaterialsystemstub.h"
			"${SRCDIR}/public/materialsystem/imaterialvar.h"
			"${SRCDIR}/public/materialsystem/imesh.h"
			"${SRCDIR}/public/materialsystem/imorph.h"
			"${SRCDIR}/public/materialsystem/ipaintmapdatamanager.h"
			"${SRCDIR}/public/materialsystem/ishadersystem.h"
			"${SRCDIR}/public/shaderapi/ishaderutil.h"
			"${SRCDIR}/public/tier1/interface.h"
			"${SRCDIR}/public/materialsystem/ishader.h"
			"${SRCDIR}/public/materialsystem/ishaderapi.h"
			"${SRCDIR}/public/materialsystem/itexture.h"
			"${SRCDIR}/public/tier1/keyvalues.h"
			"${SRCDIR}/public/materialsystem/materialsystem_config.h"
			"${SRCDIR}/public/mathlib/mathlib.h"
			"${SRCDIR}/public/tier1/mempool.h"
			"${SRCDIR}/public/pixelwriter.h"
			"$<${IS_PS3}:${SRCDIR}/public/tier0/platform_override.h>"
			"${SRCDIR}/public/renderparm.h"
			"${SRCDIR}/public/tier1/strtools.h"
			"${SRCDIR}/public/tier1/utlbuffer.h"
			"${SRCDIR}/public/tier1/utlmemory.h"
			"${SRCDIR}/public/tier1/utlrbtree.h"
			"${SRCDIR}/public/tier1/utlsymbol.h"
			"${SRCDIR}/public/tier1/utlvector.h"
			"${SRCDIR}/public/mathlib/vector.h"
			"${SRCDIR}/public/mathlib/vector2d.h"
			"${SRCDIR}/public/mathlib/vector4d.h"
			"${SRCDIR}/public/mathlib/vmatrix.h"
			"${SRCDIR}/public/mathlib/vplane.h"
			"${SRCDIR}/public/vstdlib/vstdlib.h"
			"${SRCDIR}/public/vtf/vtf.h"
		#}
	)
END_SRC( MATERIALSYSTEM_HEADER_FILES "Public Header Files" )

BEGIN_SRC( MATERIALSYSTEM_HEADER_FILES "Header Files" )
	SRC_GRP(
		SOURCES
		#{
			"cmaterial_queuefriendly.h"
			"cmaterialdict.h"
			"cmaterialsystem.h"
			"cmatlightmaps.h"
			"cmatnullrendercontext.h"
			"cmatpaintmaps.h"
			"cmatqueuedrendercontext.h"
			"cmatrendercontext.h"
			"colorspace.h"
			"IHardwareConfigInternal.h"
			"imagepacker.h"
			"imaterialinternal.h"
			"imaterialsysteminternal.h"
			"imatrendercontextinternal.h"
			"imorphinternal.h"
			"isubdinternal.h"
			"itextureinternal.h"
			"materialsystem_global.h"
			"occlusionquerymgr.h"
			"$<${IS_WINDOWS}:shader_dll_verify.h>"
			"shadersystem.h"
			"texturemanager.h"
			"$<${IS_PS3}:shadersystem_ps3nonvirt.inl>"
			"$<${IS_PS3}:shaderutil_ps3nonvirt.h>"
			"$<${IS_PS3}:shaderutil_ps3nonvirt.inl>"
		#}
	)
END_SRC( MATERIALSYSTEM_HEADER_FILES "Header Files" )

if( ${IS_PS3} )
BEGIN_SRC( MATERIALSYSTEM_HEADER_FILES "Noninteractive Shaders" )
	SRC_GRP(
		SOURCES
		#{
			"${SHADERAPIDX9DIR}/../ps3gcm/noninteractiveshader.fp"
			"${SHADERAPIDX9DIR}/../ps3gcm/noninteractiveshader.vp"
			"${SHADERAPIDX9DIR}/../ps3gcm/noninteractiveshaderstartup.fp"
			"${SHADERAPIDX9DIR}/../ps3gcm/noninteractiveshaderstartuppass2.fp"
		#}
	)
END_SRC( MATERIALSYSTEM_HEADER_FILES "Noninteractive Shaders" )
endif()

add_object(
	TARGET materialsystem
	MODULE
	INSTALL_DEST "${GAMEDIR}/bin/${PLATFORM_SUBDIR}"
	SOURCES ${MATERIALSYSTEM_SOURCE_FILES} ${MATERIALSYSTEM_HEADER_FILES}
)

target_use_exceptions( materialsystem )

target_force_include(
	materialsystem PRIVATE

	"${SRCDIR}/public/tier0/platform_override.h"
)

target_include_directories(
	materialsystem PRIVATE

	"${SRCDIR}/materialsystem"
	"$<$<AND:${IS_WINDOWS},$<NOT:${USE_GL}>>:${SRCDIR}/thirdparty/dxsdk/Include>"
	"$<${IS_X360}:${XEDKDIR}/include/xbox>"
)

target_compile_definitions(
	materialsystem PRIVATE

	DEFINE_MATERIALSYSTEM_INTERFACE
	MATERIALSYSTEM_EXPORTS
	PROTECTED_THINGS_ENABLE
	$<$<NOT:${IS_POSIX}>:strncpy=use_Q_strncpy_instead;_snprintf=use_Q_snprintf_instead>
)

target_link_directories(
	materialsystem PRIVATE

	$<$<AND:${IS_WINDOWS},$<NOT:${USE_GL}>>:${SRCDIR}/thirdparty/dxsdk/Lib${PLATFORM_SUBDIR}>
	$<${IS_X360}:${XEDKDIR}/lib/xbox>
)

target_link_libraries(
	materialsystem PRIVATE

	$<${IS_OSX}:iconv>


	## Debug
	$<$<AND:$<CONFIG:Debug>,${IS_X360}>:d3dx9d>

	# use libgcm_cmddbg.a to validate parameters
	$<$<AND:$<CONFIG:Debug>,${IS_PS3}>:gcm_cmd>


	## Release
	$<$<AND:$<CONFIG:Release>,${IS_X360}>:d3dx9>

	$<$<AND:$<CONFIG:Release>,${IS_PS3}>:gcm_cmd>


	bitmap
	mathlib
	$<$<NOT:${IS_PS3}>:shaderlib>
	tier2
	vtf
)

target_use_steamapi( materialsystem )

if( ${IS_PS3} )
# Since other shader modules are conglomerated here,
# need to set project settings for those modules too:
target_include_directories(
	materialsystem PRIVATE

	# stdshader
	$<${IS_PS3}:${SRCDIR}/materialsystem/stdshaders/fxctmp9_ps3>
	$<${IS_OSX}:${SRCDIR}/materialsystem/stdshaders/fxctmp9>
	$<${IS_OSX}:${SRCDIR}/materialsystem/stdshaders/vshtmp9>
)

target_compile_definitions(
	materialsystem PRIVATE

	# shaderapidx9
	SHADERAPIDX9
	SHADER_DLL_EXPORT

	# shaderlib
	FAST_MATERIALVAR_ACCESS

	# stdshader
	STDSHADER_DX9_DLL_EXPORT
	FAST_MATERIALVAR_ACCESS

	# all internal headers access
	MATSYS_INTERNAL

	# platform override
	PLATFORM_OVERRIDE_MATERIALSYSTEM
)

include_shaderapidx9( materialsystem "${CMAKE_CURRENT_LIST_DIR}/shaderapidx9" )
include_shaderlib( materialsystem "${CMAKE_CURRENT_LIST_DIR}/shaderlib" )
include_stdshaderdx9( materialsystem "${CMAKE_CURRENT_LIST_DIR}/stdshaders" )
endif()

##
## CMAKETODO - materialsystem.vpc
##

#$CustomBuildStep "fp"  
#{
#	$CommandLine    "$(SCE_PS3_ROOT)\host-win32\Cg\bin\sce-cgc -quiet -profile sce_fp_rsx -o &quot;$(InputName).fpo&quot; &quot;$(InputPath)&quot;&#x0D;&#x0A;$(SCE_PS3_ROOT)\host-win32\ppu\bin\ppu-lv2-objcopy -I binary -O elf64-powerpc-celloslv2 -B powerpc &quot;$(InputName).fpo&quot; &quot;$(IntDir)\$(InputName).fp.ppu.o&quot;"
#	$Description	"Fragment Program $(InputFileName) produces $(InputName).fpo produces $(InputName).fp.ppu.o"
#	$Outputs		"$(IntDir)\$(InputName).fp.ppu.o"
#}

#$CustomBuildStep "vp"  
#{
#	$CommandLine    "$(SCE_PS3_ROOT)\host-win32\Cg\bin\sce-cgc -quiet -profile sce_vp_rsx -o &quot;$(InputName).vpo&quot; &quot;$(InputPath)&quot;&#x0D;&#x0A;$(SCE_PS3_ROOT)\host-win32\ppu\bin\ppu-lv2-objcopy -I binary -O elf64-powerpc-celloslv2 -B powerpc &quot;$(InputName).vpo&quot; &quot;$(IntDir)\$(InputName).vp.ppu.o&quot;"
#	$Description	"Vertex Program $(InputFileName) produces $(InputName).vpo produces $(InputName).vp.ppu.o"
#	$Outputs		"$(IntDir)\$(InputName).vp.ppu.o"
#}

#	$SNCCompiler [$PS3]
#	{
#		$ForceIncludes				"platform_override.h"
#	}
#	
#	$Linker [$PS3]
#	{
#		$AdditionalDependencies		"$BASE libfont_stub.a libfontFT_stub.a libfreetypeTT_stub.a"
#		$AdditionalDependencies		"$BASE libgcm_sys_stub.a libgcm_cmdasm.a libsysutil_stub.a libresc_stub.a libspurs_stub.a $SCE_PPU_LIBROOT\libio_stub.a $SRCDIR\ps3sdk\cell\target\ppu\lib\edgepost_ppu.lib $SRCDIR\ps3sdk\cell\target\ppu\lib\edgepost-mlaa-task.spu.ppu.obj"
#	}
