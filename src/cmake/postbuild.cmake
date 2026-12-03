#=============================================================================
# postbuild.cmake
#
# $
#=============================================================================

include_guard( GLOBAL )

function( target_strip_symbols target )

	if( ${IS_LINUX} )
		add_custom_command(
			TARGET ${target} POST_BUILD
			COMMAND ${CMAKE_OBJCOPY} --only-keep-debug "$<TARGET_FILE:${target}>" "$<TARGET_FILE:${target}>.dbg"
			COMMAND ${CMAKE_STRIP} --strip-debug "$<TARGET_FILE:${target}>"
			COMMAND ${CMAKE_OBJCOPY} --add-gnu-debuglink="$<TARGET_FILE:${target}>.dbg" "$<TARGET_FILE:${target}>"
		)

		set_property(
			TARGET ${target}
			APPEND PROPERTY ADDITIONAL_CLEAN_FILES "$<TARGET_FILE:${target}>.dbg"
		)
	endif()

endfunction()
