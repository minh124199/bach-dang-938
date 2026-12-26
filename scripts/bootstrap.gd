extends Control

@onready var selector: OptionButton = $Center/Message/Language
@onready var status: Label = $Center/Message/Status
var save_status_key: String = ""

func _ready() -> void:
	for language_name in Localization.LANGUAGE_NAMES:
		selector.add_item(language_name)
	selector.select(Localization.LOCALES.find(Localization.current_locale))
	selector.item_selected.connect(_on_language_selected)
	Localization.language_changed.connect(_refresh)
	_refresh(Localization.current_locale)

func _on_language_selected(index: int) -> void:
	if index < 0 or index >= Localization.LOCALES.size():
		return
	var result: Error = Localization.set_language(Localization.LOCALES[index])
	save_status_key = "LANGUAGE_SAVED" if result == OK else "LANGUAGE_SAVE_FAILED"
	status.text = tr(save_status_key)

func _refresh(locale: String) -> void:
	# Desktop prototype font selection; native fallback covers other scripts if installed.
	# For release, replace with approved bundled, licensed locale-specific fonts.
	var font := SystemFont.new()
	if locale == "ja":
		font.font_names = PackedStringArray(["Noto Sans CJK JP", "Yu Gothic", "Hiragino Sans", "sans-serif"])
	elif locale == "zh_CN":
		font.font_names = PackedStringArray(["Noto Sans CJK SC", "Microsoft YaHei", "PingFang SC", "sans-serif"])
	else:
		font.font_names = PackedStringArray(["Noto Sans", "Arial", "sans-serif"])
	font.allow_system_fallback = true
	var localized_theme := Theme.new()
	localized_theme.default_font = font
	theme = localized_theme
	selector.select(Localization.LOCALES.find(locale))
	$Center/Message/Title.text = tr("APP_TITLE")
	$Center/Message/Subtitle.text = tr("BOOTSTRAP_SUBTITLE")
	$Center/Message/Note.text = tr("BOOTSTRAP_NOTE")
	$Center/Message/LanguageLabel.text = tr("SETTINGS_LANGUAGE")
	status.text = tr(save_status_key) if not save_status_key.is_empty() else ""
