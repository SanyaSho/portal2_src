#=============================================================================
#	gcsdk_game_include.cmake
#
#	Project Script
#=============================================================================

include_guard( GLOBAL )

function( target_use_gcsdk target proto_outdir )
	generate_proto(
		TARGET ${target}
		OUT_DIR "${proto_outdir}"
		PROTO_FILES "${SRCDIR}/gcsdk/steammessages.proto"
	)

	target_include_directories(
		${target} PRIVATE

		"${SRCDIR}/gcsdk/steamextra"
	)

	target_link_libraries(
		${target} PRIVATE

		gcsdk
	)

	target_use_protobuf( ${target} )
endfunction()
