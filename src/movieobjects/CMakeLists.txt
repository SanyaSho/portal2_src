#-----------------------------------------------------------------------------
#	movieobjects
#
#	Project Script
#-----------------------------------------------------------------------------

cmake_minimum_required( VERSION 3.20 FATAL_ERROR )

set( MOVIEOBJECTS_SOURCE_FILES )
BEGIN_SRC( MOVIEOBJECTS_SOURCE_FILES "Source Files" )
	SRC_GRP(
		SOURCES
		#{
			"dmeanimationlist.cpp"
			"dmeanimationset.cpp"
			"dmeattachment.cpp"
			"dmeattributereference.cpp"
			"dmebookmark.cpp"
			"dmecamera.cpp"
			"dmechannel.cpp"
			"dmeclip.cpp"
			"dmecombinationoperator.cpp"
			"dmeconnectionoperator.cpp"
			"dmecontrolgroup.cpp"
			"dmedag.cpp"
			"dmedccmakefile.cpp"
			"dmeeditortypedictionary.cpp"
			"dmeexpressionoperator.cpp"
			"dmefaceset.cpp"
			"dmegamemodel.cpp"
			"dmeinput.cpp"
			"dmejoint.cpp"
			"dmekeyboardinput.cpp"
			"dmelight.cpp"
			"dmelog.cpp"
			"dmemakefile.cpp"
			"dmemakefileutils.cpp"
			"dmematerial.cpp"
			"dmematerialoverlayfxclip.cpp"
			"dmemdl.cpp"
			"dmemdlmakefile.cpp"
			"dmemesh.cpp"
			"dmemodel.cpp"
			"dmemorphoperator.cpp"
			"dmemouseinput.cpp"
			"dmeoperator.cpp"
			"dmepackoperators.cpp"
			"dmeparticlesystemdefinition.cpp"
			"dmephonememapping.cpp"
			"dmerighandle.cpp"
			"dmerigconstraintoperators.cpp"
			"dmerig.cpp"
			"dmeselection.cpp"
			"dmeshape.cpp"
			"dmesound.cpp"
			"dmetimeframe.cpp"
			"dmetimeselection.cpp"
			"dmetrack.cpp"
			"dmetrackgroup.cpp"
			"dmetransform.cpp"
			"dmetransformcontrol.cpp"
			"dmetransforminput.cpp"
			"dmetransformlist.cpp"
			"dmetransformoperator.cpp"
			"dmeunpackoperators.cpp"
			"dmeusersettings.cpp"
			"dmevertexdata.cpp"
			"dmobjserializer.cpp"
			"movieobjects_interfaces.cpp"
			"dmedrawsettings.cpp"
			"dmmeshcomp.cpp"
			"dmeoverlay.cpp"
			"exportfacialanimation.cpp"
			"dmeflexrules.cpp"
		#}
	)
END_SRC( MOVIEOBJECTS_SOURCE_FILES "Source Files" )

set( MOVIEOBJECTS_HEADER_FILES )
BEGIN_SRC( MOVIEOBJECTS_HEADER_FILES "Header Files" )
	SRC_GRP(
		SOURCES
		#{
			"movieobjects_interfaces.h"
		#}
	)
END_SRC( MOVIEOBJECTS_HEADER_FILES "Header Files" )

BEGIN_SRC( MOVIEOBJECTS_HEADER_FILES "Interface" )
	SRC_GRP(
		SOURCES
		#{
			"${SRCDIR}/public/movieobjects/animsetattributevalue.h"
			"${SRCDIR}/public/movieobjects/dmeanimationlist.h"
			"${SRCDIR}/public/movieobjects/dmeanimationset.h"
			"${SRCDIR}/public/movieobjects/dmeattributereference.h"
			"${SRCDIR}/public/movieobjects/dmebookmark.h"
			"${SRCDIR}/public/movieobjects/dmecamera.h"
			"${SRCDIR}/public/movieobjects/dmechannel.h"
			"${SRCDIR}/public/movieobjects/dmeclip.h"
			"${SRCDIR}/public/movieobjects/dmecombinationoperator.h"
			"${SRCDIR}/public/movieobjects/dmeconnectionoperator.h"
			"${SRCDIR}/public/movieobjects/dmecontrolgroup.h"
			"${SRCDIR}/public/movieobjects/dmedag.h"
			"${SRCDIR}/public/movieobjects/dmedccmakefile.h"
			"${SRCDIR}/public/movieobjects/dmeexpressionoperator.h"
			"${SRCDIR}/public/movieobjects/dmefaceset.h"
			"${SRCDIR}/public/movieobjects/dmegamemodel.h"
			"${SRCDIR}/public/movieobjects/dmeinput.h"
			"${SRCDIR}/public/movieobjects/dmejoint.h"
			"${SRCDIR}/public/movieobjects/dmekeyboardinput.h"
			"${SRCDIR}/public/movieobjects/dmelight.h"
			"${SRCDIR}/public/movieobjects/dmelog.h"
			"${SRCDIR}/public/movieobjects/dmemakefile.h"
			"${SRCDIR}/public/movieobjects/dmemakefileutils.h"
			"${SRCDIR}/public/movieobjects/dmematerial.h"
			"${SRCDIR}/public/movieobjects/dmemdl.h"
			"${SRCDIR}/public/movieobjects/dmemdlmakefile.h"
			"${SRCDIR}/public/movieobjects/dmemesh.h"
			"${SRCDIR}/public/movieobjects/dmemodel.h"
			"${SRCDIR}/public/movieobjects/dmemorphoperator.h"
			"${SRCDIR}/public/movieobjects/dmemouseinput.h"
			"${SRCDIR}/public/movieobjects/dmeoperator.h"
			"${SRCDIR}/public/movieobjects/dmepackoperators.h"
			"${SRCDIR}/public/movieobjects/dmephonememapping.h"
			"${SRCDIR}/public/movieobjects/dmerighandle.h"
			"${SRCDIR}/public/movieobjects/dmerigconstraintoperators.h"
			"${SRCDIR}/public/movieobjects/dmerig.h"
			"${SRCDIR}/public/movieobjects/dmeselection.h"
			"${SRCDIR}/public/movieobjects/dmeshape.h"
			"${SRCDIR}/public/movieobjects/dmesound.h"
			"${SRCDIR}/public/movieobjects/dmetestmesh.h"
			"${SRCDIR}/public/movieobjects/dmetimeframe.h"
			"${SRCDIR}/public/movieobjects/dmetimeselection.h"
			"${SRCDIR}/public/movieobjects/dmetimeselectiontimes.h"
			"${SRCDIR}/public/movieobjects/dmetrack.h"
			"${SRCDIR}/public/movieobjects/dmetrackgroup.h"
			"${SRCDIR}/public/movieobjects/dmetransform.h"
			"${SRCDIR}/public/movieobjects/dmetransformcontrol.h"
			"${SRCDIR}/public/movieobjects/dmetransforminput.h"
			"${SRCDIR}/public/movieobjects/dmetransformlist.h"
			"${SRCDIR}/public/movieobjects/dmetransformoperator.h"
			"${SRCDIR}/public/movieobjects/dmeusersettings.h"
			"${SRCDIR}/public/movieobjects/dmeunpackoperators.h"
			"${SRCDIR}/public/movieobjects/dmevertexdata.h"
			"${SRCDIR}/public/movieobjects/dmobjserializer.h"
			"${SRCDIR}/public/movieobjects/idmemakefileutils.h"
			"${SRCDIR}/public/movieobjects/idmeusersettingschangedlistener.h"
			"${SRCDIR}/public/movieobjects/movieobjects.h"
			"${SRCDIR}/public/movieobjects/dmeattachment.h"
			"${SRCDIR}/public/movieobjects/dmeeditortypedictionary.h"
			"${SRCDIR}/public/movieobjects/dmeparticlesystemdefinition.h"
			"${SRCDIR}/public/movieobjects/dmematerialoverlayfxclip.h"
			"${SRCDIR}/public/movieobjects/dmedrawsettings.h"
			"${SRCDIR}/public/movieobjects/dmmeshcomp.h"
			"${SRCDIR}/public/movieobjects/dmeoverlay.h"
			"${SRCDIR}/public/movieobjects/exportfacialanimation.h"
			"${SRCDIR}/public/movieobjects/dmeflexrules.h"
		#}
	)
END_SRC( MOVIEOBJECTS_HEADER_FILES "Interface" )

BEGIN_SRC( MOVIEOBJECTS_HEADER_FILES "external" )
	SRC_GRP(
		SOURCES
		#{
			"${SRCDIR}/public/bone_setup.h"
			"${SRCDIR}/public/collisionutils.cpp"
			"${SRCDIR}/public/mathlib/mathlib.h"
			"${SRCDIR}/public/phonemeconverter.cpp"
			"${SRCDIR}/public/phonemeconverter.h"
			"${SRCDIR}/public/studio.cpp"
			"${SRCDIR}/public/mathlib/vector.h"
		#}
	)
END_SRC( MOVIEOBJECTS_HEADER_FILES "external" )

add_object(
	TARGET movieobjects
	STATIC
	SOURCES ${MOVIEOBJECTS_SOURCE_FILES} ${MOVIEOBJECTS_HEADER_FILES}
)

target_compile_definitions(
	movieobjects PRIVATE

	MOVIEOBJECTS_LIB
)
