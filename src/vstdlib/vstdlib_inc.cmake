#-----------------------------------------------------------------------------
#	vstdlib_inc.cmake
#
#	Project Script
#-----------------------------------------------------------------------------

include_guard( GLOBAL )

function( vstdlib_inc target )
	set( VSTDLIB_INC_SOURCE_FILES )
	BEGIN_SRC( VSTDLIB_INC_SOURCE_FILES "Source Files" )
		SRC_GRP(
			SOURCES
			#{
				"$<${IS_X360}:xbox/___FirstModule.cpp>"
				"concommandhash.h"
				"$<$<NOT:${IS_X360}>:coroutine.cpp>"
				"$<$<AND:${IS_64BIT},${IS_WINDOWS}>:getstackptr64.masm>"
				"cvar.cpp"
				"jobthread.cpp"
				"keyvaluessystem.cpp"
				"$<${IS_WINDOWS}:processutils.cpp>"
				"$<${IS_POSIX}:processutils_posix.cpp>"
				"random.cpp"
				"vcover.cpp"
				"eventsystem.cpp"
				"$<${IS_PS3}:prx.cpp>"
				"$<${IS_PS3}:prxexport.cpp>"
				"vstrtools.cpp"
			#}
		)
	END_SRC( VSTDLIB_INC_SOURCE_FILES "Source Files" )

	if( ${IS_WINDOWS} )
		set_source_files_properties(
			"coroutine.cpp" PROPERTIES
			COMPILE_FLAGS /RTC
		)
	endif()

	set( VSTDLIB_INC_HEADER_FILES )
	BEGIN_SRC( VSTDLIB_INC_HEADER_FILES "Public Header Files" )
		SRC_GRP(
			SOURCES
			#{
				"${SRCDIR}/public/vstdlib/cvar.h"
				"${SRCDIR}/public/vstdlib/coroutine.h"
				"${SRCDIR}/public/vstdlib/jobthread.h"
				"${SRCDIR}/public/vstdlib/ikeyvaluessystem.h"
				"${SRCDIR}/public/vstdlib/iprocessutils.h"
				"${SRCDIR}/public/tier1/mempool.h"
				"${SRCDIR}/public/vstdlib/random.h"
				"${SRCDIR}/public/vstdlib/vcover.h"
				"${SRCDIR}/public/vstdlib/vstdlib.h"
				"${SRCDIR}/public/vstdlib/ieventsystem.h"
				"${SRCDIR}/public/vstdlib/vstrtools.h"
			#}
		)
	END_SRC( VSTDLIB_INC_HEADER_FILES "Public Header Files" )

	target_sources(
		${target} PRIVATE
		${VSTDLIB_INC_SOURCE_FILES} ${VSTDLIB_INC_HEADER_FILES}
	)
endfunction()
