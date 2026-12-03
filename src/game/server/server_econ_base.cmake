#=============================================================================
#	server_econ_base.cmake
#
#	Project Script. Must be included AFTER server_base.cmake.
#=============================================================================

include_guard( GLOBAL )

include( "${SRCDIR}/gcsdk/gcsdk_game_include.cmake" )
include( "${SRCDIR}/game/shared/base_gcmessages_include.cmake" )

set( ECONOMY_SERVER_SOURCE_FILES )
BEGIN_SRC( ECONOMY_SERVER_SOURCE_FILES "Source Files" )
	SRC_GRP(
		SUBGROUP "Economy"
		SOURCES
		#{
			"${SHARED_BASE_DIR}/econ/econ_item_view.cpp"
			"${SHARED_BASE_DIR}/econ/econ_item_view.h"
			"${SHARED_BASE_DIR}/econ/econ_item_interface.cpp"
			"${SHARED_BASE_DIR}/econ/econ_item_interface.h"
			"${SHARED_BASE_DIR}/econ/econ_item_system.cpp"
			"${SHARED_BASE_DIR}/econ/econ_item_system.h"
			"${SHARED_BASE_DIR}/econ/attribute_manager.cpp"
			"${SHARED_BASE_DIR}/econ/attribute_manager.h"
			"${SHARED_BASE_DIR}/econ/ihasattributes.h"
			"${SHARED_BASE_DIR}/econ/econ_entity.cpp"
			"${SHARED_BASE_DIR}/econ/econ_entity.h"
			"${SHARED_BASE_DIR}/econ/econ_entity_creation.cpp"
			"${SHARED_BASE_DIR}/econ/econ_entity_creation.h"
			"${SHARED_BASE_DIR}/econ/econ_gcmessages.cpp"
			"${SHARED_BASE_DIR}/econ/econ_gcmessages.h"
			"${SHARED_BASE_DIR}/econ/econ_item_inventory.cpp"
			"${SHARED_BASE_DIR}/econ/econ_item_inventory.h"
			"${SHARED_BASE_DIR}/econ/econ_wearable.cpp"
			"${SHARED_BASE_DIR}/econ/econ_wearable.h"
			"${SHARED_BASE_DIR}/econ/econ_holidays.cpp"
			"${SHARED_BASE_DIR}/econ/econ_holidays.h"
			"${SHARED_BASE_DIR}/econ/econ_item.cpp"
			"${SHARED_BASE_DIR}/econ/econ_item.h"
			"${SHARED_BASE_DIR}/econ/econ_item_constants.cpp"
			"${SHARED_BASE_DIR}/econ/econ_item_constants.h"
			"${SHARED_BASE_DIR}/econ/econ_item_preset.cpp"
			"${SHARED_BASE_DIR}/econ/econ_item_preset.h"
			"${SHARED_BASE_DIR}/econ/econ_item_schema.cpp"
			"${SHARED_BASE_DIR}/econ/econ_item_schema.h"
			"${SHARED_BASE_DIR}/econ/econ_item_tools.cpp"
			"${SHARED_BASE_DIR}/econ/econ_item_tools.h"
			"${SHARED_BASE_DIR}/econ/econ_crafting_recipe.cpp"
			"${SHARED_BASE_DIR}/econ/econ_crafting_recipe.h"
			"${SHARED_BASE_DIR}/econ/item_selection_criteria.cpp"
			"${SHARED_BASE_DIR}/econ/item_selection_criteria.h"

			"${SERVER_BASE_DIR}/gc_serversystem.h"
			"${SERVER_BASE_DIR}/gc_serversystem.cpp"
			"${SHARED_BASE_DIR}/gc_user.h"
			"${SHARED_BASE_DIR}/gc_user.cpp"
			"${SHARED_BASE_DIR}/gc_replicated_convars.cpp"

			"${SHARED_BASE_DIR}/econ/localization_provider.cpp"
			"${SHARED_BASE_DIR}/econ/localization_provider.h"
		#}
	)
END_SRC( ECONOMY_SERVER_SOURCE_FILES "Source Files" )

function( target_use_econ_base target proto_outdir )
	target_sources(
		${target} PRIVATE
		${ECONOMY_SERVER_SOURCE_FILES}
	)

	target_include_directories(
		${target} PRIVATE

		"${SRCDIR}/gcsdk/steamextra"
		"${SHARED_BASE_DIR}/econ"
	)

	target_compile_definitions(
		${target} PRIVATE

		USES_ECON_ITEMS
	)

	target_link_libraries(
		${target} PRIVATE

		"$<${IS_WINDOWS}:ws2_32>"
	)

	target_use_gcsdk(
		${target}
		${proto_outdir}
	)

	target_use_base_gcmessages(
		${target}
		${proto_outdir}
	)
endfunction()
