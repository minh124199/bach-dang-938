#include "sky_native_metrics.hpp"

#include <godot_cpp/core/class_db.hpp>
#include <godot_cpp/godot.hpp>
#include <gdextension_interface.h>

namespace {
void initialize_sky_native(godot::ModuleInitializationLevel level) {
	if (level == godot::MODULE_INITIALIZATION_LEVEL_SCENE) {
		GDREGISTER_CLASS(godot::SkyNativeMetrics);
	}
}

void uninitialize_sky_native(godot::ModuleInitializationLevel level) {
	(void)level;
}
} // namespace

extern "C" {
GDExtensionBool GDE_EXPORT sky_native_library_init(GDExtensionInterfaceGetProcAddress get_proc_address,
		GDExtensionClassLibraryPtr library, GDExtensionInitialization *initialization) {
	godot::GDExtensionBinding::InitObject init(get_proc_address, library, initialization);
	init.register_initializer(initialize_sky_native);
	init.register_terminator(uninitialize_sky_native);
	init.set_minimum_library_initialization_level(godot::MODULE_INITIALIZATION_LEVEL_SCENE);
	return init.init();
}
}
