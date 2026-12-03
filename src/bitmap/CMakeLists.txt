#-----------------------------------------------------------------------------
#	bitmap
#
#	Project Script
#-----------------------------------------------------------------------------

cmake_minimum_required( VERSION 3.20 FATAL_ERROR )

set( BITMAP_SOURCE_FILES )
BEGIN_SRC( BITMAP_SOURCE_FILES "Source Files" )
	SRC_GRP(
		SOURCES
		#{
			"bitmap.cpp"
			"imagebyteswap.cpp"
			"colorconversion.cpp"
			"floatbitmap.cpp"
			"floatbitmap2.cpp"
			"floatbitmap3.cpp"
			"$<${IS_WINDOWS}:floatbitmap4.cpp>"
			"floatbitmap_bilateralfilter.cpp"
			"floatcubemap.cpp"
			"imageformat.cpp"
			"psd.cpp"
			"psheet.cpp"
			"resample.cpp"
			"tgaloader.cpp"
			"texturepacker.cpp"
			"tgawriter.cpp"
		#}
	)
END_SRC( BITMAP_SOURCE_FILES "Source Files" )

set( BITMAP_HEADER_FILES )
BEGIN_SRC( BITMAP_HEADER_FILES "Header Files" )
	SRC_GRP(
		SOURCES
		#{
			"${SRCDIR}/public/bitmap/bitmap.h"
			"${SRCDIR}/public/bitmap/floatbitmap.h"
			"${SRCDIR}/public/bitmap/imageformat.h"
			"${SRCDIR}/public/bitmap/imageformat_declarations.h"
			"${SRCDIR}/public/bitmap/psd.h"
			"${SRCDIR}/public/bitmap/psheet.h"
			"${SRCDIR}/public/bitmap/texturepacker.h"
			"${SRCDIR}/public/bitmap/tgaloader.h"
			"${SRCDIR}/public/bitmap/tgawriter.h"
		#}
	)
END_SRC( BITMAP_HEADER_FILES "Header Files" )

add_object(
	TARGET bitmap
	STATIC
	SOURCES ${BITMAP_SOURCE_FILES} ${BITMAP_HEADER_FILES}
)

target_include_directories(
	bitmap PRIVATE

	$<${IS_WINDOWS}:${SRCDIR}/dx9sdk/include>
	#$<$<AND:${IS_WINDOWS},${VS2005},${XDKINSTALLED}>:${XEDKDIR}/include/win32/vs2005>
	$<$<AND:${IS_WINDOWS},${XDKINSTALLED}>:${XEDKDIR}/include/win32>
	$<${IS_X360}:${XEDKDIR}/include/xbox>
)

if( ${IS_WINDOWS} )
target_link_libraries(
	bitmap PRIVATE

	nvtc
	ATI_Compress_MT_VC8
)
endif()
