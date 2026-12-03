include_guard( GLOBAL )

function( include_matchmaking target GAMENAME )
	target_include_directories(
		${target} PRIVATE

		${SRCDIR}/gcsdk/steamextra
		$<$<NOT:${DEMO}>:${SRCDIR}/common/xlast_${GAMENAME}>
		$<${DEMO}:${SRCDIR}/common/xlast_${GAMENAME}_demo>
	)

	target_compile_definitions(
		${target} PRIVATE

		NO_STRING_T
		VECTOR
		VERSION_SAFE_STEAM_API_INTERFACES
		PROTECTED_THINGS_ENABLE
		NO_STEAM_GAMECOORDINATOR

		$<$<NOT:${IS_PS3}>:strncpy=use_Q_strncpy_instead;_snprintf=use_Q_snprintf_instead>
	)

	if( ${XDKINSTALLED} )
		target_link_directories(
			${target} PRIVATE

			${XEDKDIR}/lib/win32/vs2010 # $VS2010
		)
	endif()

	target_link_libraries(
		${target} PRIVATE

		#$<${IS_WINDOWS}:d3d9> # ???
		#$<$<AND:${IS_WINDOWS},${XDKINSTALLED}>:xgraphics;xmaencoder> # ???
		$<${IS_OSX}:iconv>

		$<${IS_WINDOWS}:wsock32;ws2_32;wininet>
		$<${IS_PS3}:net_stub;netctl_stub>

		$<$<AND:$<CONFIG:Debug>,${IS_X360}>:xaudiod2;Xhvd2;xmpd>
		$<$<AND:$<CONFIG:Release>,${IS_X360}>:xaudio2;Xhv2;xmp>

		mathlib
		tier2
		tier3
		#steam_api [ ( $WIN32 || $POSIX || $PS3 ) && !$NO_STEAM ]
		$<$<NOT:$<OR:${IS_X360},${IS_PS3}>>:gcsdk>
	)

	target_use_steamapi( ${target} )
endfunction()
