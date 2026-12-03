#-----------------------------------------------------------------------------
# projects.cmake
#
# $
#-----------------------------------------------------------------------------

include_guard( GLOBAL )

# Set of helper functions to add defintions/options/libs for each target in a filtered way
function( add_compile_definitions_filtered target definitions )
	foreach( additional_definition IN LISTS ${definitions} )
		set( SHOULD_EXCLUDE 0 )

		get_property( ${target}_exclude_compile_definitions GLOBAL PROPERTY ${target}_exclude_compile_definitions )

		# Define an empty exclude list if one isn't defined
		if( NOT DEFINED "${target}_exclude_compile_definitions" )
			set( "${target}_exclude_compile_definitions" )
		endif()

		# Exclude the compile definition if target defines an exclude list
		foreach( exclude IN LISTS "${target}_exclude_compile_definitions" )
			set( exclude_expression )
			strip_generator_expressions( exclude exclude_expression )

			#if( ${exclude_expression} )
				if( ${additional_definition} STREQUAL ${exclude} )
					set( SHOULD_EXCLUDE 1 )
					break()
				endif()
			#endif()
		endforeach()

		if( NOT ${SHOULD_EXCLUDE} )
			target_compile_definitions( ${target} PRIVATE ${additional_definition} )
		endif()
	endforeach()
endfunction()

function( add_compile_options_filtered target options )
	foreach( additional_option IN LISTS ${options} )
		set( SHOULD_EXCLUDE 0 )

		get_property( ${target}_exclude_compile_options GLOBAL PROPERTY ${target}_exclude_compile_options )

		# Define an empty exclude list if one isn't defined
		if( NOT DEFINED "${target}_exclude_compile_options" )
			set( "${target}_exclude_compile_options" )
		endif()

		# Exclude the compile options if target defines an exclude list
		foreach( exclude IN LISTS "${target}_exclude_compile_options" )
			set( exclude_expression )
			strip_generator_expressions( exclude exclude_expression )

			if( ${exclude_expression} )
				if( ${additional_option} STREQUAL ${exclude} )
					set( SHOULD_EXCLUDE 1 )
					break()
				endif()
			endif()
		endforeach()

		if( NOT ${SHOULD_EXCLUDE} )
			target_compile_options( ${target} PRIVATE "$<$<COMPILE_LANGUAGE:C,CXX>:${additional_option}>" )
		endif()
	endforeach()
endfunction()

function( add_sources_filtered target sources )
	foreach( additional_source IN LISTS ${sources} )
		set( SHOULD_EXCLUDE 0 )

		get_property( ${target}_exclude_source GLOBAL PROPERTY ${target}_exclude_source )

		# Define an empty exclude list if one isn't defined
		if( NOT DEFINED "${target}_exclude_source" )
			set( "${target}_exclude_source" )
		endif()

		# Exclude the source if target defines an exclude list
		foreach( exclude IN LISTS "${target}_exclude_source" )
			set( exclude_expression )
			strip_generator_expressions( exclude exclude_expression )

			if( ${exclude_expression} )
				if( ${additional_source} STREQUAL ${exclude} )
					set( SHOULD_EXCLUDE 1 )
					break()
				endif()
			endif()
		endforeach()

		if( NOT ${SHOULD_EXCLUDE} )
			target_sources( ${target} PRIVATE ${additional_source} )
		endif()
	endforeach()
endfunction()

function( add_include_dirs_filtered target includes )
	foreach( additional_include_dir IN LISTS ${includes} )
		set( SHOULD_EXCLUDE 0 )

		get_property( ${target}_exclude_include_dirs GLOBAL PROPERTY ${target}_exclude_include_dirs )

		# Define an empty exclude list if one isn't defined
		if( NOT DEFINED "${target}_exclude_include_dirs" )
			set( "${target}_exclude_include_dirs" )
		endif()

		# Exclude the source if target defines an exclude list
		foreach( exclude IN LISTS "${target}_exclude_include_dirs" )
			set( exclude_expression )
			strip_generator_expressions( exclude exclude_expression )

			if( ${exclude_expression} )
				if( ${additional_include_dir} STREQUAL ${exclude} )
					set( SHOULD_EXCLUDE 1 )
					break()
				endif()
			endif()
		endforeach()

		if( NOT ${SHOULD_EXCLUDE} )
			target_include_directories( ${target} PRIVATE ${additional_include_dir} )
		endif()
	endforeach()
endfunction()

function( add_libraries_filtered target libraries )
	foreach( additional_lib IN LISTS ${libraries} )
		set( SHOULD_EXCLUDE 0 )

		get_property( ${target}_exclude_lib GLOBAL PROPERTY ${target}_exclude_lib )

		# Define an empty exclude list if one isn't defined
		if( NOT DEFINED "${target}_exclude_lib" )
			set( "${target}_exclude_lib" )
		endif()

		# Exclude the lib if target defines an exclude list
		foreach( exclude IN LISTS "${target}_exclude_lib" )
			set( exclude_expression )
			strip_generator_expressions( exclude exclude_expression )

			if( ${exclude_expression} )
				if( ${additional_lib} STREQUAL ${exclude} )
					set( SHOULD_EXCLUDE 1 )
					break()
				endif()
			endif()
		endforeach()

		if( NOT ${SHOULD_EXCLUDE} )
			get_target_property( libraries ${target} LINK_LIBRARIES )
			# Don't bother adding it if the target already links it manually
			foreach( lib IN LISTS libraries )
				if( ${additional_lib} STREQUAL ${lib} )
					set( SHOULD_EXCLUDE 1 )
					break()
				endif()
			endforeach()
		endif()

		if( NOT ${SHOULD_EXCLUDE} )
			target_link_libraries( ${target} PRIVATE ${additional_lib} )
		endif()
	endforeach()
endfunction()

function( add_dependency_filtered target dependency )
	if( NOT ${target} STREQUAL "${dependency}" ) # Don't link to the same library
		add_dependencies( ${target} ${dependency} )
	endif()
endfunction()

# Store all targets in a variable name ( See: https://stackoverflow.com/questions/37434946/how-do-i-iterate-over-all-cmake-targets-programmatically/62311397#62311397 )
macro( get_all_targets_recursive targets dir )
    get_property( subdirectories DIRECTORY ${dir} PROPERTY SUBDIRECTORIES )

    foreach( subdir ${subdirectories} )
        get_all_targets_recursive( ${targets} ${subdir} )
    endforeach()

    get_property( current_targets DIRECTORY ${dir} PROPERTY BUILDSYSTEM_TARGETS )
    list( APPEND ${targets} ${current_targets} )
endmacro()

function( get_all_targets var )
    set( targets )
    get_all_targets_recursive( targets ${CMAKE_CURRENT_SOURCE_DIR} )
    set( ${var} ${targets} PARENT_SCOPE )
endfunction()
