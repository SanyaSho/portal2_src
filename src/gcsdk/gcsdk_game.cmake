#-----------------------------------------------------------------------------
#	gcsdk
#
#	Project Script
#-----------------------------------------------------------------------------

include_guard( GLOBAL )

include( "steammessages_include.cmake" )
include( "gcsdk_gcmessages_include.cmake" )

set( GENERATED_PROTO_DIR "${SRCDIR}/gcsdk/generated_proto" )

set( GCSDK_GAME_SOURCE_FILES )
BEGIN_SRC( GCSDK_GAME_SOURCE_FILES "Source Files" )
	SRC_GRP(
		SOURCES
		#{
			"stdafx.cpp"

			"gcclient.cpp"
			"gcconstants.cpp"
			"gclogger.cpp"
			"gcmsg.cpp"
			"gcsystemmsgs.cpp"
			"job.cpp"
			"jobmgr.cpp"
			"jobtime.cpp"
			"messagelist.cpp"
			"msgprotobuf.cpp"
			"netpacket.cpp"
			"netpacketpool.cpp"
			"protobufsharedobject.cpp"
			"sharedobject.cpp"
			"sharedobjectcache.cpp"
			"gcclient_sharedobjectcache.cpp"
			"string_misc.cpp"

			"steamextra/misc.cpp"
			"steamextra/rtime.cpp"
			"steamextra/steamid.cpp"
			"steamextra/tier1/hashglobals.cpp"
			"steamextra/tier1/tsmempool.cpp"
			"steamextra/tier1/tsmultimempool.cpp"
		#}
	)
END_SRC( GCSDK_GAME_SOURCE_FILES "Source Files" )

set( GCSDK_GAME_HEADER_FILES )
BEGIN_SRC( GCSDK_GAME_HEADER_FILES "Header Files" )
	SRC_GRP(
		SOURCES
		#{
			"stdafx.h"

			"${SRCDIR}/public/gcsdk/enumutils.h"
			"${SRCDIR}/public/gcsdk/gcclient.h"
			"${SRCDIR}/public/gcsdk/gcclientsdk.h"
			"${SRCDIR}/public/gcsdk/gcconstants.h"
			"${SRCDIR}/public/gcsdk/gclogger.h"
			"${SRCDIR}/public/gcsdk/gcclientjob.h"
			"${SRCDIR}/public/gcsdk/gcmsg.h"
			"${SRCDIR}/public/gcsdk/gcsdk.h"
			"${SRCDIR}/public/gcsdk/gcschema.h"
			"${SRCDIR}/public/gcsdk/gcsession.h"
			"${SRCDIR}/public/gcsdk/gcsystemmsgs.h"
			"${SRCDIR}/public/gcsdk/job.h"
			"${SRCDIR}/public/gcsdk/jobmgr.h"
			"${SRCDIR}/public/gcsdk/jobtime.h"
			"${SRCDIR}/public/gcsdk/messagelist.h"
			"${SRCDIR}/public/gcsdk/msgbase.h"
			"${SRCDIR}/public/gcsdk/netpacket.h"
			"${SRCDIR}/public/gcsdk/msgprotobuf.h"
			"${SRCDIR}/public/gcsdk/netpacketpool.h"
			"${SRCDIR}/public/gcsdk/protobufsharedobject.h"
			"${SRCDIR}/public/gcsdk/refcount.h"
			"${SRCDIR}/public/gcsdk/sharedobject.h"
			"${SRCDIR}/public/gcsdk/sharedobjectcache.h"
			"${SRCDIR}/public/gcsdk/gcclient_sharedobjectcache.h"
			"${SRCDIR}/public/gcsdk/string_misc.h"

			"steamextra/clientenums.h"
			"steamextra/misc.h"
			"steamextra/rtime.h"
			"steamextra/gamecoordinator/igamecoordinator.h"
			"steamextra/gamecoordinator/igamecoordinatorhost.h"
			"steamextra/gamecoordinator/igcsqlquery.h"
			"steamextra/gamecoordinator/igcsqlresultsetlist.h"
			"steamextra/steam/isteamgamecoordinator.h"
			"steamextra/tier0/t0constants.h"
			"steamextra/tier1/pearsonshash.h"
			"steamextra/tier1/tsmempool.h"
			"steamextra/tier1/tsmultimempool.h"
		#}
	)
END_SRC( GCSDK_GAME_HEADER_FILES "Header Files" )

set(
	GCSDK_GAME_EXCLUDE_SOURCES

	# turn off the debug check for the debug build
	"${SRCDIR}/common/debug_lib_check.cpp"
)

add_object(
	TARGET gcsdk
	STATIC
	EXCLUDE_SOURCES ${GCSDK_GAME_EXCLUDE_SOURCES}
	SOURCES ${GCSDK_GAME_SOURCE_FILES} ${GCSDK_GAME_HEADER_FILES}
)

target_precompile_headers(
	gcsdk
	PRIVATE "stdafx.h"
)

target_include_directories(
	gcsdk PRIVATE

	"${SRCDIR}/gcsdk"

	"${SRCDIR}/gcsdk/steamextra"
	"${SRCDIR}"
	"${SRCDIR}/public/gcsdk"
)

target_use_steammessages( gcsdk "${GENERATED_PROTO_DIR}" )
target_use_gcsdk_gcmessages( gcsdk "${GENERATED_PROTO_DIR}" )
