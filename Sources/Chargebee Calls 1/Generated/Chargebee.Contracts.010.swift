public import Chargebee_Contracts_2
public import Coder
public import Email

extension Chargebee.Path {
    public struct PaymentSources: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var paymentSources: Chargebee.Path.PaymentSources { .init(contract: contract) }
}

extension Chargebee.Path.PaymentSources {
    public func list(
        limit: Int32? = nil,
        offset: String? = nil,
        subscriptionId: String? = nil,
        includeDeleted: Bool? = nil,
        customerId: ChargebeeContracts2.PaymentSources.Request.ListQuery.CustomerId? = nil,
        type: ChargebeeContracts2.PaymentSources.Request.ListQuery.TypeValue? = nil,
        status: ChargebeeContracts2.PaymentSources.Request.ListQuery.Status? = nil,
        updatedAt: ChargebeeContracts2.PaymentSources.Request.ListQuery.UpdatedAt? = nil,
        createdAt: ChargebeeContracts2.PaymentSources.Request.ListQuery.CreatedAt? = nil,
        sortBy: ChargebeeContracts2.PaymentSources.Request.ListQuery.SortBy? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts2.PaymentSources.Reply.List {
        try await self.contract.paymentSources.list(
            ChargebeeContracts2.PaymentSources.Request.ListQuery(
                limit: limit,
                offset: offset,
                subscriptionId: subscriptionId,
                includeDeleted: includeDeleted,
                customerId: customerId,
                type: type,
                status: status,
                updatedAt: updatedAt,
                createdAt: createdAt,
                sortBy: sortBy
            ),
            ChargebeeContracts2.PaymentSources.Request.ListHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            )
        )
    }
}
