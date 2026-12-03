#=============================================================================
# platforms.cmake
#
# Platform & Compilers defiintions
#=============================================================================

include_guard( GLOBAL )


# Platforms
set( IS_WINDOWS		0 )
set( IS_POSIX		0 )
set( IS_LINUX		0 )
set( IS_OSX		0 )
set( IS_X360		0 ) # SanyaSho: never
set( IS_XCODE 		0 )
set( IS_PS3		0 )

if( WIN32 )
	set( IS_WINDOWS	1 )
endif()

if( UNIX )
	set( IS_POSIX 1 )

	if( NOT APPLE )
		set( IS_LINUX 1 )
	elseif( APPLE )
		set( IS_OSX 1 )
		if( ${CMAKE_GENERATOR} STREQUAL "Xcode" )
			set( IS_XCODE 1 )
		endif()
	else()
		message( FATAL_ERROR "Failed to determine UNIX platform!" )
	endif()
endif()


# Compilers
set( IS_CLANG		0 )
set( IS_CLANGCL		0 )
set( IS_APPLECLANG	0 )
set( IS_GCC		0 )
set( IS_INTELC		0 )
set( IS_MSVC		0 )

if( CMAKE_CXX_COMPILER_ID STREQUAL "Clang" )
	# using Clang
	set( IS_CLANG 1 )
	if( MSVC )
		# using ClangCL
		set( IS_CLANGCL 1 )
	endif()
elseif( CMAKE_CXX_COMPILER_ID STREQUAL "AppleClang" )
	# using Apple Clang
	set( IS_CLANG 1 )
	set( IS_APPLECLANG 1 )
elseif( CMAKE_CXX_COMPILER_ID STREQUAL "GNU" )
	# using GCC
	set( IS_GCC 1 )
elseif( CMAKE_CXX_COMPILER_ID STREQUAL "Intel" )
	# using Intel C++
	set( IS_INTELC 1 )
elseif( CMAKE_CXX_COMPILER_ID STREQUAL "MSVC" )
	# using Visual Studio C++
	set( IS_MSVC 1 )
endif()


# platform_dirs.cmake
if( ${IS_32BIT} )
	set( PLATFORM_ARCH "32" )

	if( UNIX )
		if( APPLE )
			set( EXECUTABLE_SUBNAME "_osx" )
			set( PLATFORM_SUBDIR "" )
			set( LIB_SUBDIR "osx32" )
		else()
			set( EXECUTABLE_SUBNAME "_linux" )
			set( PLATFORM_SUBDIR "" )
			set( LIB_SUBDIR "linux32" )
		endif()
	endif()

	if( WIN32 )
		set( EXECUTABLE_SUBNAME "" )
		set( PLATFORM_SUBDIR "" )
		set( LIB_SUBDIR "" )
	endif()
else()
	set( PLATFORM_ARCH "64" )

	if( UNIX )
		if( APPLE )
			set( EXECUTABLE_SUBNAME "_osx" )
			set( PLATFORM_SUBDIR "osx64" )
			set( LIB_SUBDIR "osx64" )
		else()
			set( EXECUTABLE_SUBNAME "_linux64" )
			set( PLATFORM_SUBDIR "linux64" )
			set( LIB_SUBDIR "linux64" )
		endif()
	endif()

	if( WIN32 )
		set( EXECUTABLE_SUBNAME "_win64" )
		set( PLATFORM_SUBDIR "x64" )
		set( LIB_SUBDIR "x64" )
	endif()
endif()
