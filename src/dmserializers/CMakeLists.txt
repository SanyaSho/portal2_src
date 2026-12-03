#-----------------------------------------------------------------------------
#	dmserializers
#
#	Project Script
#-----------------------------------------------------------------------------

cmake_minimum_required( VERSION 3.20 FATAL_ERROR )

set( DMSERIALIZERS_SOURCE_FILES )
BEGIN_SRC( DMSERIALIZERS_SOURCE_FILES "Source Files" )
	SRC_GRP(
		SOURCES
		#{
			"dmebaseimporter.cpp"
			"dmserializers.cpp"
			"importactbusy.cpp"
			"importcommentary.cpp"
			"importkeyvaluebase.cpp"
			"importmks.cpp"
			"importsfmv1.cpp"
			"importsfmv2.cpp"
			"importsfmv3.cpp"
			"importsfmv4.cpp"
			"importsfmv5.cpp"
			"importsfmv6.cpp"
			"importsfmv7.cpp"
			"importsfmv8.cpp"
			"importsfmv9.cpp"
			"importtex.cpp"
			"importvmf.cpp"
			"importvmt.cpp"
		#}
	)
END_SRC( DMSERIALIZERS_SOURCE_FILES "Source Files" )

set( DMSERIALIZERS_HEADER_FILES )
BEGIN_SRC( DMSERIALIZERS_HEADER_FILES "Header Files" )
	SRC_GRP(
		SOURCES
		#{
			"dmebaseimporter.h"
			"dmserializers.h"
			"${SRCDIR}/public/dmserializers/idmserializers.h"
			"importkeyvaluebase.h"
		#}
	)
END_SRC( DMSERIALIZERS_HEADER_FILES "Header Files" )

add_object(
	TARGET dmserializers
	STATIC
	SOURCES ${DMSERIALIZERS_SOURCE_FILES} ${DMSERIALIZERS_HEADER_FILES}
)

target_compile_definitions(
	dmserializers PRIVATE

	DMSERIALIZERS_LIB
)
