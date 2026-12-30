public import Chargebee_Contracts_6
public import Coder
public import Email

extension Chargebee.Path {
    public struct CreditUnits: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var creditUnits: Chargebee.Path.CreditUnits { .init(contract: contract) }
}

extension Chargebee.Path.CreditUnits {
    public func list(
        limit: Int32? = nil,
        offset: String? = nil,
        status: ChargebeeContracts6.CreditUnits.Request.ListQuery.Status? = nil,
        id: ChargebeeContracts6.CreditUnits.Request.ListQuery.Id? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts6.CreditUnits.Reply.List {
        try await self.contract.creditUnits.list(
            ChargebeeContracts6.CreditUnits.Request.ListQuery(limit: limit, offset: offset, status: status, id: id),
            ChargebeeContracts6.CreditUnits.Request.ListHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            )
        )
    }

    public func create(
        id: String,
        name: String,
        isUnlimited: Bool,
        overdraftAmount: String? = nil,
        externalName: String? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts6.CreditUnits.Reply.Create {
        try await self.contract.creditUnits.create(
            ChargebeeContracts6.CreditUnits.Request.CreateHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts6.CreditUnits.Request.Create(id: id, name: name, isUnlimited: isUnlimited, overdraftAmount: overdraftAmount, externalName: externalName)
        )
    }
}
