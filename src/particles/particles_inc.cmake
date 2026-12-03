include_guard( GLOBAL )

function( include_particles target )
	set( PARTICLES_SOURCE_FILES )
	BEGIN_SRC( PARTICLES_SOURCE_FILES "Source Files" )
		SRC_GRP(
			SOURCES
			#{
				"builtin_constraints.cpp"
				"builtin_initializers.cpp"
				"builtin_particle_emitters.cpp"
				"builtin_particle_forces.cpp"
				"addbuiltin_ops.cpp"
				"builtin_particle_ops.cpp"
				"builtin_particle_render_ops.cpp"
				"particle_snapshot.cpp"
				"particle_sort.cpp"
				"particles.cpp"
			#}
		)
	END_SRC( PARTICLES_SOURCE_FILES "Source Files" )

	set( PARTICLES_HEADER_FILES )
	BEGIN_SRC( PARTICLES_HEADER_FILES "Header Files" )
		SRC_GRP(
			SOURCES
			#{
				"${SRCDIR}/public/particles/particles.h"
				"random_floats.h"
				"particles_internal.h"
			#}
		)
	END_SRC( PARTICLES_HEADER_FILES "Header Files" )

	target_sources( ${target} PRIVATE ${PARTICLES_SOURCE_FILES} ${PARTICLES_HEADER_FILES} )

	target_link_libraries(
		${target} PRIVATE

		$<$<OR:${IS_WINDOWS},${IS_X360}>:bitmap>
	)
endfunction()
