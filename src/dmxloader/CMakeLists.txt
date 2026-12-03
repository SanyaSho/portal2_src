#-----------------------------------------------------------------------------
#	dmxloader
#
#	Project Script
#-----------------------------------------------------------------------------

cmake_minimum_required( VERSION 3.20 FATAL_ERROR )

set( DMXLOADER_SOURCE_FILES )
BEGIN_SRC( DMXLOADER_SOURCE_FILES "Source Files" )
	SRC_GRP(
		SOURCES
		#{
			"dmxattribute.cpp"
			"dmxelement.cpp"
			"dmxloader.cpp"
			"dmxloadertext.cpp"
			"dmxserializationdictionary.cpp"

			"utlsoacontainer_serialization.cpp"
		#}
	)
END_SRC( DMXLOADER_SOURCE_FILES "Source Files" )

set( DMXLOADER_HEADER_FILES )
BEGIN_SRC( DMXLOADER_HEADER_FILES "Header Files" )
	SRC_GRP(
		SOURCES
		#{
			"dmxserializationdictionary.h"
		#}
	)
END_SRC( DMXLOADER_HEADER_FILES "Header Files" )

BEGIN_SRC( DMXLOADER_HEADER_FILES "Interface" )
	SRC_GRP(
		SOURCES
		#{
			"${SRCDIR}/public/dmxloader/dmxattribute.h"
			"${SRCDIR}/public/dmxloader/dmxelement.h"
			"${SRCDIR}/public/dmxloader/dmxloader.h"

			"${SRCDIR}/public/dmxloader/utlsoacontainer_serialization.h"
		#}
	)
END_SRC( DMXLOADER_HEADER_FILES "Interface" )

add_object(
	TARGET dmxloader
	STATIC
	SOURCES ${DMXLOADER_SOURCE_FILES} ${DMXLOADER_HEADER_FILES}
)

target_compile_definitions(
	dmxloader PRIVATE

	DMXLOADER_LIB
)