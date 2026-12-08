//
//  Magazine.swift
//  Okiri
//
//  Design tokens of the magazine article reader (December 2026): the type scale,
//  the reading measure and rhythm, figure and hero proportions, and the ornament
//  sizes. Drawing values only; the rules of the page (where photos and the pull
//  quote go, reading time) live in `ArticleLayout` with their numbers in `Tuning`.
//
//  Every size here is a design size at the default text setting: the reader scales
//  them with Dynamic Type (`scaledFont`, `Theme.scaledFontValue`, `@ScaledMetric`).
//

import Foundation
import SwiftUI

/// The reader's type scale (points at the default text size).
enum MagazineType {
    /// The headline under a photo (serif display).
    static let headline: CGFloat = 32
    /// The headline of the text-first layout, set larger with no photo above it.
    static let headlineTextFirst: CGFloat = 36
    /// The standfirst under the headline (serif).
    static let standfirst: CGFloat = 19
    /// Kicker above the headline (sans, tracked capitals).
    static let kicker: CGFloat = 12
    /// The outlet's name in the masthead of the text-first layout (serif capitals).
    static let masthead: CGFloat = 22
    /// Byline facts: outlet, date, reading time.
    static let byline: CGFloat = 13
    /// Body text (serif): the tappable words.
    static let body: CGFloat = 19
    /// Headings inside the body.
    static let heading: CGFloat = 23
    /// The drop cap, as a multiple of the body size (about three lines deep).
    static let dropCapScale: CGFloat = 3.6
    /// Pull quote (serif italic).
    static let pullQuote: CGFloat = 25
    /// Figure captions and credits.
    static let caption: CGFloat = 13
    static let credit: CGFloat = 11
    /// Footer headings (tracked capitals) and footer text.
    static let footerHeading: CGFloat = 11
    static let footerText: CGFloat = 14
    /// Letter spacing of tracked capitals (kicker, masthead, footer headings).
    static let tracking: CGFloat = 1.4
}

/// The reader's spacing and proportions.
enum MagazineSpace {
    /// Side margin of the text column on a phone.
    static let gutter: CGFloat = 22
    /// Widest the text column grows (a comfortable measure of about 65 characters).
    static let measure: CGFloat = 620
    /// Widest a full-width figure or the hero grows on a large screen.
    static let wideMeasure: CGFloat = 860
    /// Space between body paragraphs.
    static let paragraph: CGFloat = 22
    /// Space between the lines of a paragraph.
    static let lineSpacing: CGFloat = 9
    /// Space between words.
    static let wordSpacing: CGFloat = 5
    /// Space between the drop cap and the text beside it.
    static let dropCapGap: CGFloat = 8
    /// Space above and below a figure, pull quote or section break.
    static let figure: CGFloat = 30
    /// Inset figures are this fraction of the text column.
    static let insetFigureWidth: CGFloat = 0.78
    /// Space between a photo and its caption.
    static let caption: CGFloat = 8
    /// Space between the header blocks (kicker, headline, standfirst, byline).
    static let header: CGFloat = 14
    /// Height of the hero when the photo's own proportions are unknown, and its bounds.
    static let heroDefaultHeight: CGFloat = 340
    static let heroMinHeight: CGFloat = 260
    static let heroMaxHeight: CGFloat = 480
    /// How much slower the hero photo moves than the page (0: fixed to the page, 1: still).
    static let heroParallax: CGFloat = 0.35
    /// Space the top bar's glass buttons keep clear above the text-first masthead.
    static let topBarClearance: CGFloat = 64
    /// The rule above the footer and around the masthead.
    static let ruleWeight: CGFloat = 0.5
    static let heavyRuleWeight: CGFloat = 2
    /// The accent bar beside a pull quote.
    static let quoteBarWidth: CGFloat = 3
    /// Corner radius of inline figures (full-width figures are square-edged).
    static let figureRadius: CGFloat = 14
    /// The end-of-article mark.
    static let endMark: CGFloat = 9
    /// The section-break ornament's dots.
    static let ornamentDot: CGFloat = 5
    static let ornamentSpacing: CGFloat = 10
}

/// The reader's colours over the app's dark palette.
enum MagazineColor {
    /// Text set on a photo (the hero's facts) and the photo viewer's chrome.
    static let onPhoto = Color.white
    /// The gradient laid over the bottom of the hero so the page flows out of it.
    static let heroScrimTop = Color.black.opacity(0.35)
    /// The full-screen photo viewer's ground.
    static let viewerGround = Color.black
    /// The rule colour (hairlines between header, body and footer).
    static let rule = Theme.border
    /// A photo that is loading or failed: the tertiary well.
    static let placeholder = Theme.backgroundTertiary
}
