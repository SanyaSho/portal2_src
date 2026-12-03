#-----------------------------------------------------------------------------
#	appframework
#
#	Project Script
#-----------------------------------------------------------------------------

cmake_minimum_required( VERSION 3.20 FATAL_ERROR )

set( APPFRAMEWORK_SOURCE_FILES )
BEGIN_SRC( APPFRAMEWORK_SOURCE_FILES "Source Files" )
	SRC_GRP(
		SOURCES
		#{
			"appsystemgroup.cpp"
			"${SRCDIR}/public/filesystem_init.cpp"
			"$<${IS_WINDOWS}:vguimatsysapp.cpp>"
			"$<${IS_WINDOWS}:matsysapp.cpp>"
			"$<${IS_WINDOWS}:winapp.cpp>"
			"$<${IS_POSIX}:posixapp.cpp>"
			"$<${USE_SDL}:sdlmgr.cpp>"
			"$<${IS_OSX}:cocoamgr.mm>"
		#}
	)
END_SRC( APPFRAMEWORK_SOURCE_FILES "Source Files" )

set( APPFRAMEWORK_HEADER_FILES )
BEGIN_SRC( APPFRAMEWORK_HEADER_FILES "Header Files" )
	SRC_GRP(
		SOURCES
		#{
			"${SRCDIR}/public/appframework/appframework.h"
			"${SRCDIR}/public/appframework/iappsystem.h"
			"${SRCDIR}/public/appframework/iappsystemgroup.h"
			"${SRCDIR}/public/appframework/tier2app.h"
			"${SRCDIR}/public/appframework/tier3app.h"
			"${SRCDIR}/public/appframework/matsysapp.h"
			"${SRCDIR}/public/appframework/vguimatsysapp.h"
			"${SRCDIR}/public/appframework/ilaunchermgr.h"
		#}
	)
END_SRC( APPFRAMEWORK_HEADER_FILES "Header Files" )

add_object(
	TARGET appframework
	STATIC
	SOURCES ${APPFRAMEWORK_SOURCE_FILES} ${APPFRAMEWORK_HEADER_FILES}
)

##
## TODO - appframework.vpc
##

#$Configuration
#{
#	$General
#	{
#		$AdditionalProjectDependencies			"$BASE;togl"  [!$IS_LIB_PROJECT && $GL]
#	}
#
#	$Linker [$OSXALL]
#	{
#		$SystemFrameworks "Carbon;OpenGL;Quartz;Cocoa;IOKit"
#	}
#
#	$Linker [$LINUXALL && !$DEDICATED]
#	{
#		$GCC_ExtraLinkerFlags                   "-L$SRCDIR/thirdparty/sdl/build/.libs"
#		$SystemLibraries                        "SDL2"
#	}
#}

#	$Folder	"Link Libraries"
#	{
#		$ImpLib togl [!$IS_LIB_PROJECT && $GL]
#		$ImpLib SDL2 [!$IS_LIB_PROJECT && $SDL]
#	}
