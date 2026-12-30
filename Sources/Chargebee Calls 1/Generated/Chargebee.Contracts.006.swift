public import Chargebee_Contracts_2
public import Coder
public import Email

extension Chargebee.Path.Customers {
    public struct Merge: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path.Customers {
    public var merge: Chargebee.Path.Customers.Merge { .init(contract: contract) }
}

extension Chargebee.Path.Customers.Merge {
    public func create(
        fromCustomerId: String,
        toCustomerId: String,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts2.Customers.Merge.Reply.Create {
        try await self.contract.customers.merge.create(
            ChargebeeContracts2.Customers.Merge.Request.CreateHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts2.Customers.Merge.Request.Create(fromCustomerId: fromCustomerId, toCustomerId: toCustomerId)
        )
    }
}
