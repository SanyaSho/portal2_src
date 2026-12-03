#=============================================================================
# posix_base.cmake
#
# $
#=============================================================================

string( REPLACE "-O3" "-O2" CMAKE_C_FLAGS_RELEASE "${CMAKE_C_FLAGS_RELEASE}" )
string( REPLACE "-O3" "-O2" CMAKE_CXX_FLAGS_RELEASE "${CMAKE_CXX_FLAGS_RELEASE}" )

find_package( Threads REQUIRED )

if( ${IS_LINUX} AND NOT ${IS_DEDICATED} )
find_package( Freetype REQUIRED )
find_package( Fontconfig REQUIRED )
endif()

if( ${IS_OSX} )
# vstdlib
find_library( CORESERVICES_LIBRARY CoreServices REQUIRED )

# appframework, togl, launcher
find_library( CARBON_LIBRARY Carbon REQUIRED )
find_library( OPENGL_LIBRARY OpenGL REQUIRED )
find_library( QUARTZ_LIBRARY Quartz REQUIRED )
find_library( COCOA_LIBRARY Cocoa REQUIRED )
find_library( IOKIT_LIBRARY IoKit REQUIRED )

# launcher
find_library( APPKIT_LIBRARY AppKit REQUIRED )

# inputsystem
find_library( FORCEFEEDBACK_LIBRARY ForceFeedback REQUIRED )

# valve_avi
#find_library( QUICKTIME_LIBRARY Quicktime REQUIRED )

# engine
find_library( OPENAL_LIBRARY OpenAL REQUIRED )
find_library( COREAUDIO_LIBRARY CoreAudio REQUIRED )
find_library( AUDIOTOOLBOX_LIBRARY AudioToolbox REQUIRED )
find_library( SYSTEMCONFIGURATION_LIBRARY SystemConfiguration REQUIRED )
find_library( AUDIOUNIT_LIBRARY AudioUnit REQUIRED )
endif()

add_compile_options(
	-gdwarf-4
	-g2
	$<$<COMPILE_LANGUAGE:CXX>:-fpermissive>
	-fdiagnostics-color
	$<${IS_LINUX}:-U_FORTIFY_SOURCE>
	-Usprintf
	-Ustrncpy
	-UPROTECTED_THINGS_ENABLE

	-fno-strict-aliasing
	-ffast-math
	$<${NOFPO}:-fno-omit-frame-pointer>

	-Werror=return-type

	# TEMP
	$<$<AND:$<NOT:${IS_OSX}>,$<COMPILE_LANGUAGE:CXX>>:-fabi-compat-version=2>
	$<$<NOT:${IS_OSX}>:-D_GLIBCXX_USE_CXX11_ABI=0>
)

if( DISABLE_WARNINGS )
	add_compile_options(
		-w
	)
else()
	add_compile_options(
		-Wno-narrowing

		$<$<AND:$<COMPILE_LANGUAGE:CXX>,$<NOT:$<BOOL:${DISABLE_WARNINGS}>>>:-Wno-invalid-offsetof> # Mr0maks: suppress invalid offsetof because of non standard classes. (All project work on it).
		$<$<AND:$<COMPILE_LANGUAGE:CXX>,$<NOT:$<BOOL:${DISABLE_WARNINGS}>>>:-Wno-ignored-attributes> # Mr0maks: suppress ignored attributes because of using int128 in templates.

		$<${IS_CLANG}:-Wno-inconsistent-missing-override> # c_tf_team.h:60:15: 'ClientThink' overrides a member function but is not marked 'override' c_team.h:57:18: overridden virtual function is here

		-Wno-deprecated-declarations
	)
endif()

if( ${IS_32BIT} )
	add_compile_options( -m32 )
	add_link_options( -m32 )
else()
	add_compile_options( -m64 )
	add_link_options( -m64 )
endif()

add_compile_definitions(
	GNUC
	POSIX
	COMPILER_GCC

	$<${IS_DEDICATED}:DEDICATED>

	# the 10240 in the following line is the output of `sysctl -n kern.maxfilesperproc`
	$<${IS_OSX}:_OSX>
	$<${IS_OSX}:OSX>
	$<${IS_OSX}:_DARWIN_UNLIMITED_SELECT>
	$<${IS_OSX}:FD_SETSIZE=10240>

	$<${IS_LINUX}:_LINUX>
	$<${IS_LINUX}:LINUX>

	$<${IS_POSIX}:POSIX>
	$<${IS_POSIX}:_POSIX>

	# devtools_base_posix.mak
	VPROF_LEVEL=1
	GNUC

	# This causes all filesystem interfaces to default to their 64bit versions on
	# 32bit systems, which means we don't break on filesystems with inodes > 32bit.
	_FILE_OFFSET_BITS=64
)

if( ${IS_LINUX} )
	# Helps us catch any linker errors from out of order linking or in general
	list(
		APPEND ADDITIONAL_LINK_OPTIONS_DLL
		-Wl,--no-undefined
	)
endif()

link_libraries(
	Threads::Threads
	${CMAKE_DL_LIBS}
	$<${IS_LINUX}:m>
)

if( ${IS_LINUX} )
	# tier1/pathmatch.cpp
	add_link_options(
		-Wl,--wrap=fopen
		-Wl,--wrap=freopen
		-Wl,--wrap=open
		-Wl,--wrap=creat
		-Wl,--wrap=access
		-Wl,--wrap=__xstat

		-Wl,--wrap=stat
		-Wl,--wrap=lstat
		-Wl,--wrap=fopen64
		-Wl,--wrap=open64
		-Wl,--wrap=opendir
		-Wl,--wrap=__lxstat

		-Wl,--wrap=chmod
		-Wl,--wrap=chown
		-Wl,--wrap=lchown
		-Wl,--wrap=symlink
		-Wl,--wrap=link
		-Wl,--wrap=__lxstat64

		-Wl,--wrap=mknod
		-Wl,--wrap=utimes
		-Wl,--wrap=unlink
		-Wl,--wrap=rename
		-Wl,--wrap=utime
		-Wl,--wrap=__xstat64

		-Wl,--wrap=mount
		-Wl,--wrap=mkfifo
		-Wl,--wrap=mkdir
		-Wl,--wrap=rmdir
		-Wl,--wrap=scandir
		-Wl,--wrap=realpath
	)
endif()

if( ${IS_LINUX} )
	add_link_options(
		-static-libgcc
		-static-libstdc++
	)
endif()

add_compile_options(
	$<${IS_LINUX}:-march=core2>
	-msse2
	-mfpmath=sse
	-mtune=core2
)

list(
	APPEND ADDITIONAL_LINK_LIBRARIES_DLL
	tier0
	tier1
	interfaces
	vstdlib
)

if( ${IS_OSX} )
	set( CMAKE_SHARED_MODULE_SUFFIX ".dylib" )
endif()
