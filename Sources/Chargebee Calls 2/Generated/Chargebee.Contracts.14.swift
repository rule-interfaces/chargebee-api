public import Chargebee_Calls_1
public import Chargebee_Contracts_7
public import Coder
public import Email
public import JSON

extension Chargebee.Path.PricingPageSessions {
    public struct CreateForNewSubscription: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path.PricingPageSessions {
    public var createForNewSubscription: Chargebee.Path.PricingPageSessions.CreateForNewSubscription { .init(contract: contract) }
}

extension Chargebee.Path.PricingPageSessions.CreateForNewSubscription {
    public func create(
        redirectUrl: String? = nil,
        businessEntityId: String? = nil,
        autoSelectLocalCurrency: Bool? = nil,
        custom: Chargebee.Encoded<JSON>? = nil,
        locale: String? = nil,
        pricingPage: ChargebeeContracts7.PricingPageSessions.CreateForNewSubscription.Request.Create.PricingPage? = nil,
        subscription: ChargebeeContracts7.PricingPageSessions.CreateForNewSubscription.Request.Create.Subscription? = nil,
        customer: ChargebeeContracts7.PricingPageSessions.CreateForNewSubscription.Request.Create.Customer? = nil,
        billingAddress: ChargebeeContracts7.PricingPageSessions.CreateForNewSubscription.Request.Create.BillingAddress? = nil,
        shippingAddress: ChargebeeContracts7.PricingPageSessions.CreateForNewSubscription.Request.Create.ShippingAddress? = nil,
        contractTerm: ChargebeeContracts7.PricingPageSessions.CreateForNewSubscription.Request.Create.ContractTerm? = nil,
        discounts: ChargebeeContracts7.PricingPageSessions.CreateForNewSubscription.Request.Create.Discounts? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts7.PricingPageSessions.CreateForNewSubscription.Reply.Create {
        try await self.contract.pricingPageSessions.createForNewSubscription.create(
            ChargebeeContracts7.PricingPageSessions.CreateForNewSubscription.Request.CreateHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts7.PricingPageSessions.CreateForNewSubscription.Request.Create(
                redirectUrl: redirectUrl,
                businessEntityId: businessEntityId,
                autoSelectLocalCurrency: autoSelectLocalCurrency,
                custom: custom,
                locale: locale,
                pricingPage: pricingPage,
                subscription: subscription,
                customer: customer,
                billingAddress: billingAddress,
                shippingAddress: shippingAddress,
                contractTerm: contractTerm,
                discounts: discounts
            )
        )
    }
}
