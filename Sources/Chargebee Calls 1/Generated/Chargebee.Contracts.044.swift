public import Chargebee_Contracts_4
public import Coder
public import Email

extension Chargebee.Path {
    public struct Disputes: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var disputes: Chargebee.Path.Disputes { .init(contract: contract) }
}

extension Chargebee.Path.Disputes {
    public func list(
        limit: Int32? = nil,
        offset: String? = nil,
        id: ChargebeeContracts4.Disputes.Request.ListQuery.Id? = nil,
        status: ChargebeeContracts4.Disputes.Request.ListQuery.Status? = nil,
        type: ChargebeeContracts4.Disputes.Request.ListQuery.TypeValue? = nil,
        customerId: ChargebeeContracts4.Disputes.Request.ListQuery.CustomerId? = nil,
        transactionId: ChargebeeContracts4.Disputes.Request.ListQuery.TransactionId? = nil,
        amount: ChargebeeContracts4.Disputes.Request.ListQuery.Amount? = nil,
        createdAt: ChargebeeContracts4.Disputes.Request.ListQuery.CreatedAt? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts4.Disputes.Reply.List {
        try await self.contract.disputes.list(
            ChargebeeContracts4.Disputes.Request.ListQuery(
                limit: limit,
                offset: offset,
                id: id,
                status: status,
                type: type,
                customerId: customerId,
                transactionId: transactionId,
                amount: amount,
                createdAt: createdAt
            ),
            ChargebeeContracts4.Disputes.Request.ListHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            )
        )
    }
}
