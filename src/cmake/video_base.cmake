#=============================================================================
# video_base.cmake
#
# $
#=============================================================================

set( USE_GL		0 )
set( USE_SDL		0 )
set( QUICKTIME_WIN32	0 )

if( ${IS_POSIX} )
	set( USE_GL 1 )
	set( USE_SDL 1 )
endif()

add_compile_definitions(
	"$<${IS_OSX}:BINK_VIDEO>"

	"$<$<OR:$<AND:${IS_WINDOWS},$<NOT:${QUICKTIME_WIN32}>>,${IS_X360},${IS_PS3}>:BINK_VIDEO;AVI_VIDEO;WMV_VIDEO>"
	"$<$<AND:${IS_WINDOWS},${QUICKTIME_WIN32}>:AVI_VIDEO;WMV_VIDEO;QUICKTIME_VIDEO;FORCE_QUICKTIME>"
	"$<${IS_LINUX}:BINK_VIDEO>"

	"$<${USE_GL}:GL_GLEXT_PROTOTYPES;DX_TO_GL_ABSTRACTION>"
	"$<${USE_SDL}:USE_SDL>"
)

include_directories(
	"$<${USE_SDL}:${THIRDPARTYDIR}/sdl/include>"
)
