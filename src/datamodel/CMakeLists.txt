#-----------------------------------------------------------------------------
#	datamodel
#
#	Project Script
#-----------------------------------------------------------------------------

cmake_minimum_required( VERSION 3.20 FATAL_ERROR )

set( DATAMODEL_SOURCE_FILES )
BEGIN_SRC( DATAMODEL_SOURCE_FILES "Source Files" )
	SRC_GRP(
		SOURCES
		#{
			"clipboardmanager.cpp"
			"datamodel.cpp"
			"dependencygraph.cpp"
			"dmattribute.cpp"
			"dmconnect.cpp"
			"dmelement.cpp"
			"dmelementdictionary.cpp"
			"dmelementfactoryhelper.cpp"
			"DmElementFramework.cpp"
			"dmserializerbinary.cpp"
			"dmserializerkeyvalues.cpp"
			"dmserializerkeyvalues2.cpp"
			"undomanager.cpp"
		#}
	)
END_SRC( DATAMODEL_SOURCE_FILES "Source Files" )

set( DATAMODEL_HEADER_FILES )
BEGIN_SRC( DATAMODEL_HEADER_FILES "Header Files" )
	SRC_GRP(
		SOURCES
		#{
			"clipboardmanager.h"
			"datamodel.h"
			"dependencygraph.h"
			"dmattributeinternal.h"
			"dmelementdictionary.h"
			"${SRCDIR}/public/datamodel/dmelementfactoryhelper.h"
			"DmElementFramework.h"
			"${SRCDIR}/public/datamodel/dmelementhandle.h"
			"dmserializerbinary.h"
			"dmserializerkeyvalues.h"
			"dmserializerkeyvalues2.h"
			"undomanager.h"
		#}
	)
END_SRC( DATAMODEL_HEADER_FILES "Header Files" )

BEGIN_SRC( DATAMODEL_HEADER_FILES "external" )
	SRC_GRP(
		SOURCES
		#{
			"${SRCDIR}/public/tier0/basetypes.h"
			"${SRCDIR}/public/tier0/dbg.h"
			"${SRCDIR}/public/tier0/fasttimer.h"
			"${SRCDIR}/public/appframework/iappsystem.h"
			"${SRCDIR}/public/tier0/platform.h"
			"${SRCDIR}/public/string_t.h"
		#}
	)
END_SRC( DATAMODEL_HEADER_FILES "external" )

BEGIN_SRC( DATAMODEL_HEADER_FILES "Interface" )
	SRC_GRP(
		SOURCES
		#{
			"${SRCDIR}/public/datamodel/attributeflags.h"
			"${SRCDIR}/public/datamodel/dmattribute.h"
			"${SRCDIR}/public/datamodel/dmattributetypes.h"
			"${SRCDIR}/public/datamodel/dmattributevar.h"
			"${SRCDIR}/public/datamodel/dmehandle.h"
			"${SRCDIR}/public/datamodel/dmelement.h"
			"${SRCDIR}/public/datamodel/dmvar.h"
			"${SRCDIR}/public/datamodel/idatamodel.h"
			"${SRCDIR}/public/datamodel/dmxheader.h"
		#}
	)
END_SRC( DATAMODEL_HEADER_FILES "Interface" )

add_object(
	TARGET datamodel
	STATIC
	SOURCES ${DATAMODEL_SOURCE_FILES} ${DATAMODEL_HEADER_FILES}
)

target_compile_definitions(
	datamodel PRIVATE

	DATAMODEL_LIB
)
