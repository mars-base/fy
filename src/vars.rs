// Global constants and thread-safe mutable state

pub const APP_NAME: &str = env!("CARGO_PKG_NAME");
pub const APP_VERSION: &str = env!("CARGO_PKG_VERSION");
pub const APP_DESCRIPTION: &str = "Translate text to target language.";
pub const APP_USAGE: &str = "fy [target language: zh/en/..] [optional: text, or from clipboard]";

pub const GOOGLE_API_URL: &str = "https://translate.google.com/translate_a/single";
pub const SUPPORTED_LANGUAGES: &[&str] = &[
    "zh", "en", "ja", "fr", "es", "ru", "la", "ko", "tw", "hi", "pt", "de", "tr", "it", "id",
];

// Language list: (code, native_name, english_name)
pub const LANGUAGE_MAP: &[(&str, &str, &str)] = &[
    ("zh", "中文", "Chinese"),
    ("en", "英文", "English"),
    ("ja", "日文", "Japanese"),
    ("fr", "法文", "French"),
    ("es", "西班牙文", "Spanish"),
    ("ru", "俄语", "Russian"),
    ("la", "拉丁文", "Latin"),
    ("ko", "韩文", "Korean"),
    ("tw", "繁体中文", "Traditional Chinese"),
    ("hi", "印地文", "Hindi"),
    ("pt", "葡萄牙文", "Portuguese (Brazil)"),
    ("de", "德文", "German"),
    ("tr", "土耳其文", "Turkish"),
    ("it", "意大利文", "Italian"),
    ("id", "印尼文", "Indonesian"),
];

// Language code mapping: fy code → MyMemory code
pub const MYMEMORY_LANG_MAP: &[(&str, &str)] = &[
    ("zh", "zh-CN"),
    ("en", "en-US"),
    ("ja", "ja-JP"),
    ("fr", "fr-FR"),
    ("es", "es-ES"),
    ("ru", "ru-RU"),
    ("la", "la"),
    ("ko", "ko-KR"),
    ("tw", "zh-TW"),
    ("hi", "hi-IN"),
    ("pt", "pt-BR"),
    ("de", "de-DE"),
    ("tr", "tr-TR"),
    ("it", "it-IT"),
    ("id", "id-ID"),
];

pub const MYMEMORY_API_URL: &str = "https://api.mymemory.translated.net/get";
