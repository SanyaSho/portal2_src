#
# dx_proxy_base.vpc
#
# Base script for generating dx_proxy.dll for different
# versions of Microsoft DirectX SDK
#

include_guard( GLOBAL )

function( make_dx_proxy target dx_sdk_ver )
	set( DX_PROXY_EXCLUDE_SOURCE "${SRCDIR}/public/tier0/memoverride.cpp" )
	set( DX_PROXY_EXCLUDE_LIB tier0 tier1 vstdlib )

	set( DX_PROXY_SOURCE_FILES )
	BEGIN_SRC( DX_PROXY_SOURCE_FILES "Source Files" )
		SRC_GRP(
			SOURCES
			#{
				"dx_proxy.cpp"
				"filememcache.cpp"
			#}
		)
	END_SRC( DX_PROXY_SOURCE_FILES "Source Files" )

	set( DX_PROXY_HEADER_FILES )
	BEGIN_SRC( DX_PROXY_HEADER_FILES "Header Files" )
		SRC_GRP(
			SOURCES
			#{
				"${SRCDIR}/common/dx_proxy/dx_proxy.h"
				"dxincludeimpl.h"
				"filememcache.h"
			#}
		)
	END_SRC( DX_PROXY_HEADER_FILES "Header Files" )

	set_target_properties(
		${target} PROPERTIES

		LIBRARY_OUTPUT_DIRECTORY "${CMAKE_BINARY_DIR}/utils/dx_proxy/${target}"
		RUNTIME_OUTPUT_DIRECTORY "${CMAKE_BINARY_DIR}/utils/dx_proxy/${target}"
		ARCHIVE_OUTPUT_DIRECTORY "${CMAKE_BINARY_DIR}/utils/dx_proxy/${target}"
	)

	set_property( GLOBAL PROPERTY ${target}_exclude_source "${DX_PROXY_EXCLUDE_SOURCE}" )
	set_property( GLOBAL PROPERTY ${target}_exclude_lib "${DX_PROXY_EXCLUDE_LIB}" )

	target_sources( ${target} PRIVATE ${DX_PROXY_SOURCE_FILES} ${DX_PROXY_HEADER_FILES} )

	target_compile_definitions( ${target} PRIVATE DX_PROXY_EXPORTS ${dx_sdk_ver} )

endfunction()