#=============================================================================
#	steammessages_include.cmake
#
#	Project Script
#=============================================================================

include_guard( GLOBAL )

function( target_use_steammessages target proto_outdir )
	generate_proto(
		TARGET ${target}
		OUT_DIR "${proto_outdir}"
		PROTO_FILES "${SRCDIR}/gcsdk/steammessages.proto"
	)
endfunction()

