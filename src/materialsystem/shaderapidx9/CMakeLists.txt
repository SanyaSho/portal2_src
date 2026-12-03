#-----------------------------------------------------------------------------
#	shaderdx8
#
#	Project Script
#-----------------------------------------------------------------------------

cmake_minimum_required( VERSION 3.20 FATAL_ERROR )

include( "shaderapidx9_inc.cmake" )

set( DUMMY_SOURCE_FILES )

add_object(
	TARGET shaderapidx9
	MODULE
	INSTALL_DEST "${GAMEDIR}/bin/${PLATFORM_SUBDIR}"
	SOURCES ${DUMMY_SOURCE_FILES}
)

include_shaderapidx9( shaderapidx9 "${SRCDIR}/materialsystem/shaderapidx9" )

target_include_directories(
	shaderapidx9 PRIVATE

	"$<$<AND:${IS_WINDOWS},$<NOT:${USE_GL}>>:${SRCDIR}/dx9sdk/include>"

	"$<${IS_X360}:${XEDKDIR}/include/xbox>"

	#"$<$<OR:${IS_PS3},${IS_POSIX},${USE_GL}>:${SRCDIR}/materialsystem>"
	"${SRCDIR}/materialsystem"
)

target_compile_definitions(
	shaderapidx9 PRIVATE

	SHADERAPIDX9
	SHADER_DLL_EXPORT
	PROTECTED_THINGS_ENABLE
	strncpy=use_Q_strncpy_instead
	_snprintf=use_Q_snprintf_instead
	$<$<AND:$<OR:${IS_WINDOWS},${IS_X360}>,$<NOT:${USE_GL}>>:USE_ACTUAL_DX>
	$<${USE_GL}:GL_GLEXT_PROTOTYPES;DX_TO_GL_ABSTRACTION>
)

target_link_libraries(
	shaderapidx9 PRIVATE

	$<${IS_WINDOWS}:ws2_32>

	$<${IS_OSX}:${CARBON_LIBRARY};${OPENGL_LIBRARY};${QUARTZ_LIBRARY};${COCOA_LIBRARY};${IOKIT_LIBRARY}>
	$<${IS_OSX}:iconv>

	$<${IS_PS3}:gcm_sys_stub;sysutil_stub;resc_stub;spurs_stub>


	## Debug
	$<$<AND:$<CONFIG:Debug>,${IS_X360}>:d3dx9d;xuirund;xuirenderd;xaudiod2;xmcored>

	# NOTE: We refer to our own build of libPSGL but to system version of libPSGLcgc, even though we build and maintain our own version of libPSGLcgc as well
	$<$<AND:$<CONFIG:Debug>,${IS_PS3}>:gcm_cmddbg>

	## Release
	$<$<AND:$<CONFIG:Release>,${IS_X360}>:d3dx9;xuirun;xuirender;xaudio2;xmcore>

	# NOTE: We refer to our own build of libPSGL but to system version of libPSGLcgc, even though we build and maintain our own version of libPSGLcgc as well
	# Also, there are 2 release build configurations, ultra-opt and opt, which are different by this one thing only: there's no error checking in "ultra", so it'll be ultra-hard to debug RSX crashes. So, it's linked against in CERT builds only
	$<$<AND:$<CONFIG:Release>,${IS_PS3}>:gcm_cmd>


	bitmap
	mathlib
	tier2
	vtf
	$<$<OR:${IS_WINDOWS},${IS_POSIX}>:videocfg>
	$<${USE_GL}:togl> #[!$IS_LIB_PROJECT && $GL]

	bzip2

	$<$<AND:${IS_WINDOWS},$<NOT:${USE_GL}>>:${SRCDIR}/dx9sdk/lib/d3d9.lib>
	$<$<AND:${IS_WINDOWS},$<NOT:${USE_GL}>>:${SRCDIR}/dx9sdk/lib/d3dx9.lib>

	$<${IS_WINDOWS}:${LIBCOMMON}/nvapi/nvapi.lib>
)
