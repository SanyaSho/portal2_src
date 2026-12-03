#-----------------------------------------------------------------------------
#	meshutils
#
#	Project Script
#-----------------------------------------------------------------------------

cmake_minimum_required( VERSION 3.20 FATAL_ERROR )

set( MESHUTILS_SOURCE_FILES )
BEGIN_SRC( MESHUTILS_SOURCE_FILES "Source Files" )
	SRC_GRP(
		SOURCES
		#{
			"atlas.cpp"
			"clipmesh.cpp"
			"convexhull.cpp"
			"mesh.cpp"
			"simplify.cpp"
			"vertexops.cpp"
			"uvparam.cpp"
		#}
	)
END_SRC( MESHUTILS_SOURCE_FILES "Source Files" )

BEGIN_SRC( MESHUTILS_SOURCE_FILES "External Source Files" )
	SRC_GRP(
		SOURCES
		#{
			"${SRCDIR}/public/interpolatortypes.cpp"
		#}
	)
END_SRC( MESHUTILS_SOURCE_FILES "External Source Files" )

set( MESHUTILS_HEADER_FILES )
BEGIN_SRC( MESHUTILS_HEADER_FILES "Public Header Files" )
	SRC_GRP(
		SOURCES
		#{
			"${SRCDIR}/public/meshutils/simplify.h"
			"${SRCDIR}/public/meshutils/mesh.h"
		#}
	)
END_SRC( MESHUTILS_HEADER_FILES "Public Header Files" )

add_object(
	TARGET meshutils
	STATIC
	SOURCES ${MESHUTILS_SOURCE_FILES} ${MESHUTILS_HEADER_FILES}
)

target_include_directories(
	meshutils PRIVATE

	"${SRCDIR}/public/meshutils"
)
