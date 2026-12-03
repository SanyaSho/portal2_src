#=============================================================================
# source_use_sdl2.cmake
#
# Link library with SDL2 (platform-dependent)
#=============================================================================

include_guard( GLOBAL )

function( target_use_sdl2 target )
	set(
		SDL2_HEADER_FILES

		"${THIRDPARTYDIR}/sdl/include/begin_code.h"
		"${THIRDPARTYDIR}/sdl/include/close_code.h"
		"${THIRDPARTYDIR}/sdl/include/SDL_assert.h"
		"${THIRDPARTYDIR}/sdl/include/SDL_atomic.h"
		"${THIRDPARTYDIR}/sdl/include/SDL_audio.h"
		"${THIRDPARTYDIR}/sdl/include/SDL_bits.h"
		"${THIRDPARTYDIR}/sdl/include/SDL_blendmode.h"
		"${THIRDPARTYDIR}/sdl/include/SDL_clipboard.h"
		"${THIRDPARTYDIR}/sdl/include/SDL_config_android.h"
		"${THIRDPARTYDIR}/sdl/include/SDL_config.h"
		"${THIRDPARTYDIR}/sdl/include/SDL_config_iphoneos.h"
		"${THIRDPARTYDIR}/sdl/include/SDL_config_macosx.h"
		"${THIRDPARTYDIR}/sdl/include/SDL_config_minimal.h"
		"${THIRDPARTYDIR}/sdl/include/SDL_config_nintendods.h"
		"${THIRDPARTYDIR}/sdl/include/SDL_config_pandora.h"
		"${THIRDPARTYDIR}/sdl/include/SDL_config_psp.h"
		"${THIRDPARTYDIR}/sdl/include/SDL_config_windows.h"
		"${THIRDPARTYDIR}/sdl/include/SDL_config_winrt.h"
		"${THIRDPARTYDIR}/sdl/include/SDL_config_wiz.h"
		"${THIRDPARTYDIR}/sdl/include/SDL_copying.h"
		"${THIRDPARTYDIR}/sdl/include/SDL_cpuinfo.h"
		"${THIRDPARTYDIR}/sdl/include/SDL_egl.h"
		"${THIRDPARTYDIR}/sdl/include/SDL_endian.h"
		"${THIRDPARTYDIR}/sdl/include/SDL_error.h"
		"${THIRDPARTYDIR}/sdl/include/SDL_events.h"
		"${THIRDPARTYDIR}/sdl/include/SDL_filesystem.h"
		"${THIRDPARTYDIR}/sdl/include/SDL_gamecontroller.h"
		"${THIRDPARTYDIR}/sdl/include/SDL_gesture.h"
		"${THIRDPARTYDIR}/sdl/include/SDL.h"
		"${THIRDPARTYDIR}/sdl/include/SDL_haptic.h"
		"${THIRDPARTYDIR}/sdl/include/SDL_hints.h"
		"${THIRDPARTYDIR}/sdl/include/SDL_input.h"
		"${THIRDPARTYDIR}/sdl/include/SDL_joystick.h"
		"${THIRDPARTYDIR}/sdl/include/SDL_keyboard.h"
		"${THIRDPARTYDIR}/sdl/include/SDL_keycode.h"
		"${THIRDPARTYDIR}/sdl/include/SDL_loadso.h"
		"${THIRDPARTYDIR}/sdl/include/SDL_log.h"
		"${THIRDPARTYDIR}/sdl/include/SDL_main.h"
		"${THIRDPARTYDIR}/sdl/include/SDL_messagebox.h"
		"${THIRDPARTYDIR}/sdl/include/SDL_mouse.h"
		"${THIRDPARTYDIR}/sdl/include/SDL_mutex.h"
		"${THIRDPARTYDIR}/sdl/include/SDL_name.h"
		"${THIRDPARTYDIR}/sdl/include/SDL_opengles2_gl2ext.h"
		"${THIRDPARTYDIR}/sdl/include/SDL_opengles2_gl2.h"
		"${THIRDPARTYDIR}/sdl/include/SDL_opengles2_gl2platform.h"
		"${THIRDPARTYDIR}/sdl/include/SDL_opengles2.h"
		"${THIRDPARTYDIR}/sdl/include/SDL_opengles2_khrplatform.h"
		"${THIRDPARTYDIR}/sdl/include/SDL_opengles.h"
		"${THIRDPARTYDIR}/sdl/include/SDL_opengl_glext.h"
		"${THIRDPARTYDIR}/sdl/include/SDL_opengl.h"
		"${THIRDPARTYDIR}/sdl/include/SDL_pixels.h"
		"${THIRDPARTYDIR}/sdl/include/SDL_platform.h"
		"${THIRDPARTYDIR}/sdl/include/SDL_power.h"
		"${THIRDPARTYDIR}/sdl/include/SDL_quit.h"
		"${THIRDPARTYDIR}/sdl/include/SDL_rect.h"
		"${THIRDPARTYDIR}/sdl/include/SDL_render.h"
		"${THIRDPARTYDIR}/sdl/include/SDL_revision.h"
		"${THIRDPARTYDIR}/sdl/include/SDL_rwops.h"
		"${THIRDPARTYDIR}/sdl/include/SDL_scancode.h"
		"${THIRDPARTYDIR}/sdl/include/SDL_shape.h"
		"${THIRDPARTYDIR}/sdl/include/SDL_stdinc.h"
		"${THIRDPARTYDIR}/sdl/include/SDL_surface.h"
		"${THIRDPARTYDIR}/sdl/include/SDL_system.h"
		"${THIRDPARTYDIR}/sdl/include/SDL_syswm.h"
		"${THIRDPARTYDIR}/sdl/include/SDL_test_assert.h"
		"${THIRDPARTYDIR}/sdl/include/SDL_test_common.h"
		"${THIRDPARTYDIR}/sdl/include/SDL_test_compare.h"
		"${THIRDPARTYDIR}/sdl/include/SDL_test_crc32.h"
		"${THIRDPARTYDIR}/sdl/include/SDL_test_font.h"
		"${THIRDPARTYDIR}/sdl/include/SDL_test_fuzzer.h"
		"${THIRDPARTYDIR}/sdl/include/SDL_test.h"
		"${THIRDPARTYDIR}/sdl/include/SDL_test_harness.h"
		"${THIRDPARTYDIR}/sdl/include/SDL_test_images.h"
		"${THIRDPARTYDIR}/sdl/include/SDL_test_log.h"
		"${THIRDPARTYDIR}/sdl/include/SDL_test_md5.h"
		"${THIRDPARTYDIR}/sdl/include/SDL_test_random.h"
		"${THIRDPARTYDIR}/sdl/include/SDL_thread.h"
		"${THIRDPARTYDIR}/sdl/include/SDL_timer.h"
		"${THIRDPARTYDIR}/sdl/include/SDL_touch.h"
		"${THIRDPARTYDIR}/sdl/include/SDL_types.h"
		"${THIRDPARTYDIR}/sdl/include/SDL_version.h"
		"${THIRDPARTYDIR}/sdl/include/SDL_video.h"

	)

	target_sources(
		${target} PRIVATE

		${SDL2_HEADER_FILES}
	)

	source_group(
		"Header Files//SDL2"
		FILES
		${SDL2_HEADER_FILES}
	)

	target_link_directories(
		${target} PRIVATE

		# linux32 / linux64
		"$<$<AND:${IS_32BIT},${IS_LINUX}>:${THIRDPARTYDIR}/sdl/lib/linux/x86>"
		"$<$<AND:${IS_64BIT},${IS_LINUX}>:${THIRDPARTYDIR}/sdl/lib/linux/x64>"

		# osx32 / osx64
		"$<$<AND:${IS_32BIT},${IS_OSX}>:${THIRDPARTYDIR}/sdl/lib/osx/x86>"
		"$<$<AND:${IS_64BIT},${IS_OSX}>:${THIRDPARTYDIR}/sdl/lib/osx/x64>"

		# win32 / win64
		"$<$<AND:${IS_32BIT},${IS_WINDOWS}>:${THIRDPARTYDIR}/sdl/lib/win/x86>"
		"$<$<AND:${IS_64BIT},${IS_WINDOWS}>:${THIRDPARTYDIR}/sdl/lib/win/x64>"
	)

	target_link_libraries(
		${target} PRIVATE

		SDL2
	)

	target_include_directories(
		${target} PRIVATE

		"${THIRDPARTYDIR}/sdl/include"
	)
endfunction()
