#=============================================================================
#	base_gcmessages_include.cmake
#
#	Project Script. Must be included AFTER server_base.cmake.
#=============================================================================

include_guard( GLOBAL )

function( target_use_base_gcmessages target proto_outdir )
	target_sources(
		${target} PRIVATE

		"${SHARED_BASE_DIR}/base_gcmessages.cpp"
		"${SHARED_BASE_DIR}/base_gcmessages.h"
	)

	generate_proto(
		TARGET ${target}
		OUT_DIR "${proto_outdir}"
		PROTO_FILES "${SHARED_BASE_DIR}/base_gcmessages.proto"
	)
endfunction()
