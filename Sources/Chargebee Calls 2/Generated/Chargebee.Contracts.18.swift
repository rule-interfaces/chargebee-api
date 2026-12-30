public import Chargebee_Calls_1
public import Chargebee_Contracts_7
public import Coder
public import Email

extension Chargebee.Path {
    public struct RecordedPurchases: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var recordedPurchases: Chargebee.Path.RecordedPurchases { .init(contract: contract) }
}

extension Chargebee.Path.RecordedPurchases {
    public func create(
        appId: String,
        customer: ChargebeeContracts7.RecordedPurchases.Request.Create.Customer? = nil,
        appleAppStore: ChargebeeContracts7.RecordedPurchases.Request.Create.AppleAppStore? = nil,
        googlePlayStore: ChargebeeContracts7.RecordedPurchases.Request.Create.GooglePlayStore? = nil,
        omnichannelSubscription: ChargebeeContracts7.RecordedPurchases.Request.Create.OmnichannelSubscription? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts7.RecordedPurchases.Reply.Create {
        try await self.contract.recordedPurchases.create(
            ChargebeeContracts7.RecordedPurchases.Request.CreateHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts7.RecordedPurchases.Request.Create(
                appId: appId,
                customer: customer,
                appleAppStore: appleAppStore,
                googlePlayStore: googlePlayStore,
                omnichannelSubscription: omnichannelSubscription
            )
        )
    }
}
