//
//  ContextNameSuggestion.swift
//  AkinFrontBackModels
//
//  GOAL_LOOP31 item 2.13. What the create sheet says about a name that is close to one that
//  already exists, and why it never refuses.
//

import Foundation
/// The sentences the create sheet shows, written once so the client cannot reword them.
///
/// Every string here is the comp's, from `annotation-site/public/comps/ContextCreateSheet.html`.
/// RULE D: the published comp for a screen is what that screen must look like, and that includes
/// what it says.
public enum ContextCreateCopy {

    /// The sheet's title.
    public static let title = "Create a context"

    /// What a member is agreeing to by creating one.
    public static let subtitle =
        "Everyone can see a context you create, and anyone can join it. Name it for the thing you "
        + "want to do, not for yourself."

    /// The field's label.
    public static let fieldLabel = "Context name"

    /// Why the preview chip is violet.
    public static let colourNote =
        "Every context members create shares this colour. The built in ones have their own."

    /// What the suggestion chips are for, shown while the field is empty.
    public static let suggestionsLabel = "Tap one of these to fill the field"

    /// What the screen says once a context has been created, over the member's own chips.
    ///
    /// GL34 0.V19, from the operator's answer to Q28 (2026-10-21 12:15 AM PT): "after Create,
    /// show '<name> is yours and it is live. Other members can find it now.' over the context
    /// chips, with the created context's real name". gl29.html draws it with the sheet gone,
    /// which is where the member is actually left, and the app said nothing at all.
    ///
    /// IN THE SHARED PACKAGE beside the rest of this sheet's words, so the sentence a member
    /// reads has one spelling wherever it is drawn.
    ///
    /// - Parameter name: the created context's own display name.
    /// - Returns: the sentence.
    public static func liveConfirmation(_ name: String) -> String {
        "\(name) is yours and it is live. Other members can find it now."
    }

    /// The consequences, shown above the button at every state.
    public static let consequences =
        "Creating it publishes the name to everyone, and you cannot change the name afterwards. "
        + "You can stop participating any time, in Settings under Contexts."

    /// The primary action when the name is new.
    public static let createAction = "Create"

    /// The counter, shown once the name is long enough to be worth counting.
    ///
    /// - Parameters:
    ///   - count: how many characters are typed.
    ///   - maximum: the ceiling.
    /// - Returns: "27 of 32 characters".
    public static func counter(count: Int, maximum: Int) -> String {
        "\(count) of \(maximum) characters"
    }

    /// Where the counter starts appearing.
    ///
    /// At 24 of 32, which is the comp's own state: the counter is absent at "Bouldering" and
    /// present at "Bouldering after work group". A counter that is always there is a limit the
    /// member is being measured against from the first letter.
    public static let counterAppearsAt: Int = 24

    /// The headline when the typed name folds onto an existing context.
    ///
    /// - Parameter existing: the context already there.
    /// - Returns: "Bouldering already exists."
    public static func alreadyExistsHeadline(_ existing: String) -> String {
        "\(existing) already exists."
    }

    /// The line under it.
    public static let alreadyExistsBody =
        "Switch it on and other members will find you alongside everyone already in it."

    /// The headline when the spelling differs but the context is the same.
    ///
    /// - Parameter existing: the context already there.
    /// - Returns: "You are joining Bouldering".
    public static func joiningHeadline(_ existing: String) -> String {
        "You are joining \(existing)"
    }

    /// The line under it.
    public static let joiningBody =
        "This context is already here under that spelling, so you join the members in it and see "
        + "their spelling of the name."

    /// The action that joins.
    ///
    /// - Parameter existing: the context already there.
    /// - Returns: "Join Bouldering".
    public static func joinAction(_ existing: String) -> String { "Join \(existing)" }

    /// The headline for a near duplicate.
    ///
    /// - Parameter existing: the context already there.
    /// - Returns: "Bouldering already exists".
    public static func nearDuplicateHeadline(_ existing: String) -> String {
        "\(existing) already exists"
    }

    /// What a near duplicate would cost.
    ///
    /// - Parameters:
    ///   - memberCount: how many are already in it.
    ///   - existing: the context already there.
    /// - Returns: the sentence the comp carries.
    public static func nearDuplicateBody(memberCount: Int, existing: String) -> String {
        "\(memberCount) members are already in it. Creating a second context with nearly the same "
            + "name would split them from you, and neither group would be able to find the other."
    }

    /// The choice, spelled out.
    ///
    /// - Parameter existing: the context already there.
    /// - Returns: the sentence the comp carries.
    public static func nearDuplicateGuidance(_ existing: String) -> String {
        "Add \(existing) and you will be in it with everyone already there. If you meant something "
            + "different, keep your own name."
    }

    /// The action that joins the existing context.
    ///
    /// - Parameter existing: the context already there.
    /// - Returns: "Add Bouldering".
    public static func addAction(_ existing: String) -> String { "Add \(existing)" }

    /// The action that keeps what the member typed.
    ///
    /// - Parameter typed: what they typed.
    /// - Returns: "Keep Boulder".
    public static func keepAction(_ typed: String) -> String { "Keep \(typed)" }

    /// The headline for a probable misspelling.
    ///
    /// - Parameter existing: the context already there.
    /// - Returns: "Did you mean Bouldering?"
    public static func misspellingHeadline(_ existing: String) -> String {
        "Did you mean \(existing)?"
    }

    /// The line under it.
    ///
    /// - Parameters:
    ///   - memberCount: how many are in the existing context.
    ///   - existing: the context already there.
    /// - Returns: the sentence the comp carries.
    public static func misspellingBody(memberCount: Int, existing: String) -> String {
        "\(memberCount) members are in \(existing). Keep your spelling if you meant it."
    }

    /// The action that takes the existing spelling.
    ///
    /// - Parameter existing: the context already there.
    /// - Returns: "Use Bouldering".
    public static func useAction(_ existing: String) -> String { "Use \(existing)" }

    /// How many members are in a context, on the offered row.
    ///
    /// - Parameter count: the member count.
    /// - Returns: "412 members".
    public static func memberCountLine(_ count: Int) -> String {
        count == 1 ? "1 member" : "\(count) members"
    }

    /// What the sheet says when the create request did not land.
    ///
    /// NOT A JUDGEMENT, and that is the whole reason this string exists. The first version of the
    /// sheet had one `catch`, and that `catch` built the moderation refusal, so a member whose
    /// phone dropped its connection, or whose account lacks the create entitlement, or who created
    /// while the moderation vendor was down, was told their name could be considered vulgar. An
    /// accusation the product cannot support, for a condition the member did not cause, about a
    /// name nothing judged.
    ///
    /// The comp has its own state for this: `annotation-site/public/comps/ContextCreateSheet.html`
    /// section `data-state="failed"` keeps the Create capsule live and adds this one destructive
    /// caption under it.
    ///
    /// THE THIRD SENTENCE IS THE ONE THAT MATTERS. The member has just tried to publish a name to
    /// a global catalog, so their live question is whether a half created context is now sitting in
    /// it with their name on it. It says no.
    ///
    /// THE COMP AND THE SPEC DISAGREE about that third sentence, and this follows the comp under
    /// RULE D. `design-coverage/specs/ContextCreateSheet.md` writes "Nothing has been published
    /// yet."; the comp writes what is here. The apostrophe is the typographic one the comp uses.
    public static let createFailed =
        "That did not go through. Check your connection and tap Create again. "
        + "You haven\u{2019}t created it yet."

    /// The control that dismisses a refusal.
    ///
    /// The comp's own label, on the secondary that replaces the Create capsule while a refusal is
    /// up: `data-state="moderation-declined"` draws `<button class="btn-secondary">Okay</button>`.
    public static let refusalDismiss = "Okay"
}
