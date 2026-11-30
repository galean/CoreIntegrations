import Foundation

internal struct AttributionConsentFields: Codable, Equatable {
    let gdprApplies: Bool?
    let adUserData: Bool?
    let adPersonalization: Bool?
    let doNotSellOrShare: Bool?
    
    /// GDPR (EEA, UK, Switzerland): the user's answer on the consent screen.
    /// CCPA (California): the state of the Do Not Sell switch.
    /// A user can have both: CCPA & GDPR.
    /// `isDoNotSellEnabled`: `true` and `false` are sent as is, `nil` leaves the Do Not Sell field out.
    init(adConsent: AttributionAdConsent?, isDoNotSellEnabled: Bool?) {
        gdprApplies = adConsent == nil ? nil : true
        adUserData = adConsent?.isAdUserDataGranted
        adPersonalization = adConsent?.isAdPersonalizationGranted
        doNotSellOrShare = isDoNotSellEnabled
    }
}
