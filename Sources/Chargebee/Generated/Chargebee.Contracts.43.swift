public import Chargebee_Calls_1
public import Chargebee_Contracts_7
public import Coder
public import Email

extension Chargebee.Path {
    public struct NonSubscription: Sendable {
        package let contract: ChargebeeContracts.API
        package let nonSubscriptionAppId: String
    }
}

extension Chargebee.Path {
    public func nonSubscription(_ nonSubscriptionAppId: String) -> Chargebee.Path.NonSubscription { .init(contract: contract, nonSubscriptionAppId: nonSubscriptionAppId) }
}

extension Chargebee.Path.NonSubscription {
    public func oneTimePurchase(
        receipt: String,
        product: ChargebeeContracts7.NonSubscriptions.Request.OneTimePurchase.Product? = nil,
        customer: ChargebeeContracts7.NonSubscriptions.Request.OneTimePurchase.Customer? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts7.NonSubscriptions.Reply.OneTimePurchase {
        try await self.contract.nonSubscriptions.oneTimePurchase(
            nonSubscriptionAppId: self.nonSubscriptionAppId,
            ChargebeeContracts7.NonSubscriptions.Request.OneTimePurchaseHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts7.NonSubscriptions.Request.OneTimePurchase(receipt: receipt, product: product, customer: customer)
        )
    }
}
