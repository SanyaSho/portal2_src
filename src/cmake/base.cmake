#=============================================================================
# base.cmake
#
# $
#=============================================================================

# No frame pointer optimization
set( NOFPO 1 )

# NOTE: We use 0 or 1 so we can use these more easily in generator expressions
# Initialize them with default values that we then set later

set( CEG			0 )
set( SOB			0 )
set( CERT			0 )

set( PROFILE			0 )
set( RATINGSBUILD		0 )
set( NO_STEAM			0 )
set( XDKINSTALLED		0 )
set( PS3SDKINSTALLED		0 )

set( DEMO			0 )

set( IS_32BIT			0 )
set( IS_64BIT			0 )

# Determing which architecture are we using right now
if( CMAKE_SIZEOF_VOID_P EQUAL 8 )
	set( IS_32BIT		0 )
	set( IS_64BIT		1 )
else()
	set( IS_32BIT		1 )
	set( IS_64BIT		0 )
endif()


# Set internally by VPC
set( IS_DEDICATED		0 )

##
## source_base.vpc
##


include( "${SRCDIR}/cmake/platforms.cmake" )


if( ${IS_WINDOWS} )
	set( LIBRARY_SUBNAME "" )

	set( _DLL_EXT ".dll" )
	set( _IMPLIB_EXT ".lib" )
	set( _STATICLIB_EXT ".lib" )

	set( _EXTERNAL_DLL_EXT ".dll" )
	set( _EXTERNAL_IMPLIB_EXT ".lib" )
	set( _EXTERNAL_STATICLIB_EXT ".lib" )
elseif( ${IS_LINUX} )
	set( LIBRARY_SUBNAME "" )

	set( _DLL_EXT ".so" )
	set( _IMPLIB_EXT ".so" )
	set( _STATICLIB_EXT ".a" )

	set( _EXTERNAL_DLL_EXT ".so" )
	set( _EXTERNAL_IMPLIB_EXT ".so" )
	set( _EXTERNAL_STATICLIB_EXT ".a" )
elseif( ${IS_OSX} )
	set( LIBRARY_SUBNAME "" )

	set( _DLL_EXT ".dylib" )
	set( _IMPLIB_EXT ".dylib" )
	set( _STATICLIB_EXT ".a" )

	set( _EXTERNAL_DLL_EXT ".dylib" )
	set( _EXTERNAL_IMPLIB_EXT ".dylib" )
	set( _EXTERNAL_STATICLIB_EXT ".a" )
endif()


message( "=============================================================================" )

message( STATUS "GAMEDIR: ${GAMEDIR}" )

# Set this to ON to supress all warnings (POSIX-only for now)
option( DISABLE_WARNINGS "Disable warnings" OFF )
message( STATUS "DISABLE_WARNINGS: ${DISABLE_WARNINGS}" )

option( DEDICATED "Build dedicated" OFF )
message( STATUS "DEDICATED: ${DEDICATED}" )
if( DEDICATED )
	set( IS_DEDICATED 1 )
	set( BUILD_GROUP "dedicated" )

	set( LIBRARY_SUBNAME "_srv" )

	set( _DLL_EXT "_srv.so" )
	set( _IMPLIB_EXT ".so" )
	set( _STATICLIB_EXT ".a" )
endif()

if( ${IS_WINDOWS} ) # MSVC-only
option( ANALYZE "ANALYZE" OFF )
message( STATUS "ANALYZE: ${ANALYZE}" )

option( ANALYZE_MACHINE "ANALYZE_MACHINE" OFF )
message( STATUS "ANALYZE_MACHINE: ${ANALYZE_MACHINE}" )

option( ALLOWSHADOWING "ALLOWSHADOWING" OFF )
message( STATUS "ALLOWSHADOWING: ${ALLOWSHADOWING}" )
endif()

message( "=============================================================================" )


list(
	APPEND ADDITIONAL_SOURCES_EXE
	"${SRCDIR}/public/tier0/memoverride.cpp"
)

list(
	APPEND ADDITIONAL_SOURCES_DLL
	"${SRCDIR}/public/tier0/memoverride.cpp"
)

set_source_files_properties( "${SRCDIR}/public/tier0/memoverride.cpp" PROPERTIES SKIP_PRECOMPILE_HEADERS ON )


set(
	LIBCOMMON
	"${SRCDIR}/lib/common/${LIB_SUBDIR}"
)

set(
	LIBPUBLIC
	"${SRCDIR}/lib/public/${LIB_SUBDIR}"
)

set(
	LIBTHIRDPARTY
	"${SRCDIR}/lib/thirdparty/${LIB_SUBDIR}"
	"$<$<CONFIG:Release>:${SRCDIR}/lib/thirdparty/${LIB_SUBDIR}/release>"
	"$<$<CONFIG:Debug>:${SRCDIR}/lib/thirdparty/${LIB_SUBDIR}/debug>"
)

link_directories(
	${LIBCOMMON}
	${LIBPUBLIC}
	${LIBTHIRDPARTY}
)


if( ${IS_POSIX} )
	find_program( CCACHE ccache )

	if( NOT CCACHE MATCHES "NOTFOUND" )
		# https://github.com/llvm/llvm-project/blob/main/llvm/CMakeLists.txt#L239-L267
		set( CCACHE_COMMAND "CCACHE_DIR=\"${SRCDIR}/.ccache\" ${CCACHE}" )

		set_property(
			GLOBAL
			PROPERTY RULE_LAUNCH_COMPILE "${CCACHE_COMMAND}"
		)

		# CMAKETODO(SanyaSho): 'Error running link command: No such file or directory'
		#set_property(
		#	GLOBAL
		#	PROPERTY RULE_LAUNCH_LINK "${CCACHE_COMMAND}"
		#)
	else()
		message( STATUS "Could not find ccache executable!" )
	endif()
endif()


list(
	APPEND ADDITIONAL_INCLUDES_EXE
	"${SRCDIR}/common"
	"${SRCDIR}/public"
	"${SRCDIR}/public/tier0"
	"${SRCDIR}/public/tier1"
)

list(
	APPEND ADDITIONAL_INCLUDES_DLL
	"${SRCDIR}/common"
	"${SRCDIR}/public"
	"${SRCDIR}/public/tier0"
	"${SRCDIR}/public/tier1"
)

list(
	APPEND ADDITIONAL_INCLUDES_LIB
	"${SRCDIR}/common"
	"${SRCDIR}/public"
	"${SRCDIR}/public/tier0"
	"${SRCDIR}/public/tier1"
)


add_compile_definitions(
	# Set internally by VPC
	_DLL_EXT=${_DLL_EXT}
	_EXTERNAL_DLL_EXT=${_EXTERNAL_DLL_EXT}

	SOURCE1=1

	# VPCGAMECAPS is required by engine/sys_dll2.cpp
	VPCGAME=valve
	VPCGAMECAPS=VALVE
)


add_custom_target(
	update_revision
	ALL
	WORKING_DIRECTORY ${SRCDIR}/public
	COMMAND ${CMAKE_COMMAND} -DSOURCE_DIR=${SRCDIR} -DINPUT=revision.h.in -DOUTPUT=revision.h -P ${SRCDIR}/cmake/misc/revision.cmake
	VERBATIM
)
set_property( TARGET update_revision PROPERTY FOLDER "Utility" )
