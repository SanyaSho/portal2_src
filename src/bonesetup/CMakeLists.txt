#-----------------------------------------------------------------------------
#	bonesetup
#
#	Project Script
#-----------------------------------------------------------------------------

cmake_minimum_required( VERSION 3.20 FATAL_ERROR )

set( BONESETUP_SOURCE_FILES )
BEGIN_SRC( BONESETUP_SOURCE_FILES "Source Files" )
	SRC_GRP(
		SOURCES
		#{
			"bone_setup.cpp"
			"bone_ik.cpp"
			"bone_utils.cpp"
			"bone_decode.cpp"
			"bone_constraint.cpp"
		#}
	)
END_SRC( BONESETUP_SOURCE_FILES "Source Files" )

set( BONESETUP_HEADER_FILES )
BEGIN_SRC( BONESETUP_HEADER_FILES "Public Header Files" )
	SRC_GRP(
		SOURCES
		#{
			"$<$<OR:${IS_WINDOWS},${IS_POSIX}>:${SRCDIR}/public/bone_setup.h>"
		#}
	)
END_SRC( BONESETUP_HEADER_FILES "Public Header Files" )

add_object(
	TARGET bonesetup
	STATIC
	SOURCES ${BONESETUP_SOURCE_FILES} ${BONESETUP_HEADER_FILES}
)
