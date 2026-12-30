public import Chargebee_Contracts_3
public import Coder
public import Email

extension Chargebee.Path {
    public struct UnbilledCharges: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var unbilledCharges: Chargebee.Path.UnbilledCharges { .init(contract: contract) }
}

extension Chargebee.Path.UnbilledCharges {
    public func list(
        limit: Int32? = nil,
        offset: String? = nil,
        includeDeleted: Bool? = nil,
        isVoided: Bool? = nil,
        subscriptionId: ChargebeeContracts3.UnbilledCharges.Request.ListQuery.SubscriptionId? = nil,
        customerId: ChargebeeContracts3.UnbilledCharges.Request.ListQuery.CustomerId? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts3.UnbilledCharges.Reply.List {
        try await self.contract.unbilledCharges.list(
            ChargebeeContracts3.UnbilledCharges.Request.ListQuery(
                limit: limit,
                offset: offset,
                includeDeleted: includeDeleted,
                isVoided: isVoided,
                subscriptionId: subscriptionId,
                customerId: customerId
            ),
            ChargebeeContracts3.UnbilledCharges.Request.ListHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            )
        )
    }

    public func create(
        subscriptionId: String,
        currencyCode: String? = nil,
        itemPrices: ChargebeeContracts3.UnbilledCharges.Request.Create.ItemPrices? = nil,
        itemTiers: ChargebeeContracts3.UnbilledCharges.Request.Create.ItemTiers? = nil,
        charges: ChargebeeContracts3.UnbilledCharges.Request.Create.Charges? = nil,
        taxProvidersFields: ChargebeeContracts3.UnbilledCharges.Request.Create.TaxProvidersFields? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts3.UnbilledCharges.Reply.Create {
        try await self.contract.unbilledCharges.create(
            ChargebeeContracts3.UnbilledCharges.Request.CreateHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts3.UnbilledCharges.Request.Create(
                subscriptionId: subscriptionId,
                currencyCode: currencyCode,
                itemPrices: itemPrices,
                itemTiers: itemTiers,
                charges: charges,
                taxProvidersFields: taxProvidersFields
            )
        )
    }
}
