extends Node
## Central locale and preference service. Use Localization.set_language(code).
signal language_changed(locale: String)
const LOCALES = ["en", "vi", "zh_CN", "ja"]
const LANGUAGE_NAMES = ["English", "Tiếng Việt", "简体中文", "日本語"]
const SETTINGS_PATH = "user://settings.cfg"
var current_locale: String = "en"

func _ready() -> void:
	var config := ConfigFile.new()
	var selected := resolve_locale(OS.get_locale())
	if config.load(SETTINGS_PATH) == OK:
		var saved: String = str(config.get_value("localization", "locale", selected))
		if saved in LOCALES:
			selected = saved
	current_locale = selected
	TranslationServer.set_locale(selected)

func resolve_locale(value: String) -> String:
	var normalized := value.replace("-", "_").to_lower()
	var language := normalized.get_slice("_", 0)
	if language == "zh":
		return "zh_CN" # Only Simplified Chinese is supported in this release.
	if language in ["en", "vi", "ja"]:
		return language
	return "en"

func set_language(locale: String) -> Error:
	if locale not in LOCALES:
		return ERR_INVALID_PARAMETER
	current_locale = locale
	TranslationServer.set_locale(locale)
	language_changed.emit(locale)
	var config := ConfigFile.new()
	var load_error := config.load(SETTINGS_PATH)
	if load_error != OK and load_error != ERR_FILE_NOT_FOUND:
		return load_error # Do not overwrite an unreadable settings file.
	config.set_value("localization", "locale", locale)
	return config.save(SETTINGS_PATH)
