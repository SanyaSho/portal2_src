#=============================================================================
#	client_econ_base.cmake
#
#	Project Script. Must be included AFTER client_base.cmake.
#=============================================================================

include_guard( GLOBAL )

include( "${SRCDIR}/gcsdk/gcsdk_game_include.cmake" )
include( "${SHARED_BASE_DIR}/base_gcmessages_include.cmake" )

set( ECONOMY_CLIENT_SOURCE_FILES )
BEGIN_SRC( ECONOMY_CLIENT_SOURCE_FILES "Source Files" )
	SRC_GRP(
		SOURCES
		#{
			# For item image stamping
			"${SRCDIR}/common/imageutils.h"
			"${SRCDIR}/common/imageutils.cpp"
		#}
		NO_PCH
		#{
			"${SRCDIR}/common/imageutils.cpp"
		#}
	)
	SRC_GRP(
		SUBGROUP "Economy"
		SOURCES
		#{
			"${SHARED_BASE_DIR}/econ/econ_item_view.cpp"
			"${SHARED_BASE_DIR}/econ/econ_item_view.h"
			"${SHARED_BASE_DIR}/econ/econ_item_interface.cpp"
			"${SHARED_BASE_DIR}/econ/econ_item_interface.h"
			"${SHARED_BASE_DIR}/econ/econ_item_description.cpp"
			"${SHARED_BASE_DIR}/econ/econ_item_description.h"
			"${SHARED_BASE_DIR}/econ/econ_item_system.cpp"
			"${SHARED_BASE_DIR}/econ/econ_item_system.h"
			"${SHARED_BASE_DIR}/econ/attribute_manager.cpp"
			"${SHARED_BASE_DIR}/econ/attribute_manager.h"
			"${SHARED_BASE_DIR}/econ/ihasattributes.h"
			"${SHARED_BASE_DIR}/econ/econ_entity.cpp"
			"${SHARED_BASE_DIR}/econ/econ_entity.h"
			"${SHARED_BASE_DIR}/econ/econ_entity_creation.cpp"
			"${SHARED_BASE_DIR}/econ/econ_entity_creation.h"
			"${SHARED_BASE_DIR}/econ/econ_item_inventory.cpp"
			"${SHARED_BASE_DIR}/econ/econ_item_inventory.h"
			"${SHARED_BASE_DIR}/econ/econ_gcmessages.cpp"
			"${SHARED_BASE_DIR}/econ/econ_gcmessages.h"
			"${SHARED_BASE_DIR}/econ/econ_wearable.cpp"
			"${SHARED_BASE_DIR}/econ/econ_wearable.h"
			"${SHARED_BASE_DIR}/econ/econ_holidays.cpp"
			"${SHARED_BASE_DIR}/econ/econ_holidays.h"
			"${SHARED_BASE_DIR}/econ/econ_item.cpp"
			"${SHARED_BASE_DIR}/econ/econ_item.h"
			"${SHARED_BASE_DIR}/econ/econ_item_preset.cpp"
			"${SHARED_BASE_DIR}/econ/econ_item_preset.h"
			"${SHARED_BASE_DIR}/econ/econ_item_constants.cpp"
			"${SHARED_BASE_DIR}/econ/econ_item_constants.h"
			"${SHARED_BASE_DIR}/econ/econ_item_schema.cpp"
			"${SHARED_BASE_DIR}/econ/econ_item_schema.h"
			"${SHARED_BASE_DIR}/econ/econ_item_tools.cpp"
			"${SHARED_BASE_DIR}/econ/econ_item_tools.h"
			"${SHARED_BASE_DIR}/econ/econ_crafting_recipe.cpp"
			"${SHARED_BASE_DIR}/econ/econ_crafting_recipe.h"
			"${SHARED_BASE_DIR}/econ/econ_store.cpp"
			"${SHARED_BASE_DIR}/econ/econ_store.h"
			"${SHARED_BASE_DIR}/econ/econ_trading_session.cpp"
			"${SHARED_BASE_DIR}/econ/econ_trading_session.h"
			"${SHARED_BASE_DIR}/econ/item_selection_criteria.cpp"
			"${SHARED_BASE_DIR}/econ/item_selection_criteria.h"

			"${CLIENT_BASE_DIR}/econ/econ_consumables.cpp"

			"${CLIENT_BASE_DIR}/gc_clientsystem.h"
			"${CLIENT_BASE_DIR}/gc_clientsystem.cpp"
			"${SHARED_BASE_DIR}/gc_user.h"
			"${SHARED_BASE_DIR}/gc_user.cpp"
			"${SHARED_BASE_DIR}/gc_replicated_convars.cpp"

			"${SHARED_BASE_DIR}/econ/localization_provider.cpp"
			"${SHARED_BASE_DIR}/econ/localization_provider.h"
		#}
	)

	SRC_GRP(
		SUBGROUP "Economy Client"
		SOURCES
		#{
			"${CLIENT_BASE_DIR}/econ/econ_ui.h"
			"${CLIENT_BASE_DIR}/econ/backpack_panel.cpp"
			"${CLIENT_BASE_DIR}/econ/backpack_panel.h"
			"${CLIENT_BASE_DIR}/econ/base_loadout_panel.cpp"
			"${CLIENT_BASE_DIR}/econ/base_loadout_panel.h"
#			"${CLIENT_BASE_DIR}/econ/trading_start_dialog.cpp"
#			"${CLIENT_BASE_DIR}/econ/trading_start_dialog.h"
#			"${CLIENT_BASE_DIR}/econ/trading_panel.cpp"
#			"${CLIENT_BASE_DIR}/econ/trading_panel.h"
			"${CLIENT_BASE_DIR}/econ/item_model_panel.cpp"
			"${CLIENT_BASE_DIR}/econ/item_model_panel.h"
			"${CLIENT_BASE_DIR}/econ/item_pickup_panel.cpp"
			"${CLIENT_BASE_DIR}/econ/item_pickup_panel.h"
			"${CLIENT_BASE_DIR}/econ/confirm_dialog.cpp"
			"${CLIENT_BASE_DIR}/econ/confirm_dialog.h"
			"${CLIENT_BASE_DIR}/econ/confirm_delete_dialog.cpp"
			"${CLIENT_BASE_DIR}/econ/confirm_delete_dialog.h"
			"${CLIENT_BASE_DIR}/econ/item_confirm_delete_dialog.cpp"
			"${CLIENT_BASE_DIR}/econ/item_confirm_delete_dialog.h"
			"${CLIENT_BASE_DIR}/econ/item_style_select_dialog.cpp"
			"${CLIENT_BASE_DIR}/econ/item_style_select_dialog.h"
			"${CLIENT_BASE_DIR}/econ/econ_controls.cpp"
			"${CLIENT_BASE_DIR}/econ/econ_controls.h"
#			"${CLIENT_BASE_DIR}/econ/econ_notifications.cpp"
#			"${CLIENT_BASE_DIR}/econ/econ_notifications.h"
#			"${CLIENT_BASE_DIR}/econ/item_rental_ui.cpp"
#			"${CLIENT_BASE_DIR}/econ/item_rental_ui.h"

			# Temp UI to allow you to test
#			"${CLIENT_BASE_DIR}/econ/econ_sample_rootui.cpp"
#			"${CLIENT_BASE_DIR}/econ/econ_sample_rootui.h"
		#}
	)

	SRC_GRP(
		SUBGROUP "Economy Client//Trading"
		SOURCES
		#{
#			"${CLIENT_BASE_DIR}/econ/econ_trading.cpp"
#			"${CLIENT_BASE_DIR}/econ/econ_trading.h"
		#}
	)

	SRC_GRP(
		SUBGROUP "Economy Client//VGUI dependencies"
		SOURCES
		#{
			"${CLIENT_BASE_DIR}/game_controls/navigationpanel.cpp"
			"${CLIENT_BASE_DIR}/game_controls/navigationpanel.h"
		#}
	)

	SRC_GRP(
		SUBGROUP "Economy Client//Store"
		SOURCES
		#{
			"${CLIENT_BASE_DIR}/econ/store/store_page.cpp"
			"${CLIENT_BASE_DIR}/econ/store/store_page.h"
			"${CLIENT_BASE_DIR}/econ/store/store_page_new.cpp"
			"${CLIENT_BASE_DIR}/econ/store/store_page_new.h"
			"${CLIENT_BASE_DIR}/econ/store/store_panel.cpp"
			"${CLIENT_BASE_DIR}/econ/store/store_panel.h"
			"${CLIENT_BASE_DIR}/econ/store/store_preview_item.cpp"
			"${CLIENT_BASE_DIR}/econ/store/store_preview_item.h"
			"${CLIENT_BASE_DIR}/econ/store/store_viewcart.cpp"
			"${CLIENT_BASE_DIR}/econ/store/store_viewcart.h"
		#}
	)

	SRC_GRP(
		SUBGROUP "Economy Client//tool_items"
		SOURCES
		#{
			"${CLIENT_BASE_DIR}/econ/tool_items/tool_items.cpp"
			"${CLIENT_BASE_DIR}/econ/tool_items/tool_items.h"
			"${CLIENT_BASE_DIR}/econ/tool_items/rename_tool_ui.cpp"
			"${CLIENT_BASE_DIR}/econ/tool_items/rename_tool_ui.h"
			"${CLIENT_BASE_DIR}/econ/tool_items/decoder_ring_tool.cpp"
			"${CLIENT_BASE_DIR}/econ/tool_items/decoder_ring_tool.h"
			"${CLIENT_BASE_DIR}/econ/tool_items/paint_can_tool.cpp"
			"${CLIENT_BASE_DIR}/econ/tool_items/paint_can_tool.h"
			"${CLIENT_BASE_DIR}/econ/tool_items/custom_texture_cache.cpp"
			"${CLIENT_BASE_DIR}/econ/tool_items/custom_texture_cache.h"
			"${CLIENT_BASE_DIR}/econ/tool_items/custom_texture_tool.cpp"
			"${CLIENT_BASE_DIR}/econ/tool_items/gift_wrap_tool.cpp"
			"${CLIENT_BASE_DIR}/econ/tool_items/gift_wrap_tool.h"
			"${CLIENT_BASE_DIR}/econ/tool_items/collection_tool_ui.cpp"
			"${CLIENT_BASE_DIR}/econ/tool_items/collection_tool_ui.h"
		#}
	)
END_SRC( ECONOMY_CLIENT_SOURCE_FILES "Source Files" )

function( target_use_econ_base target proto_outdir )
	target_sources(
		${target} PRIVATE
		${ECONOMY_CLIENT_SOURCE_FILES}
	)

	target_include_directories(
		${target} PRIVATE

		"${SHARED_BASE_DIR}/econ"
		"${SRCDIR}/gcsdk/steamextra"
		"${CLIENT_BASE_DIR}/econ"
	)

	target_compile_definitions(
		${target} PRIVATE

		USES_ECON_ITEMS
	)

	target_link_libraries(
		${target} PRIVATE

		jpeglib

		$<${IS_WINDOWS}:${LIBCOMMON}/libpng/2015/libpng.lib>
		$<${IS_WINDOWS}:${SRCDIR}/lib/win32/release/zlib.lib>

		$<${IS_OSX}:${SRCDIR}/lib/osx32/release/libpng.a>
		$<${IS_LINUX}:${SRCDIR}/lib/linux32/release/libz.a>
		$<${IS_POSIX}:z>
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
