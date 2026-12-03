#-----------------------------------------------------------------------------
#	engine
#
#	Project Script
#-----------------------------------------------------------------------------

include( "${SRCDIR}/engine/engine_inc.cmake" )

set( DUMMY_SOURCE_FILES )

add_object(
	TARGET engine
	MODULE
	INSTALL_DEST "${GAMEDIR}/bin/${PLATFORM_SUBDIR}"
	SOURCES ${DUMMY_SOURCE_FILES}
)

include_engine( engine "${CMAKE_CURRENT_LIST_DIR}" "${CMAKE_CURRENT_LIST_DIR}/generated_proto" )
