#-----------------------------------------------------------------------------
#	resourcefile
#
#	Project Script
#-----------------------------------------------------------------------------

cmake_minimum_required( VERSION 3.20 FATAL_ERROR )

set( RESOURCEFILES_SOURCE_FILES )
BEGIN_SRC( RESOURCEFILES_SOURCE_FILES "Source Files" )
	SRC_GRP(
		SOURCES
		#{
			"resourcedictionary.cpp"
			"resourcefile.cpp"
			"resourceintrospection.cpp"
			"resourcestream.cpp"
		#}
	)
END_SRC( RESOURCEFILES_SOURCE_FILES "Source Files" )

# TODO: VPC should keep the schproj2 in sync with this
BEGIN_SRC( RESOURCEFILES_SOURCE_FILES "Schema Headers" )
	SRC_GRP(
		SOURCES
		#{
			"${SRCDIR}/public/resourcefile/schema/particles.g.h"
			"${SRCDIR}/public/resourcefile/schema/resourceextreflist.g.h"
			"${SRCDIR}/public/resourcefile/schema/resourceidlist.g.h"
			"${SRCDIR}/public/resourcefile/schema/sheet.g.h"
		#}
	)
END_SRC( RESOURCEFILES_SOURCE_FILES "Schema Headers" )

BEGIN_SRC( RESOURCEFILES_SOURCE_FILES "Schema Script" )
	SRC_GRP(
		SOURCES
		#{
			"resourcefile.schproj2"
		#}
	)
END_SRC( RESOURCEFILES_SOURCE_FILES "Schema Script" )

set( RESOURCEFILES_HEADER_FILES )
BEGIN_SRC( RESOURCEFILES_HEADER_FILES "Public Header Files" )
	SRC_GRP(
		SOURCES
		#{
			"${SRCDIR}/public/resourcefile/schema.h"

			"${SRCDIR}/public/resourcefile/resourcedictionary.h"
			"${SRCDIR}/public/resourcefile/resourcefile.h"
			"${SRCDIR}/public/resourcefile/resourceintrospection.h"
			"${SRCDIR}/public/resourcefile/resourcestream.h"
			"${SRCDIR}/public/resourcefile/resourcetype.h"
		#}
	)
END_SRC( RESOURCEFILES_HEADER_FILES "Public Header Files" )

add_object(
	TARGET resourcefile
	STATIC
	SOURCES ${RESOURCEFILES_SOURCE_FILES} ${RESOURCEFILES_HEADER_FILES}
)

target_include_directories(
	resourcefile PRIVATE

	"${SRCDIR}/public/tier2"
)

##
## TODO - resourcefile.vpc
##

#$Configuration
#{
#	$PreBuildEvent
#	{
#//		$CommandLine	"schemacompiler -schproj resourcefile.schproj2" "/n" "$BASE"
#	}
#}
