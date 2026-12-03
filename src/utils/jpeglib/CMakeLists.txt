#-----------------------------------------------------------------------------
#	jpeglib
#
#	Project Script
#-----------------------------------------------------------------------------

cmake_minimum_required( VERSION 3.20 FATAL_ERROR )

set( JPEGLIB_SOURCE_FILES )
BEGIN_SRC( JPEGLIB_SOURCE_FILES "Source Files" )
	SRC_GRP(
		SOURCES
		#{
			"jcapimin.c"
			"jcapistd.c"
			"jccoefct.c"
			"jccolor.c"
			"jcdctmgr.c"
			"jchuff.c"
			"jcinit.c"
			"jcmainct.c"
			"jcmarker.c"
			"jcmaster.c"
			"jcomapi.c"
			"jcparam.c"
			"jcphuff.c"
			"jcprepct.c"
			"jcsample.c"
			"jctrans.c"
			"jdapimin.c"
			"jdapistd.c"
			"jdatadst.c"
			"jdatasrc.c"
			"jdcoefct.c"
			"jdcolor.c"
			"jddctmgr.c"
			"jdhuff.c"
			"jdinput.c"
			"jdmainct.c"
			"jdmarker.c"
			"jdmaster.c"
			"jdmerge.c"
			"jdphuff.c"
			"jdpostct.c"
			"jdsample.c"
			"jdtrans.c"
			"jerror.c"
			"jfdctflt.c"
			"jfdctfst.c"
			"jfdctint.c"
			"jidctflt.c"
			"jidctfst.c"
			"jidctint.c"
			"jidctred.c"
			"jmemmgr.c"
			"jmemnobs.c"
			"jquant1.c"
			"jquant2.c"
			"jutils.c"
		#}
	)
END_SRC( JPEGLIB_SOURCE_FILES "Source Files" )

set( JPEGLIB_HEADER_FILES )
BEGIN_SRC( JPEGLIB_HEADER_FILES "Header Files" )
	SRC_GRP(
		SOURCES
		#{
			"jchuff.h"
			"${SRCDIR}/public/jpeglib/jconfig.h"
			"jdct.h"
			"jdhuff.h"
			"jerror.h"
			"jinclude.h"
			"jmemsys.h"
			"${SRCDIR}/public/jpeglib/jmorecfg.h"
			"jpegint.h"
			"${SRCDIR}/public/jpeglib/jpeglib.h"
			"jversion.h"
		#}
	)
END_SRC( JPEGLIB_HEADER_FILES "Header Files" )

add_object(
	TARGET jpeglib
	STATIC
	PROPERTY_FOLDER "Utils//Static Libs"
	SOURCES ${JPEGLIB_SOURCE_FILES} ${JPEGLIB_HEADER_FILES}
)

target_compile_definitions(
	jpeglib PRIVATE

	STRICT
)

target_include_directories(
	jpeglib PRIVATE

	"${SRCDIR}/public/jpeglib"
	"${SRCDIR}/utils/jpeglib"
)
