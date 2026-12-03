#=============================================================================
# parse_shaders.cmake
#
# SanyaSho (2026)
#=============================================================================

include_guard( GLOBAL )

function( create_pch )
	cmake_parse_arguments(
		ARGS
		""
		"INPUT_SOURCE_FILE;INPUT_HEADER_FILE;OUTPUT_PCH_FILE"
		""
		${ARGN}
	)

	#message( STATUS "${ARGS_INPUT_SOURCE_FILE} + ${ARGS_INPUT_HEADER_FILE} => ${ARGS_OUTPUT_PCH_FILE}" )

	if( NOT ARGS_INPUT_SOURCE_FILE OR NOT ARGS_INPUT_HEADER_FILE OR NOT ARGS_OUTPUT_PCH_FILE )
		message( FATAL_ERROR "create_pch requires INPUT_SOURCE_FILE, INPUT_HEADER_FILE and OUTPUT_PCH_FILE set" )
	endif()

	set_property(
		SOURCE "${ARGS_INPUT_SOURCE_FILE}"
		APPEND PROPERTY COMPILE_OPTIONS

		"$<${IS_MSVC}:/Yc${ARGS_INPUT_HEADER_FILE}>"
		"$<${IS_MSVC}:/Fp${ARGS_OUTPUT_PCH_FILE}>"
	)
endfunction()

function( use_pch )
	cmake_parse_arguments(
		ARGS
		""
		"INPUT_HEADER_FILE;INPUT_PCH_FILE"
		"FILES"
		${ARGN}
	)

	#message( STATUS "\"${ARGS_FILES}\" <= ( ${ARGS_INPUT_HEADER_FILE} + ${ARGS_INPUT_PCH_FILE} )" )

	if( NOT ARGS_INPUT_HEADER_FILE OR NOT ARGS_INPUT_PCH_FILE )
		message( FATAL_ERROR "use_pch requires INPUT_HEADER_FILE and INPUT_PCH_FILE set" )
	endif()

	foreach( FILE IN LISTS ARGS_FILES )
		set( FILE_EXPRESSION )
		strip_generator_expressions( FILE FILE_EXPRESSION )

		set_property(
			SOURCE "${FILE}"
			APPEND PROPERTY COMPILE_OPTIONS

			"$<${IS_MSVC}:/Yu${ARGS_INPUT_HEADER_FILE}>"
			"$<${IS_MSVC}:/Fp${ARGS_INPUT_PCH_FILE}>"
		)
	endforeach()
endfunction()

function( no_pch )
	cmake_parse_arguments(
		ARGS
		""
		""
		"FILES"
		${ARGN}
	)

	#message( STATUS "\"${ARGS_FILES}\"" )

	foreach( FILE IN LISTS ARGS_FILES )
		set( FILE_EXPRESSION )
		strip_generator_expressions( FILE FILE_EXPRESSION )

		set_property(
			SOURCE "${FILE}"
			APPEND PROPERTY COMPILE_OPTIONS

			"$<${IS_MSVC}:/Y->"
		)
	endforeach()
endfunction()
