#-----------------------------------------------------------------------------
#	particles
#
#	Project Script
#-----------------------------------------------------------------------------

cmake_minimum_required( VERSION 3.20 FATAL_ERROR )

include( "particles_inc.cmake" )

set( PARTICLES_DUMMY_SOURCE_FILES )

add_object(
	TARGET particles
	STATIC
	SOURCES ${PARTICLES_DUMMY_SOURCE_FILES}
)

include_particles( particles )

target_compile_definitions(
	particles PRIVATE

	USE_BLOBULATOR
)

target_link_libraries(
	particles PRIVATE

	$<${IS_WINDOWS}:blobulator>
)
