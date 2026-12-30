public import Chargebee_Contracts_5
public import Coder
public import Email

extension Chargebee.Path.Exports {
    public struct Items: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path.Exports {
    public var items: Chargebee.Path.Exports.Items { .init(contract: contract) }
}

extension Chargebee.Path.Exports.Items {
    public func create(
        businessEntityId: ChargebeeContracts5.Exports.Items.Request.Create.BusinessEntityId? = nil,
        includeSiteLevelResources: ChargebeeContracts5.Exports.Items.Request.Create.IncludeSiteLevelResources? = nil,
        item: ChargebeeContracts5.Exports.Items.Request.Create.Item? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts5.Exports.Items.Reply.Create {
        try await self.contract.exports.items.create(
            ChargebeeContracts5.Exports.Items.Request.CreateHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts5.Exports.Items.Request.Create(businessEntityId: businessEntityId, includeSiteLevelResources: includeSiteLevelResources, item: item)
        )
    }
}
