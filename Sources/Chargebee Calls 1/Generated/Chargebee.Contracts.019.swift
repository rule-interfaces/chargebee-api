public import Chargebee_Contracts_2
public import Coder
public import Email

extension Chargebee.Path {
    public struct VirtualBankAccounts: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var virtualBankAccounts: Chargebee.Path.VirtualBankAccounts { .init(contract: contract) }
}

extension Chargebee.Path.VirtualBankAccounts {
    public func list(
        limit: Int32? = nil,
        offset: String? = nil,
        customerId: ChargebeeContracts2.VirtualBankAccounts.Request.ListQuery.CustomerId? = nil,
        updatedAt: ChargebeeContracts2.VirtualBankAccounts.Request.ListQuery.UpdatedAt? = nil,
        createdAt: ChargebeeContracts2.VirtualBankAccounts.Request.ListQuery.CreatedAt? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts2.VirtualBankAccounts.Reply.List {
        try await self.contract.virtualBankAccounts.list(
            ChargebeeContracts2.VirtualBankAccounts.Request.ListQuery(limit: limit, offset: offset, customerId: customerId, updatedAt: updatedAt, createdAt: createdAt),
            ChargebeeContracts2.VirtualBankAccounts.Request.ListHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            )
        )
    }

    public func create(
        customerId: String,
        email: Coder::Coder.Text<Email::Email.Address>? = nil,
        gatewayAccountId: String? = nil,
        scheme: ChargebeeContracts2.VirtualBankAccounts.Request.Create.Scheme? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts2.VirtualBankAccounts.Reply.Create {
        try await self.contract.virtualBankAccounts.create(
            ChargebeeContracts2.VirtualBankAccounts.Request.CreateHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts2.VirtualBankAccounts.Request.Create(customerId: customerId, email: email, gatewayAccountId: gatewayAccountId, scheme: scheme)
        )
    }
}
