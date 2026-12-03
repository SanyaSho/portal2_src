#=============================================================================
# protobuf_builder.cmake
#
# Link library with Protobuf (platform-dependent)
#=============================================================================

include_guard( GLOBAL )

function( target_use_protobuf target )

	target_include_directories(
		${target} PRIVATE

		"${SRCDIR}/thirdparty/protobuf-2.5.0/src"
	)

	target_link_libraries(
		${target} PRIVATE

		# linux64
		"$<${IS_POSIX}:libprotobuf${_EXTERNAL_STATICLIB_EXT}>"

		# win32
		"$<$<AND:${IS_WINDOWS},$<CONFIG:Release>,${IS_32BIT}>:${SRCDIR}/lib/public/2015/libprotobuf.lib>"
		"$<$<AND:${IS_WINDOWS},$<CONFIG:Debug>,${IS_32BIT}>:${SRCDIR}/lib/public/2015/debug/libprotobuf.lib>"

		# win64
		"$<$<AND:${IS_WINDOWS},$<CONFIG:Release>,${IS_64BIT}>:${SRCDIR}/lib/public/x64/2015/libprotobuf.lib>"
		"$<$<AND:${IS_WINDOWS},$<CONFIG:Debug>,${IS_64BIT}>:${SRCDIR}/lib/public/x64/2015/debug/libprotobuf.lib>"
	)

endfunction()

# Include our custom proto builder
include( "${SRCDIR}/cmake/misc/custom-protobuf-generate.cmake" )

function( generate_proto )

	#set( ENGINE_PROTO_FILES "${SRCDIR}/common/engine_gcmessages.proto" )
	#generate_proto(
	#	TARGET engine
	#	OUT_DIR "${SRCDIR}/engine/generated_proto"
	#	PROTO_FILES ${ENGINE_PROTO_FILES}
	#)

	cmake_parse_arguments(
		PBUILDER_ARGS
		""
		"TARGET;OUT_DIR"
		"PROTO_FILES"
		${ARGN}
	)

	target_include_directories(
		${PBUILDER_ARGS_TARGET} PRIVATE
		"${PBUILDER_ARGS_OUT_DIR}"
		"${SRCDIR}/thirdparty/protobuf-2.5.0/src"
	)

	target_compile_definitions(
		${PBUILDER_ARGS_TARGET} PRIVATE
		PROTOBUF
	)

	set(
		PROTOC_IMPORT_DIRS
		"${SRCDIR}/thirdparty/protobuf-2.5.0/src"
		#--proto_path=$(InputDir)
		"${SRCDIR}/gcsdk"
		"${SRCDIR}/game/shared"
		"${SRCDIR}/game/shared/${BUILD_FOLDER}"
		"${SRCDIR}/common"
	)

	foreach( PROTO_FILE ${PBUILDER_ARGS_PROTO_FILES} )

		if( NOT EXISTS "${PBUILDER_ARGS_OUT_DIR}" )
			file( MAKE_DIRECTORY "${PBUILDER_ARGS_OUT_DIR}" )
		endif()

		protobuf_generate(
			APPEND_PATH
			TARGET ${PBUILDER_ARGS_TARGET}
			LANGUAGE cpp
			OUT_VAR PROTO_SRCS
			PROTOS ${PROTO_FILE}
			IMPORT_DIRS ${PROTOC_IMPORT_DIRS}
			PROTOC_OUT_DIR ${PBUILDER_ARGS_OUT_DIR}
		)

	endforeach()

	target_sources( ${PBUILDER_ARGS_TARGET} PRIVATE ${PBUILDER_ARGS_PROTO_FILES} )
	source_group( "Protobuf Files" FILES ${PBUILDER_ARGS_PROTO_FILES} )

endfunction()
