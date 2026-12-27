//
//  DesignTokenValues.swift
//  AkinFrontBackModels
//
//  The one source of every Map Mates design token value: colours, gradients, type, spacing,
//  radius, icon sizes, shadows, font weights and motion. Nothing else types a token value.
//
//  The values are plain data, hex strings and numbers, so every platform reads the same ones
//  and converts them itself: the iOS client's `akin/Support/DesignTokens.swift` turns them into
//  `Color`, `UIColor`, `Font` and `CGFloat`, Android reads them through the contracts bridge, and
//  the akin repository's `scripts/generate_design_tokens.py` parses this file (at the version
//  akin pins) to write the design-system site's CSS and serve the brand pages.
//
//  That script reads this file as data, so it keeps one shape: nested enums of `public static
//  let` constants whose values are literals, references to another constant in this file, or
//  `ThemedColor(...)` and `Point(horizontal:vertical:)`. Anything else stops the script with the
//  line number.
//  The types those values use are in DesignTokenValueTypes.swift.
//
//  Colours are upper-case `"#RRGGBB"`. Rules that are prose rather than values, such as the
//  component contracts and the seat rule, are in the akin repository's DESIGN_CONTRACTS.md.
//
//  ScottLint exception: the 10 nested enums stay inside `DesignTokenValues` in this one file.
//  akin's `scripts/generate_design_tokens.py` and akin-server-side's `DesignTokenSourceReader`
//  parse only this file, and only enums nested inside `public enum DesignTokenValues`, so
//  splitting them into their own files would drop design tokens. ScottLint has no inline
//  ignore directive, so this exception is recorded here and in the progress manifest.
//

// swiftlint:disable file_length
// periphery:ignore - every token is published to the design-system site and the clients
// swiftlint:disable:next type_body_length
public enum DesignTokenValues {
    /// The primitive layer: raw colours by name. Views never read these; each semantic colour in
    /// `Colors` names the steps it uses.
    public enum Palette {
        public static let white = "#FFFFFF"
        public static let grey50 = "#FAFAFA"
        public static let grey100 = "#F7F7F7"
        public static let grey500 = "#818181"
        public static let grey600 = "#707070"
        public static let grey800 = "#4A4A4A"
        public static let coral500 = "#F6465A"
        public static let coral600 = "#FF365C"
        public static let coral700 = "#FF224C"
        public static let coral800 = "#D63D4E"
        public static let rose500 = "#EC4E65"
        public static let teal400 = "#3EC9B4"
        public static let cyan400 = "#22CCFF"
        public static let green600 = "#008F00"
        public static let systemBlue = "#007AFF"
        public static let green400 = "#67FD91"
        public static let teal500 = "#60D9B0"
        public static let blue400 = "#609DC9"
        public static let violet400 = "#7F7CB5"
        public static let cyan700 = "#007A99"
        public static let grey200 = "#E3E3E3"
        public static let goGreen = "#00FF94"
        public static let romancePink = "#FF2178"
        public static let rejectRed = "#FF214D"
        public static let coral900 = "#C4123A"
        public static let coral100 = "#FFF0F2"
        public static let coral200 = "#F0D9DE"
        public static let green800 = "#006B00"
        public static let teal700 = "#178072"
        public static let grey950 = "#121212"
        public static let grey900 = "#1E1E20"
        public static let grey850 = "#2E2E32"
        public static let grey700 = "#3A3A3C"
        public static let grey650 = "#727274"
        public static let grey550 = "#767676"
        public static let grey450 = "#8A8A8A"
        public static let grey300 = "#A8A8A8"
        public static let grey150 = "#EDEDED"
        public static let coral300 = "#FF8A96"
        public static let coral400 = "#FF5A6E"
        public static let coral950 = "#2A1418"
        public static let coral850 = "#4A2A30"
        public static let teal300 = "#4FDCC6"
        public static let cyan300 = "#4FC3E8"
        public static let green300 = "#5FE096"
        public static let green500 = "#3FD07A"
        public static let blue300 = "#4DA2FF"
        public static let trueBlack = "#000000"
        public static let trueWhite = "#FFFFFF"
        public static let logoTeal = "#59E3F4"
        public static let logoBlue = "#5D97F9"
        public static let logoViolet = "#7350FA"
        public static let logoPink = "#FB3B8A"
        public static let cyan500 = "#1BA3CC"
        public static let goGreenDark = "#00CC76"
        public static let green500Dark = "#27793B"
        public static let romanceDark = "#D91B65"
        public static let rejectDark = "#D91B41"
        public static let coral750 = "#C9203F"
        public static let cyan800 = "#0B5F75"
        public static let coral900Dark = "#A81733"
        public static let coral500Night = "#80242F"
        public static let violet400Night = "#42405E"
        public static let blue400Night = "#325269"
        public static let teal500Night = "#32715C"
        public static let green400Night = "#36844B"
        public static let greenCallB17 = "#2FD159"
        public static let grey250 = "#C2C2C2"
        public static let grey225 = "#D1D1D1"
        public static let greyWarm350 = "#A69E9E"
        public static let violet300 = "#9A96DE"
        public static let cyan200 = "#8FE3FF"
        public static let violet700 = "#4B2FB8"
        public static let violet200 = "#C8C5F0"
        public static let purple200 = "#D9A8F0"
        public static let purple400 = "#B86FDC"
        public static let purple700 = "#7B2D9E"
        public static let purple800 = "#6D2A8C"
        public static let grey630 = "#636363"
        public static let coralLargeFill = "#FF5062"
        public static let coralFillAnySize = "#EC0241"
        public static let nightPlum = "#131113"
        public static let nightPlumRaised = "#26202A"
        public static let neonCyan = "#6FE8F7"
        public static let neonViolet = "#B58CFF"
        public static let neonPink = "#FF6FA8"
        public static let clipCardLineLight = "#ECEAF2"
        public static let clipSoonLineLight = "#D5D5DE"
        public static let clipInkLight = "#3A3A3A"
        public static let clipInkMutedLight = "#6B6B6B"
        public static let clipEyebrowInkLight = "#5B3BD9"
        public static let clipLinkLight = "#B01F35"
        public static let clipSecondaryLineLight = "#FFC9D1"
        public static let clipTintFillLight = "#ECE8FD"
        public static let clipTintFillDark = "#2A2440"
        public static let clipTintInkDark = "#C9B5FF"
        public static let clipCoralTintFillLight = "#FFE8EC"
        public static let clipSuccessFillLight = "#DDF6F1"
        public static let clipSuccessFillDark = "#12302B"
        public static let clipSuccessInkLight = "#0F6B5F"
        public static let clipInfoFillLight = "#E7F2FD"
        public static let clipInfoFillDark = "#14243A"
        public static let clipInfoInkLight = "#1D5C96"
        public static let clipInfoInkDark = "#8CC4FF"
        public static let clipWarnFillLight = "#FFF1D6"
        public static let clipWarnFillDark = "#3A2E14"
        public static let clipWarnInkLight = "#7A4B00"
        public static let clipWarnInkDark = "#FFD58A"
        public static let clipWarnDotLight = "#E0A100"
        public static let clipWarnDotDark = "#FFC857"
        public static let clipSoonFillLight = "#ECECF2"
        public static let clipSoonFillDark = "#2A2A2E"
        public static let clipSoonInkLight = "#55555F"
        public static let clipTrackLight = "#E9E9EE"
        public static let clipIconInkLight = "#6E6E7A"
        public static let clipIconInkDark = "#8E8E96"
        public static let clipCodeFillLight = "#1E1E24"
        public static let clipCodeFillDark = "#0E0E10"
        public static let clipCodeInkLight = "#E9E6FF"
    }

    /// Every semantic color carries BOTH themes. A single value here would be a light-mode value
    /// that dark mode cannot reach, which is exactly the state GOAL_LOOP15 Phase C found the app
    /// in. Consumers resolve one of the two; call sites never branch on the theme themselves.
    ///
    /// Each client resolves a colour from the current appearance when it is drawn, with
    /// `ThemedColor.hex(dark:highContrast:)`, so dark mode and Increase Contrast reach every call
    /// site without it branching. Why a colour exists is written on it here.
    ///
    /// The GOAL_LOOP30 row audit (AHIG-005), which several colours below cite for their Increase
    /// Contrast values. Increase Contrast had nothing to switch to for an identity fill, the
    /// primary button fill or the destructive label: only the structural tokens carried high
    /// contrast variants. Each value below is an EXISTING or newly added primitive and each was
    /// measured against the thing drawn on it. context-social 8.84 to 11.57 under
    /// on-context-identity; context-romance 4.71 to 7.39; context-custom 4.93 to 8.76 under white;
    /// context-custom-strong 4.93 to 8.76 light and 6.17 to 10.07 dark on surface; accent-strong
    /// 4.53 to 6.01 under white; destructive 3.76 to 6.01 as text on surface. Additive: nothing
    /// changes for a member who has not turned Increase Contrast on.
    public enum Colors {
        public static let surface = ThemedColor(light: Palette.white, dark: Palette.grey900)
        public static let surfaceDim = ThemedColor(light: Palette.grey100, dark: Palette.grey950)
        public static let surfaceRaised = ThemedColor(light: Palette.white, dark: Palette.grey850)
        public static let hairline = ThemedColor(
            light: Palette.grey200,
            dark: Palette.grey700,
            lightHighContrast: Palette.grey450,
            darkHighContrast: Palette.grey500
        )
        public static let ink = ThemedColor(light: Palette.grey800, dark: Palette.grey150)
        public static let inkMuted = ThemedColor(
            light: Palette.grey630,
            dark: Palette.grey300,
            lightHighContrast: Palette.grey800,
            darkHighContrast: Palette.grey150
        )
        public static let accent = ThemedColor(light: Palette.coral500, dark: Palette.coral400)
        public static let accentOnText = ThemedColor(light: Palette.coral800, dark: Palette.coral300)

        /// Increase Contrast: see the GOAL_LOOP30 audit on `Colors`.
        public static let accentStrong = ThemedColor(
            light: Palette.coral800,
            dark: Palette.coral800,
            lightHighContrast: Palette.coral900,
            darkHighContrast: Palette.coral900
        )

        public static let accentAlt = ThemedColor(light: Palette.teal400, dark: Palette.teal400)
        public static let link = ThemedColor(light: Palette.cyan700, dark: Palette.cyan300)
        public static let positive = ThemedColor(light: Palette.green600, dark: Palette.green500)
        // swiftlint:disable:next identifier_name
        public static let go = ThemedColor(light: Palette.green400Night, dark: Palette.green500Dark)
        public static let callGreen = ThemedColor(light: Palette.greenCallB17, dark: Palette.greenCallB17)
        public static let onCallGreen = ThemedColor(light: Palette.grey900, dark: Palette.grey900)

        /// Increase Contrast: see the GOAL_LOOP30 audit on `Colors`.
        public static let destructive = ThemedColor(
            light: Palette.coral700,
            dark: Palette.coral400,
            lightHighContrast: Palette.coral900,
            darkHighContrast: Palette.coral300
        )

        public static let onGradient = ThemedColor(light: Palette.white, dark: Palette.white)

        /// Build 27, B27-19: "The top banner looks likes shit in dark mode and maybe in light mode.
        /// The title is washed out and not following accessibility contrast requirements." He is
        /// right, and the measurement says which half. A title in on-gradient, which is white in
        /// both themes, measures against the five signature stops at 3.53, 3.85, 2.93, 1.74 and
        /// 1.31 to one in LIGHT mode: every stop fails AA and the green end fails it by four times.
        /// In DARK mode the same white measures 9.50, 9.87, 8.25, 5.75 and 4.61, because the dark
        /// stops are the same hues at roughly half their value, so white already passes there. One
        /// ink cannot serve both: near black measures 4.92 down to 4.52 in light and 1.83 down to
        /// 1.76 in dark. So the title ink is the one semantic colour on the gradient that has to
        /// flip with the theme, which is why it is its own token rather than a second use of
        /// on-gradient. grey-950 was chosen over grey-900 for headroom, 4.86 against 4.32, and over
        /// true black because the product has no other pure black ink. The gradient itself is
        /// untouched: it is brand, and darkening it to rescue white would have changed every screen
        /// it appears on.
        public static let titleContrast = ThemedColor(light: Palette.grey950, dark: Palette.white)

        public static let route = ThemedColor(light: Palette.systemBlue, dark: Palette.blue300)
        public static let linkBright = ThemedColor(
            light: Palette.cyan400,
            dark: Palette.cyan500,
            lightHighContrast: Palette.cyan400,
            darkHighContrast: Palette.cyan800
        )

        /// Increase Contrast: see the GOAL_LOOP30 audit on `Colors`.
        public static let contextSocial = ThemedColor(
            light: Palette.cyan400,
            dark: Palette.cyan500,
            lightHighContrast: Palette.cyan200,
            darkHighContrast: Palette.cyan300
        )

        public static let contextSocialStrong = ThemedColor(light: Palette.cyan700, dark: Palette.cyan800)

        /// GOAL_LOOP41 box 32. Business is the second context every member sees, so it needs an
        /// identity fill of its own. Purple at hue 280 degrees, which is 86 degrees from social
        /// cyan (194), 73 from romance coral (353) and 68 from destructive coral (349), so it
        /// cannot be mistaken for the context beside it or for a negative state. The closest colour
        /// in the system is context-custom's logo-violet at 252 degrees: 28 degrees away, and
        /// separated further by saturation 0.50 against 0.68 and value 0.86 against 0.98, so a
        /// company default and a member's own context still read apart. Same value in both themes,
        /// for the reason on-context-identity gives: the fill is saturated in both, so a fill that
        /// flipped with the theme would put a dark label on a dark fill in one of them. Measured:
        /// grey-900 (on-context-identity) on it 5.03:1, above the 4.5:1 a 15pt label owes and in
        /// the same band as context-social dark at 5.67:1 and above context-romance light at
        /// 4.71:1; the fill against the white page 3.31:1 and against the grey-900 dark surface
        /// 5.03:1, both above the 3:1 a graphical object owes.
        ///
        /// Increase Contrast: GOAL_LOOP41 box 32. purple-200 under Increase Contrast, which takes
        /// grey-900 on the fill from 5.03:1 to 8.57:1 in both themes. Additive: nothing changes for
        /// a member who has not turned Increase Contrast on.
        public static let contextBusiness = ThemedColor(
            light: Palette.purple400,
            dark: Palette.purple400,
            lightHighContrast: Palette.purple200,
            darkHighContrast: Palette.purple200
        )

        /// GOAL_LOOP41 box 32. Business as TEXT on a surface, where the identity fill cannot go:
        /// purple-400 measures 2.88:1 on white, far under the 4.5:1 text owes. Measured: purple-700
        /// on white 7.75:1, and purple-200 on the grey-900 dark surface 8.57:1. Increase Contrast
        /// takes the light step to purple-800 at 8.90:1 and leaves the dark step, which already
        /// clears it.
        public static let contextBusinessStrong = ThemedColor(
            light: Palette.purple700,
            dark: Palette.purple200,
            lightHighContrast: Palette.purple800,
            darkHighContrast: Palette.purple200
        )

        /// Increase Contrast: see the GOAL_LOOP30 audit on `Colors`.
        public static let contextRomance = ThemedColor(
            light: Palette.coral500,
            dark: Palette.coral400,
            lightHighContrast: Palette.coral300,
            darkHighContrast: Palette.coral300
        )

        public static let selectionYes = ThemedColor(light: Palette.goGreen, dark: Palette.goGreenDark)
        public static let selectionNo = ThemedColor(light: Palette.romancePink, dark: Palette.romanceDark)
        public static let selectionNeutral = ThemedColor(light: Palette.grey500, dark: Palette.grey650)
        public static let reject = ThemedColor(light: Palette.rejectRed, dark: Palette.rejectDark)
        public static let destructiveOnText = ThemedColor(light: Palette.coral900, dark: Palette.coral300)
        public static let destructiveWash = ThemedColor(light: Palette.coral100, dark: Palette.coral950)
        public static let destructiveDisabled = ThemedColor(light: Palette.coral200, dark: Palette.coral850)
        public static let positiveOnText = ThemedColor(light: Palette.green800, dark: Palette.green300)
        public static let inkPlaceholder = ThemedColor(light: Palette.grey550, dark: Palette.grey450)
        public static let hairlineStrong = ThemedColor(
            light: Palette.grey500,
            dark: Palette.grey450,
            lightHighContrast: Palette.grey600,
            darkHighContrast: Palette.grey300
        )
        public static let accentAltFill = ThemedColor(light: Palette.teal700, dark: Palette.teal700)
        public static let accentAltStrong = ThemedColor(light: Palette.teal700, dark: Palette.teal300)
        public static let shadow = ThemedColor(light: Palette.trueBlack, dark: Palette.trueBlack)
        public static let scrim = ThemedColor(light: Palette.trueBlack, dark: Palette.trueBlack)
        public static let onMedia = ThemedColor(light: Palette.trueWhite, dark: Palette.trueWhite)
        public static let inkOnMedia = ThemedColor(light: Palette.grey800, dark: Palette.grey800)
        public static let inkMutedOnMedia = ThemedColor(light: Palette.grey600, dark: Palette.grey600)
        public static let onContext = ThemedColor(light: Palette.white, dark: Palette.white)

        /// The words that sit on context-social and context-romance THEMSELVES, rather than on
        /// their -strong steps. The seat rule sent every white label onto the strong steps because
        /// white cannot sit on the identity colours: 1.88:1 on context-social light. That is true
        /// of WHITE and it is not true of the seat. grey-900 on the four identity fills measures
        /// 8.84:1 and 5.67:1 on social light and dark, and 4.71:1 and 5.50:1 on romance light and
        /// dark, so the pill keeps the identity colour a member recognises and the label clears
        /// body text contrast in both themes with room to spare. Same value in both themes on
        /// purpose: the fill is saturated in both, so a label that flipped with the theme would be
        /// light on light in one of them.
        public static let onContextIdentity = ThemedColor(light: Palette.grey900, dark: Palette.grey900)

        public static let contextRomanceStrong = ThemedColor(
            light: Palette.coral750,
            dark: Palette.coral900Dark
        )
        public static let controlTrack = ThemedColor(light: Palette.white, dark: Palette.grey700)
        public static let controlTick = ThemedColor(
            light: Palette.grey450,
            dark: Palette.grey450,
            lightHighContrast: Palette.grey550,
            darkHighContrast: Palette.grey300
        )
        public static let selectionYesGlyph = ThemedColor(light: Palette.green800, dark: Palette.green800)
        public static let selectionNoGlyph = ThemedColor(light: Palette.white, dark: Palette.white)
        public static let selectionNeutralGlyph = ThemedColor(light: Palette.white, dark: Palette.white)
        public static let inkMutedOnGradient = ThemedColor(light: Palette.grey250, dark: Palette.grey250)
        public static let ratingTrack = ThemedColor(light: Palette.greyWarm350, dark: Palette.greyWarm350)
        public static let searchFieldFill = ThemedColor(light: Palette.grey225, dark: Palette.grey225)

        /// The ONE fill every member created context shares. Violet because it is a brand colour
        /// that belongs to neither social (cyan) nor romance (coral), so it carries identity
        /// without implying a lean. It replaces grey-600, which was the same value as inkMuted and
        /// therefore read as DESELECTED. Measured: white on it 4.93:1, and the fill against the
        /// page 4.6:1 light and 3.37:1 dark.
        ///
        /// Increase Contrast: see the GOAL_LOOP30 audit on `Colors`.
        public static let contextCustom = ThemedColor(
            light: Palette.logoViolet,
            dark: Palette.logoViolet,
            lightHighContrast: Palette.violet700,
            darkHighContrast: Palette.violet700
        )

        /// A custom context's name as TEXT on a surface, where the fill itself cannot go. Measured
        /// against the page: 4.6:1 light, 6.17:1 dark.
        ///
        /// Increase Contrast: see the GOAL_LOOP30 audit on `Colors`.
        public static let contextCustomStrong = ThemedColor(
            light: Palette.logoViolet,
            dark: Palette.violet300,
            lightHighContrast: Palette.violet700,
            darkHighContrast: Palette.violet200
        )

        /// The label on context-custom. White in BOTH themes, because the fill is the same violet
        /// in both. The earlier version flipped to near black in dark, which only existed because
        /// the dark fill was a light grey.
        public static let onContextCustom = ThemedColor(light: Palette.white, dark: Palette.white)

        /// Build 27, B27-21: "Improve the contrast here", on a dark screenshot of the settings
        /// hub's Destructive section. MEASURED, not guessed. The two rows in that section are
        /// already fine: both draw in destructive-on-text, which measures 6.01:1 light and 7.39:1
        /// dark on surface, and the section header draws in ink-muted, 4.62:1 light and 7.88:1 dark
        /// on surface-dim. What fails is the GROUP ITSELF. The section is a card filled with
        /// surface sitting on a page filled with surface-dim, and that pair measures 1.07:1 in
        /// light and 1.13:1 in dark, so the boundary of the one group on the screen whose whole
        /// purpose is to be recognised before it is touched is invisible. WCAG 1.4.11 asks 3:1 of a
        /// graphical object and the box asks 4.5. So this is a BORDER colour for that card, not a
        /// text colour, and it is coral because the group is already coral: it reaches 5.61:1 light
        /// and 8.32:1 dark on surface-dim. The same primitives as destructive-on-text rather than a
        /// fifth coral, so a change to the brand's red moves the text and the border together.
        public static let destructiveSectionContrast = ThemedColor(
            light: Palette.coral900,
            dark: Palette.coral300
        )

        /// Scott picked option B, 2026-12-07 (design-system fix 2). The brightest coral he liked
        /// under white text: #FF5062, white on it 3.19:1. 3:1 is only enough for LARGE text, so
        /// this fill is allowed ONLY under a BOLD white label at 19pt or larger (WCAG large bold
        /// text is 14pt bold and up; 19 is our button label). It is deliberately the same in both
        /// themes: white needs a dark enough ground in both. Smaller or regular weight text on
        /// coral uses accent-fill.
        public static let accentFillLarge = ThemedColor(
            light: Palette.coralLargeFill,
            dark: Palette.coralLargeFill
        )

        /// The coral under white text of ANY size or weight: #EC0241, option A, 4.51:1, clears AA
        /// for normal text. Chosen over the existing accent-strong #D63D4E (4.53:1) because Scott
        /// found the dark coral sad or drab and asked for as bright and vivid as possible while
        /// still AA; #EC0241 is the more saturated, brighter of the two at essentially the same
        /// contrast. accent-strong is unchanged so no existing button moves; new coral fills use
        /// the role tokens.
        public static let accentFill = ThemedColor(
            light: Palette.coralFillAnySize,
            dark: Palette.coralFillAnySize
        )

        /// Page behind every clip screen. Venue App Clip flows v1 mockups, approved by Scott
        /// 2026-12-09 (Spark light, After Hours dark).
        public static let clipPage = ThemedColor(light: Palette.grey100, dark: Palette.nightPlum)

        /// Chunky cards and rows. Venue App Clip flows v1 mockups, approved by Scott 2026-12-09
        /// (Spark light, After Hours dark).
        public static let clipCard = ThemedColor(light: Palette.trueWhite, dark: Palette.grey900)

        /// Card outline (dark) and quiet dividers. Venue App Clip flows v1 mockups, approved by
        /// Scott 2026-12-09 (Spark light, After Hours dark).
        public static let clipCardLine = ThemedColor(light: Palette.clipCardLineLight, dark: Palette.grey700)

        /// Dashed outline of a Soon tile. Venue App Clip flows v1 mockups, approved by Scott
        /// 2026-12-09 (Spark light, After Hours dark).
        public static let clipSoonLine = ThemedColor(light: Palette.clipSoonLineLight, dark: Palette.grey700)

        /// Headings and row titles. Venue App Clip flows v1 mockups, approved by Scott 2026-12-09
        /// (Spark light, After Hours dark).
        public static let clipInk = ThemedColor(light: Palette.clipInkLight, dark: Palette.trueWhite)

        /// Body copy. Venue App Clip flows v1 mockups, approved by Scott 2026-12-09 (Spark light,
        /// After Hours dark).
        public static let clipInkBody = ThemedColor(light: Palette.grey800, dark: Palette.grey150)

        /// Captions and secondary lines. Venue App Clip flows v1 mockups, approved by Scott
        /// 2026-12-09 (Spark light, After Hours dark).
        public static let clipInkMuted = ThemedColor(light: Palette.clipInkMutedLight, dark: Palette.grey300)

        /// Top chip label. Venue App Clip flows v1 mockups, approved by Scott 2026-12-09 (Spark
        /// light, After Hours dark).
        public static let clipEyebrowInk = ThemedColor(
            light: Palette.clipEyebrowInkLight,
            dark: Palette.coral300
        )

        /// Top chip fill; also the dark step-number fill. Venue App Clip flows v1 mockups, approved
        /// by Scott 2026-12-09 (Spark light, After Hours dark).
        public static let clipEyebrowFill = ThemedColor(light: Palette.trueWhite, dark: Palette.coral950)

        /// Top chip outline. Venue App Clip flows v1 mockups, approved by Scott 2026-12-09 (Spark
        /// light, After Hours dark).
        public static let clipEyebrowLine = ThemedColor(light: Palette.trueWhite, dark: Palette.coral850)

        /// Text links and secondary button labels. Venue App Clip flows v1 mockups, approved by
        /// Scott 2026-12-09 (Spark light, After Hours dark).
        public static let clipLink = ThemedColor(light: Palette.clipLinkLight, dark: Palette.coral300)

        /// Primary button fill. Red is for call-to-action buttons only. Venue App Clip flows v1
        /// mockups, approved by Scott 2026-12-09 (Spark light, After Hours dark).
        public static let clipCta = ThemedColor(light: Palette.coralFillAnySize, dark: Palette.coral400)

        /// Label on clip-cta. Venue App Clip flows v1 mockups, approved by Scott 2026-12-09 (Spark
        /// light, After Hours dark).
        public static let clipOnCta = ThemedColor(light: Palette.trueWhite, dark: Palette.grey900)

        /// Secondary button fill. Venue App Clip flows v1 mockups, approved by Scott 2026-12-09
        /// (Spark light, After Hours dark).
        public static let clipSecondaryFill = ThemedColor(light: Palette.trueWhite, dark: Palette.grey900)

        /// Secondary button outline. Venue App Clip flows v1 mockups, approved by Scott 2026-12-09
        /// (Spark light, After Hours dark).
        public static let clipSecondaryLine = ThemedColor(
            light: Palette.clipSecondaryLineLight,
            dark: Palette.coral400
        )

        /// Lavender icon tile and avatar fill. Venue App Clip flows v1 mockups, approved by Scott
        /// 2026-12-09 (Spark light, After Hours dark).
        public static let clipTintFill = ThemedColor(
            light: Palette.clipTintFillLight,
            dark: Palette.clipTintFillDark
        )

        /// Icon and initials on clip-tint-fill. Venue App Clip flows v1 mockups, approved by Scott
        /// 2026-12-09 (Spark light, After Hours dark).
        public static let clipTintInk = ThemedColor(
            light: Palette.clipEyebrowInkLight,
            dark: Palette.clipTintInkDark
        )

        /// Icon tile on a to-do row. Venue App Clip flows v1 mockups, approved by Scott 2026-12-09
        /// (Spark light, After Hours dark).
        public static let clipCoralTintFill = ThemedColor(
            light: Palette.clipCoralTintFillLight,
            dark: Palette.coral950
        )

        /// Icon on clip-coral-tint-fill. Venue App Clip flows v1 mockups, approved by Scott
        /// 2026-12-09 (Spark light, After Hours dark).
        public static let clipCoralTintInk = ThemedColor(light: Palette.clipLinkLight, dark: Palette.coral300)

        /// Benefit and done chips and icon tiles (light green success tone). Venue App Clip flows
        /// v1 mockups, approved by Scott 2026-12-09 (Spark light, After Hours dark).
        public static let clipSuccessFill = ThemedColor(
            light: Palette.clipSuccessFillLight,
            dark: Palette.clipSuccessFillDark
        )

        /// Benefit and done copy and icons. Venue App Clip flows v1 mockups, approved by Scott
        /// 2026-12-09 (Spark light, After Hours dark).
        public static let clipSuccessInk = ThemedColor(
            light: Palette.clipSuccessInkLight,
            dark: Palette.teal300
        )

        /// Calm light blue info card. Venue App Clip flows v1 mockups, approved by Scott 2026-12-09
        /// (Spark light, After Hours dark).
        public static let clipInfoFill = ThemedColor(
            light: Palette.clipInfoFillLight,
            dark: Palette.clipInfoFillDark
        )

        /// Icon and emphasis on clip-info-fill. Venue App Clip flows v1 mockups, approved by Scott
        /// 2026-12-09 (Spark light, After Hours dark).
        public static let clipInfoInk = ThemedColor(
            light: Palette.clipInfoInkLight,
            dark: Palette.clipInfoInkDark
        )

        /// Pending status pill ("Not claimed yet"). Venue App Clip flows v1 mockups, approved by
        /// Scott 2026-12-09 (Spark light, After Hours dark).
        public static let clipWarnFill = ThemedColor(
            light: Palette.clipWarnFillLight,
            dark: Palette.clipWarnFillDark
        )

        /// Label on clip-warn-fill. Venue App Clip flows v1 mockups, approved by Scott 2026-12-09
        /// (Spark light, After Hours dark).
        public static let clipWarnInk = ThemedColor(
            light: Palette.clipWarnInkLight,
            dark: Palette.clipWarnInkDark
        )

        /// Dot on clip-warn-fill. Venue App Clip flows v1 mockups, approved by Scott 2026-12-09
        /// (Spark light, After Hours dark).
        public static let clipWarnDot = ThemedColor(
            light: Palette.clipWarnDotLight,
            dark: Palette.clipWarnDotDark
        )

        /// Soon chip fill. Venue App Clip flows v1 mockups, approved by Scott 2026-12-09 (Spark
        /// light, After Hours dark).
        public static let clipSoonFill = ThemedColor(
            light: Palette.clipSoonFillLight,
            dark: Palette.clipSoonFillDark
        )

        /// Soon chip label. Venue App Clip flows v1 mockups, approved by Scott 2026-12-09 (Spark
        /// light, After Hours dark).
        public static let clipSoonInk = ThemedColor(light: Palette.clipSoonInkLight, dark: Palette.grey300)

        /// Progress track; neutral icon tile. Venue App Clip flows v1 mockups, approved by Scott
        /// 2026-12-09 (Spark light, After Hours dark).
        public static let clipTrack = ThemedColor(light: Palette.clipTrackLight, dark: Palette.grey850)

        /// Icon on a Soon tile. Venue App Clip flows v1 mockups, approved by Scott 2026-12-09
        /// (Spark light, After Hours dark).
        public static let clipIconInk = ThemedColor(
            light: Palette.clipIconInkLight,
            dark: Palette.clipIconInkDark
        )

        /// Embed code block. Venue App Clip flows v1 mockups, approved by Scott 2026-12-09 (Spark
        /// light, After Hours dark).
        public static let clipCodeFill = ThemedColor(
            light: Palette.clipCodeFillLight,
            dark: Palette.clipCodeFillDark
        )

        /// Text in the embed code block. Venue App Clip flows v1 mockups, approved by Scott
        /// 2026-12-09 (Spark light, After Hours dark).
        public static let clipCodeInk = ThemedColor(
            light: Palette.clipCodeInkLight,
            dark: Palette.clipCodeInkLight
        )

        /// After Hours neon text, first stop. Venue App Clip flows v1 mockups, approved by Scott
        /// 2026-12-09 (Spark light, After Hours dark).
        public static let clipNeonCyan = ThemedColor(light: Palette.neonCyan, dark: Palette.neonCyan)

        /// After Hours neon text, middle stop; highlighted card outline. Venue App Clip flows v1
        /// mockups, approved by Scott 2026-12-09 (Spark light, After Hours dark).
        public static let clipNeonViolet = ThemedColor(light: Palette.neonViolet, dark: Palette.neonViolet)

        /// After Hours neon text, last stop. Venue App Clip flows v1 mockups, approved by Scott
        /// 2026-12-09 (Spark light, After Hours dark).
        public static let clipNeonPink = ThemedColor(light: Palette.neonPink, dark: Palette.neonPink)

        /// After Hours backdrop glow, top right. Venue App Clip flows v1 mockups, approved by Scott
        /// 2026-12-09 (Spark light, After Hours dark).
        public static let clipGlowPink = ThemedColor(light: Palette.logoPink, dark: Palette.logoPink)

        /// After Hours backdrop glow, top left. Venue App Clip flows v1 mockups, approved by Scott
        /// 2026-12-09 (Spark light, After Hours dark).
        public static let clipGlowViolet = ThemedColor(light: Palette.logoViolet, dark: Palette.logoViolet)

        /// After Hours backdrop glow, bottom; button glow. Venue App Clip flows v1 mockups,
        /// approved by Scott 2026-12-09 (Spark light, After Hours dark).
        public static let clipGlowCoral = ThemedColor(light: Palette.coral400, dark: Palette.coral400)
    }

    /// Gradient stops, angles and locations. The values views draw, such as `signature`, are built
    /// from these in the extension below.
    public enum Gradients {
        /// Direction: diagonal, corner to corner: hot coral at top-right flowing to green at
        /// bottom-left. CSS: linear-gradient(to bottom left, ...). On portrait/full-screen surfaces
        /// ~165deg reads the same; on wide surfaces the corner-to-corner form is REQUIRED or the
        /// bend disappears.
        ///
        /// Source: sampled from akin/Assets.xcassets/backgroundGradient.imageset (the asset all
        /// gradient screens use)
        ///
        /// Usage: greet-flow surfaces, launch, and celebration banners only; NEVER as chrome on
        /// auth or utility screens. Sanctioned utility-screen exceptions, and there are exactly
        /// two: (1) the SettingsDetail header band (user-approved 2026-07-13, GOAL_LOOP2); (2) the
        /// Settings hub header band in AccountSettingsView (GOAL_LOOP6 round 1, 2026-07-28). Both
        /// are 52pt bands, and that height is part of the exception, not incidental: at 52pt the
        /// gradient reads as a title bar, while the hub's former 80pt version read as a greet-flow
        /// hero on a utility screen. The hub and the detail screens it pushes are one navigational
        /// family, so the band must be identical on both or the chrome flips mid navigation. Any
        /// further exception requires the same 52pt band form plus its own entry in this list.
        public static let signatureLight = [
            Palette.coral500,
            Palette.violet400,
            Palette.blue400,
            Palette.teal500,
            Palette.green400
        ]
        /// Dark rationale: The same five hues at 52 percent of their value. The gradient is brand
        /// and its HUES do not change with the theme, but its luminance has to: a band that stays
        /// at 205 relative luminance above an 18 luminance page is the only thing a member scanning
        /// at lowest brightness can look at, which is the opposite of what they turned dark mode on
        /// for. Dimming rather than restating keeps the coral to green identity intact and keeps
        /// the two themes derivable from one set of stops.
        public static let signatureDark = [
            Palette.coral500Night,
            Palette.violet400Night,
            Palette.blue400Night,
            Palette.teal500Night,
            Palette.green400Night
        ]
        /// 180 is straight down. `signature` derives its start and end points from this.
        public static let signatureAngle: Double = 165

        /// Direction: top-leading to bottom-trailing
        ///
        /// Source: sampled from the brand icon newBlueMapMatesicon; the canonical colouring of the
        /// mapMatesFullName wordmark
        ///
        /// Usage: the Map Mates wordmark only. It is the LOGO, not the signature gradient, and the
        /// two are not interchangeable: the signature gradient runs coral to green, this one runs
        /// teal to pink. Identical in both themes, because a logo does not change colour with a
        /// system setting.
        public static let logotypeColors = [
            Palette.logoTeal,
            Palette.logoBlue,
            Palette.logoViolet,
            Palette.logoPink
        ]

        /// Status: Provisional. Fix 1: Scott chose the round 5 per-stop-darkened, flipped version
        /// ('use this one with the line ... Lets keep it moving', 2026-12-08). It keeps a visible
        /// darker band where the darkened blue 3970CF sits; Scott accepted that for now.
        ///
        /// Direction: diagonal, corner to corner, flipped: pink and magenta at the top-left behind
        /// the text, light cyan at the bottom-right corner. CSS: linear-gradient(to top left, ...).
        ///
        /// Interpolation: Linear in sRGB between the five evenly spaced stops, as rendered by
        /// SwiftUI LinearGradient and CSS linear-gradient.
        ///
        /// Rim: thin white hairline, 1.3pt, inside the edge, fading from full white on the side
        /// facing the light to 40% and 14% opacity on the far side
        ///
        /// Light: tilt-driven specular streak: the bright signature gradient
        /// (semantic.gradient.signature) masked by a soft band rotated 22 degrees that slides
        /// across the card with the phone roll (-30 to 30 degrees, CoreMotion device motion on
        /// device). A wide soft band at 0.30 opacity and a narrow bright band at 0.85 (band
        /// strength 0.85). Over the text block the streak is dimmed to 4% and reaches full strength
        /// below it.
        ///
        /// Text: white (semantic.color.on-gradient). Demo copy: 'Welcome,' / 'Sample Tea Company' /
        /// 'We just sent you two people. Help us send more.'
        ///
        /// Contrast: Worst of 5 tilts (-30, -15, 0, 15, 30 degrees), measured on rendered pixels:
        /// headline (27pt bold) 4.60:1 (needs 3:1), body (19pt regular) 4.59:1 (needs 4.5:1). Both
        /// pass AA.
        ///
        /// Swift: BrandGlassCard in akin/Support/DesignKit/BrandGlassCard.swift; nothing
        /// instantiates it yet.
        ///
        /// Usage: Provisional brand glass card. Not yet used on any screen.
        ///
        /// Site banner: The bar at the top of the brand page ('Spontaneously meet wonderful
        /// people.') uses this gradient with the thin white hairline rim and a static streak of
        /// light. White text there measures at least 4.81:1 on rendered pixels.
        public static let brandGlassColors = [
            Palette.logoTeal,
            "#3970CF",
            Palette.logoViolet,
            "#B730CF",
            "#DD0B72"
        ]
        public static let brandGlassLocations: [Double] = [0, 0.25, 0.5, 0.75, 1]
        /// Unit points from the v5 demo (akin-scratch/glass-demo, -dir flip). The first stop is at
        /// the start point (bottom-right).
        public static let brandGlassStart = Point(horizontal: 0.671, vertical: 0.97)
        public static let brandGlassEnd = Point(horizontal: 0.329, vertical: 0.03)

        /// Source: Venue clip comp 'A, Spark' (light), hero. The round-1 icon gradient.
        ///
        /// Usage: Light-mode bold gradient hero, rounded only at the bottom (hero radius 36). White
        /// text sits on it; check contrast per placement.
        public static let sparkHeroColors = [
            Palette.logoTeal,
            Palette.logoBlue,
            Palette.logoViolet,
            "#C03BD8",
            Palette.logoPink
        ]
        public static let sparkHeroLocations: [Double] = [-0.08, 0.2, 0.52, 0.76, 1.04]
        public static let sparkHeroAngle: Double = 200

        /// Source: Venue clip comp 'C, After Hours' (dark), page background.
        ///
        /// Usage: Dark-mode page backdrop: warm near-black with pink, violet and coral glows.
        public static let afterHoursBackdropBase = Palette.nightPlum
        public static let afterHoursBackdropLayers = [
            "radial-gradient(430px 330px at 105% -4%, rgba(251,59,138,0.34), transparent 70%)",
            "radial-gradient(400px 320px at -10% 10%, rgba(115,80,250,0.34), transparent 70%)",
            "radial-gradient(500px 300px at 50% 118%, rgba(255,90,110,0.16), transparent 70%)"
        ]

        /// Source: Venue clip comp 'C, After Hours', bottom sheet.
        ///
        /// Usage: Dark-mode sheets.
        public static let afterHoursSheetColors = [Palette.nightPlumRaised, Palette.grey900]
        public static let afterHoursSheetLocations: [Double] = [0, 0.4]
        public static let afterHoursSheetAngle: Double = 180

        /// Glow: drop-shadow(0 0 14px rgba(181,140,255,0.45))
        ///
        /// Source: Venue clip comp 'C, After Hours', headline text fill.
        ///
        /// Usage: Dark-mode display headline accent only, large bold text.
        public static let afterHoursNeonTextColors = [
            Palette.neonCyan,
            Palette.neonViolet,
            Palette.neonPink
        ]
        public static let afterHoursNeonTextLocations: [Double] = [0, 0.55, 1]
        public static let afterHoursNeonTextAngle: Double = 90
    }

    /// The type scale in points, before Dynamic Type scales it. The `- weight:`, `- color:`,
    /// `- alias-of:`, `- deprecated:`, `- case:` and `- tracking:` lines that end a step's comment
    /// are read by the token script and shown on the brand page; a step without `- weight:` is
    /// regular.
    public enum TypeScale {
        public static let hero: Double = 34
        public static let heading: Double = 28

        /// - color: on-gradient
        /// - alias-of: display
        /// - deprecated: Folded into display (34) on 2026-12-07 (design-system fix 5). Kept at 30
        ///   so no existing call site moves; new designs use display.
        public static let banner: Double = 30
        public static let body: Double = 19

        /// - color: ink-muted
        public static let caption: Double = 15
        public static let control: Double = 17

        /// Same 34pt as hero, named for the top of a page or a celebration line. Replaces the 30pt
        /// banner step, which is kept as an alias below.
        ///
        /// - alias-of: hero
        public static let display: Double = 34

        /// Section and card titles between heading (28) and body (19).
        public static let title: Double = 23

        /// Secondary body copy, row details, supporting text. Same size as control.
        public static let bodySm: Double = 17

        /// ONLY short uppercase bold labels: chips, field labels, status pills, badges. Never for a
        /// sentence, a row detail or anything a person has to read at length. The smallest readable
        /// size is caption (15).
        ///
        /// Content: short: one to three words
        ///
        /// - weight: bold
        /// - case: uppercase
        /// - tracking: 0.06
        public static let label: Double = 13

        /// The brand face at its normal weight.
        ///
        /// Emphasis comes from size in every case but one. GOAL_LOOP27 note 8 asked for weight as
        /// well, so `font(_:weight:)` can reach the bold cut on purpose now; anything that
        /// passes no weight still gets this face.
        public static let fontName = "AvalonPlain"
        /// The bold cut of the same family.
        ///
        /// Two things select it and nothing else does: the Bold Text accessibility setting, and a
        /// call site that asks for semibold or heavier.
        public static let boldFontName = "Avalon-Bold"
        /// The fonts the design-system site falls back to where the brand face is not installed.
        public static let webFallbackFonts = ["Century Gothic", "Questrial", "Poppins Light"]
    }

    public enum Radius {
        public static let card: Double = 16
        public static let capsule: Double = 999
        public static let sheet: Double = 24
        public static let input: Double = 12
        public static let hero: Double = 36
    }

    /// The spacing scale. A cell names a step rather than typing a number, so two neighbours cannot
    /// end up with different gaps the next time somebody adds a cell (GOAL_LOOP28 item 3.2, note
    /// B17-03).
    public enum Spacing {
        public static let hairline: Double = 2
        public static let tight: Double = 4
        public static let snug: Double = 8
        public static let cosy: Double = 12
        public static let roomy: Double = 16
        public static let loose: Double = 20
        public static let open: Double = 24
        // swiftlint:disable:next identifier_name
        public static let xl: Double = 32
        public static let xxl: Double = 40
        /// Spacing with a JOB rather than only a size. A gap is a property of the seam between two
        /// elements, so it is named once here where both sides can read it, rather than aliased on
        /// whichever view happens to compose the rows. Naming it on one of the two neighbours makes
        /// the other one depend on that neighbour for its own padding, which is GL28 Part 11 rules
        /// UC-MOD-001 and UC-CUPID-001. See notes.spacing-between-neighbours in DESIGN_CONTRACTS.md
        /// for why this seam wants this step.
        public static let betweenNeighbours: Double = roomy
    }

    /// Bottom bar glyph sizes, in points. `barGlyph` is the box the Account and Add glyphs fill.
    /// `barFigureHeight` is the height of the Nearby figure (the woman looking at her phone), whose
    /// art is a tall narrow shape that a square box shrinks to a sliver. Its width follows from the
    /// art's own proportions, so it is not a token. This is the only place either number is
    /// written: views and tests read these constants, and the brand page and the comps read the
    /// `--icon-size-*` properties the token script generates from them, never a copy. History: 26
    /// square drew about 8.5pt wide (2026-07-30 reviewer note, 'way too small'); 41.6pt tall (26 x
    /// 1.6) until 2026-12-12; since then the January 2026 height. The icon row is
    /// HomeView.BarMetrics.iconRowHeight, so the figure may not exceed it.
    public enum IconSize {
        public static let barGlyph: Double = 26
        public static let barFigureHeight: Double = 61
    }

    /// Box shadows, in the CSS `box-shadow` form the design-system site draws them in.
    public enum Shadow {
        public static let soft = "0 8px 30px rgba(0,0,0,0.10)"
        public static let tight = "0 2px 8px rgba(0,0,0,0.06)"
        public static let glowCoral = "0 12px 26px rgba(246,70,90,0.40)"
        public static let chunkyCard = "0 22px 44px rgba(90,40,160,0.26)"
        public static let glowNeonCoral = "0 0 34px rgba(255,90,110,0.60)"
        public static let glowNeonTeal = "0 0 22px rgba(79,220,198,0.35)"
    }

    /// Which cut a role may use. Avalon ships two cuts, Avalon.ttf (400) and Avalon_Bold.ttf (700),
    /// and bold is now allowed for exactly two roles: headings and button labels. Everything else,
    /// body text, captions, field labels, list cells, stays regular, and emphasis there still comes
    /// from size. Each role names one of the two weight steps, so a third role cannot appear
    /// without being named here. Approved by Scott 2026-12-07 (design-system fix 4). The type-scale
    /// steps keep their own `- weight:` lines; changing a size to bold is a separate decision per
    /// step.
    public enum FontWeight {
        public static let regular: Weight = .regular
        public static let bold: Weight = .bold
        public static let heading: Weight = bold
        public static let button: Weight = bold
        public static let text: Weight = regular
    }

    /// Transition lengths in seconds, and the easing curve the design-system site uses.
    public enum Motion {
        public static let fastSeconds: Double = 0.2
        public static let baseSeconds: Double = 0.3
        public static let slowSeconds: Double = 0.35
        public static let curve = "ease-out"
    }
}
