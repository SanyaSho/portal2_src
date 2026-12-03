#-----------------------------------------------------------------------------
#	mathlib
#
#	Project Script
#-----------------------------------------------------------------------------

cmake_minimum_required( VERSION 3.20 FATAL_ERROR )

set( MATHLIB_SOURCE_FILES )
BEGIN_SRC( MATHLIB_SOURCE_FILES "Source Files" )
	SRC_GRP(
		SOURCES
		#{
			"expressioncalculator.cpp"
			"color_conversion.cpp"
			"cholesky.cpp"
			"halton.cpp"
			"lightdesc.cpp"
			"mathlib_base.cpp"
			"powsse.cpp"
			"sparse_convolution_noise.cpp"
			"sseconst.cpp"
			"$<$<OR:${IS_WINDOWS},${IS_POSIX}>:sse.cpp>"
			"ssenoise.cpp"
			"anorms.cpp"
			"bumpvects.cpp"
			"icekey.cpp"
			"kdop.cpp"
			"imagequant.cpp"
			"spherical.cpp"
			"polyhedron.cpp"
			"quantize.cpp"
			"randsse.cpp"
			"simdvectormatrix.cpp"
			"vmatrix.cpp"
			"almostequal.cpp"
			"simplex.cpp"
			"eigen.cpp"
			"$<$<NOT:$<AND:${IS_OSX},${IS_32BIT}>>:box_buoyancy.cpp>" # doesn't compile in debug under GCC 4.2.X
			"camera.cpp"
			"planefit.cpp"
			"polygon.cpp"
		#}
	)
END_SRC( MATHLIB_SOURCE_FILES "Source Files" )

set( MATHLIB_HEADER_FILES )
BEGIN_SRC( MATHLIB_HEADER_FILES "Public Header Files" )
	SRC_GRP(
		SOURCES
		#{
			"${SRCDIR}/public/mathlib/anorms.h"
			"${SRCDIR}/public/mathlib/bumpvects.h"
			"${SRCDIR}/public/mathlib/beziercurve.h"
			"${SRCDIR}/public/mathlib/camera.h"
			"${SRCDIR}/public/mathlib/compressed_3d_unitvec.h"
			"${SRCDIR}/public/mathlib/compressed_light_cube.h"
			"${SRCDIR}/public/mathlib/compressed_vector.h"
			"${SRCDIR}/public/mathlib/expressioncalculator.h"
			"${SRCDIR}/public/mathlib/halton.h"
			"${SRCDIR}/public/mathlib/IceKey.h"
			"${SRCDIR}/public/mathlib/lightdesc.h"
			"${SRCDIR}/public/mathlib/math_pfns.h"
			"${SRCDIR}/public/mathlib/mathlib.h"
			"${SRCDIR}/public/mathlib/noise.h"
			"${SRCDIR}/public/mathlib/polyhedron.h"
			"${SRCDIR}/public/mathlib/quantize.h"
			"${SRCDIR}/public/mathlib/simdvectormatrix.h"
			"${SRCDIR}/public/mathlib/spherical_geometry.h"
			"${SRCDIR}/public/mathlib/ssemath.h"
			"${SRCDIR}/public/mathlib/ssequaternion.h"
			"${SRCDIR}/public/mathlib/vector.h"
			"${SRCDIR}/public/mathlib/vector2d.h"
			"${SRCDIR}/public/mathlib/vector4d.h"
			"${SRCDIR}/public/mathlib/vmatrix.h"
			"${SRCDIR}/public/mathlib/vplane.h"
			"${SRCDIR}/public/mathlib/simplex.h"
			"${SRCDIR}/public/mathlib/eigen.h"
			"${SRCDIR}/public/mathlib/box_buoyancy.h"
			"${SRCDIR}/public/mathlib/cholesky.h"
			"${SRCDIR}/public/mathlib/planefit.h"
			"${SRCDIR}/public/mathlib/intvector3d.h"
			"${SRCDIR}/public/mathlib/polygon.h"
			"${SRCDIR}/public/mathlib/quadric.h"
		#}
	)
END_SRC( MATHLIB_HEADER_FILES "Public Header Files" )

BEGIN_SRC( MATHLIB_HEADER_FILES "Header Files" )
	SRC_GRP(
		SOURCES
		#{
			"noisedata.h"
			"sse.h"
		#}
	)
END_SRC( MATHLIB_HEADER_FILES "Header Files" )

add_object(
	TARGET mathlib
	STATIC
	SOURCES ${MATHLIB_SOURCE_FILES} ${MATHLIB_HEADER_FILES}
)

target_include_directories(
	mathlib PRIVATE

	"${SRCDIR}/public/mathlib"
)

target_compile_definitions(
	mathlib PRIVATE

	MATHLIB_LIB
)
