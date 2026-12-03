#-----------------------------------------------------------------------------
#	responserules_runtime
#
#	Project Script
#-----------------------------------------------------------------------------

cmake_minimum_required( VERSION 3.20 FATAL_ERROR )

set( RESPONSERULES_RUNTIME_SOURCE_FILES )
BEGIN_SRC( RESPONSERULES_RUNTIME_SOURCE_FILES "Source Files" )
	SRC_GRP(
		SOURCES
		#{
			"rrrlib.cpp"
			"response_types.cpp"
			"response_types_internal.cpp"
			"response_system.cpp"
			"rr_speechconcept.cpp"
			"rr_response.cpp"
			"criteriaset.cpp"
		#}
	)
END_SRC( RESPONSERULES_RUNTIME_SOURCE_FILES "Source Files" )

set( RESPONSERULES_RUNTIME_HEADER_FILES )
BEGIN_SRC( RESPONSERULES_RUNTIME_HEADER_FILES "Header Files" )
	SRC_GRP(
		SOURCES
		#{
			"${SRCDIR}/public/responserules/response_types.h"
			"${SRCDIR}/public/responserules/response_host_interface.h"
			"${SRCDIR}/public/responserules/rr_speechconcept.h"
			"${SRCDIR}/common/responserules/response_types_internal.h"
			"${SRCDIR}/responserules/responserules_cli/response_system.h"
			"rrbase.h"
		#}
	)
END_SRC( RESPONSERULES_RUNTIME_HEADER_FILES "Header Files" )

BEGIN_SRC( RESPONSERULES_RUNTIME_HEADER_FILES "Public Header Files" )
	SRC_GRP(
		SOURCES
		#{
			"${SRCDIR}/public/tier2/interval.h"
		#}
	)
END_SRC( RESPONSERULES_RUNTIME_HEADER_FILES "Public Header Files" )

add_object(
	TARGET responserules_runtime
	STATIC
	SOURCES ${RESPONSERULES_RUNTIME_SOURCE_FILES} ${RESPONSERULES_RUNTIME_HEADER_FILES}
)

target_include_directories(
	responserules_runtime PRIVATE

	"${SRCDIR}/public"
)
