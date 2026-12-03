#=============================================================================
#	gcsdk_gcmessages_include.cmake
#
#	Project Script
#=============================================================================

include_guard( GLOBAL )

function( target_use_gcsdk_gcmessages target proto_outdir )
	generate_proto(
		TARGET ${target}
		OUT_DIR "${proto_outdir}"
		PROTO_FILES "${SRCDIR}/gcsdk/gcsdk_gcmessages.proto"
	)
endfunction()

