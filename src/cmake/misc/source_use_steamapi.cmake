#=============================================================================
# source_use_steamapi.cmake
#
# Link library with SteamAPI (platform-dependent)
#=============================================================================

include_guard( GLOBAL )

if( ${NO_STEAM} )
	message( "WARNING: target_use_steamapi is disabled by NO_STEAM" )
	return()
endif()

set( STEAM_API_INCLUDES "${SRCDIR}/public/steam" )

function( target_use_steamapi target )

	set(
		STEAM_API_HEADER_FILES

		"${STEAM_API_INCLUDES}/isteamapplist.h"
		"${STEAM_API_INCLUDES}/isteamapps.h"
		"${STEAM_API_INCLUDES}/isteamappticket.h"
		"${STEAM_API_INCLUDES}/isteamclient.h"
		"${STEAM_API_INCLUDES}/isteamcontroller.h"
		"${STEAM_API_INCLUDES}/isteamfriends.h"
		"${STEAM_API_INCLUDES}/isteamgamecoordinator.h"
		"${STEAM_API_INCLUDES}/isteamgameserver.h"
		"${STEAM_API_INCLUDES}/isteamgameserverstats.h"
		"${STEAM_API_INCLUDES}/isteamgamestats.h"
		"${STEAM_API_INCLUDES}/isteamhtmlsurface.h"
		"${STEAM_API_INCLUDES}/isteamhttp.h"
		"${STEAM_API_INCLUDES}/isteaminventory.h"
		"${STEAM_API_INCLUDES}/isteammasterserverupdater.h"
		"${STEAM_API_INCLUDES}/isteammatchmaking.h"
		"${STEAM_API_INCLUDES}/isteammusic.h"
		"${STEAM_API_INCLUDES}/isteammusicremote.h"
		"${STEAM_API_INCLUDES}/isteamnetworking.h"
		"${STEAM_API_INCLUDES}/isteamps3overlayrenderer.h"
		"${STEAM_API_INCLUDES}/isteamremotestorage.h"
		"${STEAM_API_INCLUDES}/isteamscreenshots.h"
		"${STEAM_API_INCLUDES}/isteamugc.h"
		"${STEAM_API_INCLUDES}/isteamunifiedmessages.h"
		"${STEAM_API_INCLUDES}/isteamuser.h"
		"${STEAM_API_INCLUDES}/isteamuserstats.h"
		"${STEAM_API_INCLUDES}/isteamutils.h"
		"${STEAM_API_INCLUDES}/isteamvideo.h"
		"${STEAM_API_INCLUDES}/matchmakingtypes.h"
		"${STEAM_API_INCLUDES}/steam_api.h"
		"${STEAM_API_INCLUDES}/steam_api.json"
		"${STEAM_API_INCLUDES}/steam_api_flat.h"
		"${STEAM_API_INCLUDES}/steam_api_interop.cs"
		"${STEAM_API_INCLUDES}/steam_gameserver.h"
		"${STEAM_API_INCLUDES}/steamclientpublic.h"
		"${STEAM_API_INCLUDES}/steamencryptedappticket.h"
		"${STEAM_API_INCLUDES}/steamhttpenums.h"
		"${STEAM_API_INCLUDES}/steamps3params.h"
		"${STEAM_API_INCLUDES}/steamtypes.h"
		"${STEAM_API_INCLUDES}/steamuniverse.h"
	)

	target_sources(
		${target} PRIVATE

		${STEAM_API_HEADER_FILES}
	)

	source_group(
		"Header Files//SteamAPI"
		FILES
		${STEAM_API_HEADER_FILES}
	)

	target_link_libraries(
		${target} PRIVATE

		# linux32 / osx32
		"$<$<AND:${IS_POSIX},${IS_32BIT}>:${LIBPUBLIC}/libsteam_api${_EXTERNAL_IMPLIB_EXT}>"

		# linux64 / osx64
		"$<$<AND:${IS_POSIX},${IS_64BIT}>:${LIBPUBLIC}/libsteam_api${_EXTERNAL_IMPLIB_EXT}>"

		# win32
		"$<$<AND:${IS_WINDOWS},${IS_32BIT}>:${LIBPUBLIC}/steam_api${_EXTERNAL_IMPLIB_EXT}>"

		# win64
		"$<$<AND:${IS_WINDOWS},${IS_64BIT}>:${LIBPUBLIC}/steam_api64${_EXTERNAL_IMPLIB_EXT}>"
	)

	target_include_directories(
		${target} PRIVATE

		"${STEAM_API_INCLUDES}"
	)

endfunction()
