public import Chargebee_Contracts_4
public import Coder
public import Email

extension Chargebee.Path {
    public struct Transactions: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var transactions: Chargebee.Path.Transactions { .init(contract: contract) }
}

extension Chargebee.Path.Transactions {
    public func list(
        limit: Int32? = nil,
        offset: String? = nil,
        includeDeleted: Bool? = nil,
        id: ChargebeeContracts4.Transactions.Request.ListQuery.Id? = nil,
        customerId: ChargebeeContracts4.Transactions.Request.ListQuery.CustomerId? = nil,
        subscriptionId: ChargebeeContracts4.Transactions.Request.ListQuery.SubscriptionId? = nil,
        paymentSourceId: ChargebeeContracts4.Transactions.Request.ListQuery.PaymentSourceId? = nil,
        paymentMethod: ChargebeeContracts4.Transactions.Request.ListQuery.PaymentMethod? = nil,
        gateway: ChargebeeContracts4.Transactions.Request.ListQuery.Gateway? = nil,
        gatewayAccountId: ChargebeeContracts4.Transactions.Request.ListQuery.GatewayAccountId? = nil,
        idAtGateway: ChargebeeContracts4.Transactions.Request.ListQuery.IdAtGateway? = nil,
        referenceNumber: ChargebeeContracts4.Transactions.Request.ListQuery.ReferenceNumber? = nil,
        type: ChargebeeContracts4.Transactions.Request.ListQuery.TypeValue? = nil,
        date: ChargebeeContracts4.Transactions.Request.ListQuery.Date? = nil,
        amount: ChargebeeContracts4.Transactions.Request.ListQuery.Amount? = nil,
        amountCapturable: ChargebeeContracts4.Transactions.Request.ListQuery.AmountCapturable? = nil,
        status: ChargebeeContracts4.Transactions.Request.ListQuery.Status? = nil,
        updatedAt: ChargebeeContracts4.Transactions.Request.ListQuery.UpdatedAt? = nil,
        sortBy: ChargebeeContracts4.Transactions.Request.ListQuery.SortBy? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts4.Transactions.Reply.List {
        try await self.contract.transactions.list(
            ChargebeeContracts4.Transactions.Request.ListQuery(
                limit: limit,
                offset: offset,
                includeDeleted: includeDeleted,
                id: id,
                customerId: customerId,
                subscriptionId: subscriptionId,
                paymentSourceId: paymentSourceId,
                paymentMethod: paymentMethod,
                gateway: gateway,
                gatewayAccountId: gatewayAccountId,
                idAtGateway: idAtGateway,
                referenceNumber: referenceNumber,
                type: type,
                date: date,
                amount: amount,
                amountCapturable: amountCapturable,
                status: status,
                updatedAt: updatedAt,
                sortBy: sortBy
            ),
            ChargebeeContracts4.Transactions.Request.ListHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            )
        )
    }
}
