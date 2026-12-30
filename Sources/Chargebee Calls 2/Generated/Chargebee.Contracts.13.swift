public import Chargebee_Calls_1
public import Chargebee_Contracts_7
public import Coder
public import Email
public import JSON

extension Chargebee.Path.PricingPageSessions {
    public struct CreateForExistingSubscription: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path.PricingPageSessions {
    public var createForExistingSubscription: Chargebee.Path.PricingPageSessions.CreateForExistingSubscription { .init(contract: contract) }
}

extension Chargebee.Path.PricingPageSessions.CreateForExistingSubscription {
    public func create(
        redirectUrl: String? = nil,
        custom: Chargebee.Encoded<JSON>? = nil,
        locale: String? = nil,
        pricingPage: ChargebeeContracts7.PricingPageSessions.CreateForExistingSubscription.Request.Create.PricingPage? = nil,
        subscription: ChargebeeContracts7.PricingPageSessions.CreateForExistingSubscription.Request.Create.Subscription? = nil,
        contractTerm: ChargebeeContracts7.PricingPageSessions.CreateForExistingSubscription.Request.Create.ContractTerm? = nil,
        discounts: ChargebeeContracts7.PricingPageSessions.CreateForExistingSubscription.Request.Create.Discounts? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts7.PricingPageSessions.CreateForExistingSubscription.Reply.Create {
        try await self.contract.pricingPageSessions.createForExistingSubscription.create(
            ChargebeeContracts7.PricingPageSessions.CreateForExistingSubscription.Request.CreateHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts7.PricingPageSessions.CreateForExistingSubscription.Request.Create(
                redirectUrl: redirectUrl,
                custom: custom,
                locale: locale,
                pricingPage: pricingPage,
                subscription: subscription,
                contractTerm: contractTerm,
                discounts: discounts
            )
        )
    }
}
