#-----------------------------------------------------------------------------
# FORCEINCLUDE.CMAKE
#
# SanyaSho (2026)
#-----------------------------------------------------------------------------

include_guard( GLOBAL )

function( target_force_include target vis file )
	target_compile_options(
		${target} ${vis}

		"$<${IS_WINDOWS}:/FI ${file}>"
		"$<${IS_POSIX}:-include ${file}>"
	)
endfunction()
