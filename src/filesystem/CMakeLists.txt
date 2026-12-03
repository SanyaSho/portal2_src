#-----------------------------------------------------------------------------
#	filesystem_stdio
#
#	Project Script
#-----------------------------------------------------------------------------

cmake_minimum_required( VERSION 3.20 FATAL_ERROR )

set( FILESYSTEM_STDIO_SOURCE_FILES )
BEGIN_SRC( FILESYSTEM_STDIO_SOURCE_FILES "Source Files" )
	SRC_GRP(
		SOURCES
		#{
			"basefilesystem.cpp"
			"basefilesystemasync.cpp"
			"filetracker.cpp"
			"$<$<NOT:${IS_PS3}>:filesystemasync.cpp>"
			"filesystem_stdio.cpp"
			"$<$<NOT:${IS_PS3}>:${SRCDIR}/public/kevvaluescompiler.cpp>"
			"$<$<NOT:${IS_PS3}>:${SRCDIR}/public/zip_utils.cpp>"
			"queuedloader.cpp"
			"$<${IS_X360}:xboxinstaller.cpp>"
			"$<${IS_POSIX}:linux_support.cpp>"
		#}
	)
END_SRC( FILESYSTEM_STDIO_SOURCE_FILES "Source Files" )

set( FILESYSTEM_STDIO_HEADER_FILES )
BEGIN_SRC( FILESYSTEM_STDIO_HEADER_FILES "Header Files" )
	SRC_GRP(
		SOURCES
		#{
			"BaseFileSystem.h"
			"filesystemasync.h"
			"filetracker.h"
			"threadsaferefcountedobject.h"
			"${SRCDIR}/public/tier0/basetypes.h"
			"${SRCDIR}/public/bspfile.h"
			"${SRCDIR}/public/bspflags.h"
			"${SRCDIR}/public/mathlib/bumpvects.h"
			"${SRCDIR}/public/tier1/characterset.h"
			"${SRCDIR}/public/tier0/dbg.h"
			"${SRCDIR}/public/tier0/fasttimer.h"
			"${SRCDIR}/public/filesystem.h"
			"${SRCDIR}/public/filesystem/iasyncfilesystem.h"
			"${SRCDIR}/public/ifilelist.h"
			"${SRCDIR}/public/appframework/iappsystem.h"
			"${SRCDIR}/public/tier1/interface.h"
			"${SRCDIR}/public/tier0/platform.h"
			"${SRCDIR}/public/tier1/strtools.h"
			"${SRCDIR}/public/tier1/utlmemory.h"
			"${SRCDIR}/public/tier1/utlrbtree.h"
			"${SRCDIR}/public/tier1/utlsymbol.h"
			"${SRCDIR}/public/tier1/utlvector.h"
			"${SRCDIR}/public/mathlib/vector.h"
			"${SRCDIR}/public/mathlib/vector2d.h"
			"${SRCDIR}/public/mathlib/vector4d.h"
			"${SRCDIR}/public/vstdlib/vstdlib.h"
			"${SRCDIR}/public/keyvaluescompiler.h"
			"${SRCDIR}/public/filesystem/iqueuedloader.h"
		#}
	)
END_SRC( FILESYSTEM_STDIO_HEADER_FILES "Header Files" )

add_object(
	TARGET filesystem_stdio
	MODULE
	INSTALL_DEST "${GAMEDIR}/bin/${PLATFORM_SUBDIR}"
	SOURCES ${FILESYSTEM_STDIO_SOURCE_FILES} ${FILESYSTEM_STDIO_HEADER_FILES}
)

target_compile_definitions(
	filesystem_stdio PRIVATE

	FILESYSTEM_STDIO_EXPORTS
	DONT_PROTECT_FILEIO_FUNCTIONS
	PROTECTED_THINGS_ENABLE
	_USE_32BIT_TIME_T
)

target_link_libraries(
	filesystem_stdio PRIVATE

	$<${IS_OSX}:iconv>

	tier2
	$<$<NOT:$<OR:${IS_X360},${IS_PS3}>>:vpklib>
)
