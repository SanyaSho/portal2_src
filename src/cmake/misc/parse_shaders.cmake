#=============================================================================
# parse_shaders.cmake
#
# SanyaSho (2024)
#=============================================================================

include_guard( GLOBAL )

function( compile_shader )
	cmake_parse_arguments(
		ARGS
		"DYNAMIC;FXC20;FXC30"
		"TARGET;WORKING_DIRECTORY"
		"FILE;COMPILE_FLAGS;GAME"
		${ARGN}
	)

	#message( STATUS "DYNAMIC: ${ARGS_DYNAMIC}" )
	#message( STATUS "FXC20: ${ARGS_FXC20}" )
	#message( STATUS "FXC30: ${ARGS_FXC30}" )
	#message( STATUS "TARGET: ${ARGS_TARGET}" )
	#message( STATUS "WORKING_DIRECTORY: ${ARGS_WORKING_DIRECTORY}" )
	#message( STATUS "FILE: ${ARGS_FILE}" )
	#message( STATUS "COMPILE_FLAGS: ${ARGS_COMPILE_FLAGS}" )

	if( NOT ARGS_FILE )
		return()
	endif()

	if( NOT ARGS_GAME )
		set( ARGS_GAME "hl2" )
	endif()

	if( ${IS_WINDOWS} )
		set( SHADERCOMPILE_EXE "${SRCDIR}/materialsystem/stdshaders/shadercompile_bin/ShaderCompile.exe" )
	elseif( ${IS_LINUX} )
		set( SHADERCOMPILE_EXE "wine;${SRCDIR}/materialsystem/stdshaders/shadercompile_bin/ShaderCompile.exe" )
	endif()

	if( ARGS_FXC20 )
		string( REPLACE "2x" "20b" FILE_FIXED "${ARGS_FILE}" ) # ps2x -> ps20b

		set( SHADERGROUP "ps20b")
		set( SHADERVERSION "-ver 20b" )
	elseif( ARGS_FXC30 )
		string( REPLACE "20b" "30" FILE_FIXED "${ARGS_FILE}" ) # ps20b -> ps30
		string( REPLACE "20" "30" FILE_FIXED "${FILE_FIXED}" ) # ps20  -> ps30

		set( SHADERGROUP "ps30")
		set( SHADERVERSION "-ver 30" )
	endif()


	set( FILE_FULL "${ARGS_WORKING_DIRECTORY}/${ARGS_FILE}" )


	set( FILE_FIXED_WLE )
	get_filename_component( FILE_FIXED_WLE ${FILE_FIXED} NAME_WLE )
	set( OUT_FILE "${ARGS_WORKING_DIRECTORY}/include/${FILE_FIXED_WLE}.inc" )

	# HACK!
	string( REPLACE " " ";" SHADERVERSION "${SHADERVERSION}" )
	string( REPLACE " " ";" ARGS_COMPILE_FLAGS "${ARGS_COMPILE_FLAGS}" )

	add_custom_command(
		OUTPUT ${OUT_FILE}

		COMMAND ${SHADERCOMPILE_EXE}

		ARGS ${SHADERVERSION} -shaderpath ${ARGS_WORKING_DIRECTORY} ${ARGS_COMPILE_FLAGS} ${FILE_FULL}

		DEPENDS ${FILE_FULL}

		WORKING_DIRECTORY ${ARGS_WORKING_DIRECTORY}

		COMMENT "Compiling shader file ${ARGS_FILE}..."

		VERBATIM
		USES_TERMINAL
	)

	target_sources( ${ARGS_TARGET} PRIVATE ${OUT_FILE} )
	source_group( "Shaders//Compiled (${SHADERGROUP})" FILES ${OUT_FILE} )

	# INSTALL
	set( FILE_INSTALL_WLE )
	get_filename_component( FILE_INSTALL_WLE ${FILE_FIXED} NAME_WLE )
	set( INSTALL_FILE "${ARGS_WORKING_DIRECTORY}/shaders/fxc/${FILE_INSTALL_WLE}.vcs" )

	install(
		FILES ${INSTALL_FILE}
		DESTINATION "${GAMEDIR}/${ARGS_GAME}/shaders/fxc"
		OPTIONAL
	)
endfunction()

function( parse_shaders )
	return()

	cmake_parse_arguments(
		ARGS
		"DYNAMIC;FXC20;FXC30"
		"TARGET;WORKING_DIRECTORY"
		"FILE;GAME"
		${ARGN}
	)

	if( NOT ARGS_FILE )
		return()
	endif()

	if( ((NOT ARGS_FXC20) AND (NOT ARGS_FXC30)) OR (ARGS_FXC20 AND ARGS_FXC30) )
		message( FATAL_ERROR "Unknown combo of arguments for ${ARGS_FILE}" )
	endif()

	message( STATUS "[${ARGS_TARGET}] Parsing shader list..." )

	# Example line 1: lava_ps2x.fxc
	# Example line 2: lava_ps2x.fxc="-force30"
	file( STRINGS "${ARGS_FILE}" SHADERS REGEX "^([A-Za-z0-9_-]+.fxc)(=\"(.*)\")?$" )
	foreach( LINE IN LISTS SHADERS )

		# Just to make a CMAKE_MATCH_ list
		if( ${LINE} MATCHES "^([A-Za-z0-9_-]+.fxc)(=\"(.*)\")?$" )
			# CMAKE_MATCH_1 (group 1) will be full file name (with extension)
			# CMAKE_MATCH_2 (group 2) will be a additional command args (with ="") (empty if not set)
			# CMAKE_MATCH_3 (group 3) will be a additional command args (empty if not set)

			target_sources( ${ARGS_TARGET} PRIVATE "${ARGS_WORKING_DIRECTORY}/${CMAKE_MATCH_1}" )
			source_group( "Shaders" FILES "${ARGS_WORKING_DIRECTORY}/${CMAKE_MATCH_1}" )

			set( IS_DYNAMIC )
			if( ARGS_DYNAMIC )
				set( IS_DYNAMIC DYNAMIC )
			endif()

			if( ARGS_FXC20 )
				set( SHADER_TYPE FXC20 )
			elseif( ARGS_FXC30 )
				set( SHADER_TYPE FXC30 )
			endif()

			compile_shader(
				${IS_DYNAMIC}
				${SHADER_TYPE}
				TARGET "${ARGS_TARGET}"
				WORKING_DIRECTORY "${ARGS_WORKING_DIRECTORY}"
				FILE ${CMAKE_MATCH_1}
				COMPILE_FLAGS ${CMAKE_MATCH_3}
				GAME ${ARGS_GAME}
			)
		endif()

	endforeach()

	message( STATUS "[${ARGS_TARGET}] DONE!" )
endfunction()
