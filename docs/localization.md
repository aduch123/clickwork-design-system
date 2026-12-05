# Localization — approved V19 direction

- English default, Amharic selectable from preview menu or Profile; update document language and visible/accessibility strings without restarting the app.
- Preserve Latin ClickWork wordmark and mock employer names. Use Ethiopic font stack and locale-specific line-height/spacing; English Digital Craft unchanged.
- Currency display uses ብር in Amharic, retains identical amounts and compensation periods. Gregorian dates/EAT retained; no Ethiopian calendar conversion.
- Stable English identifiers underpin navigation, saved jobs, scenario and recruitment data. Search indexes English and translated mock titles/metadata.
- Translation lookup is prototype presentation logic, not a production i18n architecture. Flutter implementation should use ARB keys, ICU plurals and reviewed locale-specific formats. Native language and real-device review outstanding.

The V22 Amharic lookup and date names are ported into reference_locale.dart and used by CwLocale/CwText; translated search is implemented. ARB/ICU production migration and native-language review remain open. No font binaries committed. Gregorian/EAT remains the approved prototype display; production calendar decision requires review.
