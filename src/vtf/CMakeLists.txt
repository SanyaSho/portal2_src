#-----------------------------------------------------------------------------
#	vtf
#
#	Project Script
#-----------------------------------------------------------------------------

cmake_minimum_required( VERSION 3.20 FATAL_ERROR )

set( VTF_SOURCE_FILES )
BEGIN_SRC( VTF_SOURCE_FILES "Source Files" )
	SRC_GRP(
		SOURCES
		#{
			"convert_x360.cpp"
			"$<${IS_WINDOWS}:s3tc_decode.cpp>"
			"vtf.cpp"
			"$<${IS_X360}:vtf_x360.cpp>"
			"$<${IS_PS3}:vtf_ps3.cpp>"
		#}
	)
END_SRC( VTF_SOURCE_FILES "Source Files" )

set( VTF_HEADER_FILES )
BEGIN_SRC( VTF_HEADER_FILES "Public Header Files" )
	SRC_GRP(
		SOURCES
		#{
			"$<${IS_WINDOWS}:s3tc_decode.h>"
			"${SRCDIR}/public/vtf/vtf.h"
		#}
	)
END_SRC( VTF_HEADER_FILES "Public Header Files" )

BEGIN_SRC( VTF_HEADER_FILES "Header Files" )
	SRC_GRP(
		SOURCES
		#{
			"cvtf.h"
		#}
	)
END_SRC( VTF_HEADER_FILES "Header Files" )

add_object(
	TARGET vtf
	STATIC
	SOURCES ${VTF_SOURCE_FILES} ${VTF_HEADER_FILES}
)

target_include_directories(
	vtf PRIVATE

	$<${IS_WINDOWS}:${DX9SDKDIR}/Include>
)

target_compile_definitions(
	vtf PRIVATE

	$<${IS_WINDOWS}:fopen=dont_use_fopen>
)

target_link_libraries(
	vtf PRIVATE

	$<${IS_OSX}:iconv>
)
