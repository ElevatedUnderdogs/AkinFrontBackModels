//
//  MeetMark.swift
//  AkinFrontBackModels
//
//  GOAL_LOOP31 Part 5, as revised by GOAL_LOOP29 decision D3. Want to meet, private and one
//  sided. There is no reveal, so there is no concealed window either: the window only ever
//  existed to delay a telling that no longer happens.
//

import Foundation
/// What the member is told at the moment they mark somebody.
///
/// Item 5.13. One sentence, because without it the most common outcome of using this feature is
/// silence, and the honest read of silence is that the feature is broken.
///
/// WHAT THE SENTENCE MAY NOT DO, under decision D3. It may not promise a later telling, because
/// there is no later telling: the mark is private and one sided, always, and the other member is
/// never informed at any point. The previous wording held out a condition, that they would hear
/// something if they marked back, and a condition that can be satisfied is a promise. So the
/// sentence states the silence flatly and then says what a mark is actually worth, which is the
/// sort order and nothing else.
public enum MeetMarkCopy {

    /// The expectation setting sentence, shown once when a mark is placed.
    ///
    /// It names the ranking because that is the entire effect, and a sentence that said only
    /// "nobody is told" would describe a control that does nothing.
    public static let expectation =
        "Nobody is told, at any point. It only moves you up their nearby list."

    /// The control's own label.
    ///
    /// Item 5.12 forbids an invented verb: every call to action on these screens has to exist in
    /// the app already. "I want to meet" is the operator's own phrase for this feature throughout
    /// the review, and `WantToMeetListView` is the screen named after it.
    public static let markControl = "I want to meet"

    /// The label once the mark is placed, which is the way back out of it.
    ///
    /// "UNDO I WANT TO MEET" UNTIL GOAL_LOOP34. gl29.html draws this control marked as "You want
    /// to meet", in both places it appears: `WantToMeetListView.html` draws it nineteen times on
    /// the rows, and `SingleGreetedUserView.html` draws it on the profile with the member's name
    /// after it. The older wording came from item 5.12's rule against invented verbs, read as
    /// requiring the label to be a verb the member can act on; the comp answers that differently,
    /// with a pressed toggle that states what is true and undoes it when tapped, which is what
    /// `aria-pressed="true"` on the comp's button says. The newer design is the one that ships.
    public static let rescindControl = "You want to meet"

    /// The unmarked label, with the member's name when the surface knows it.
    ///
    /// gl29.html's profile draws "I want to meet June"; its list rows draw the words alone,
    /// because the row names the member on the line above. Both come from here so the two
    /// surfaces cannot drift.
    ///
    /// - Parameter name: whose profile this is, or nil where there is no single subject.
    /// - Returns: the label.
    public static func markControl(for name: String?) -> String {
        label(markControl, name)
    }

    /// The marked label, with the member's name when the surface knows it.
    ///
    /// - Parameter name: whose profile this is, or nil.
    /// - Returns: the label.
    public static func rescindControl(for name: String?) -> String {
        label(rescindControl, name)
    }

    /// The words, then the name when there is one.
    private static func label(_ words: String, _ name: String?) -> String {
        guard let name, name.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty == false
        else { return words }
        return "\(words) \(name)"
    }
}
