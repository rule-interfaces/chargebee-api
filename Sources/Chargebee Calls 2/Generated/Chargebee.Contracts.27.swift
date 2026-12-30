public import Chargebee_Calls_1
public import Chargebee_Contracts_8
public import Coder
public import Email

extension Chargebee.Path {
    public struct MeteredFeatures: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var meteredFeatures: Chargebee.Path.MeteredFeatures { .init(contract: contract) }
}

extension Chargebee.Path.MeteredFeatures {
    public func create(
        name: String,
        featureUnit: String,
        query: String,
        description: String? = nil,
        columnDefinitions: ChargebeeContracts8.MeteredFeatures.Request.Create.ColumnDefinitions? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts8.MeteredFeatures.Reply.Create {
        try await self.contract.meteredFeatures.create(
            ChargebeeContracts8.MeteredFeatures.Request.CreateHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts8.MeteredFeatures.Request.Create(name: name, featureUnit: featureUnit, query: query, description: description, columnDefinitions: columnDefinitions)
        )
    }
}
