public import Chargebee_Calls_1
public import Chargebee_Contracts_8
public import Coder
public import Email

extension Chargebee.Path {
    public struct CollectionsPaymentPromises: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var collectionsPaymentPromises: Chargebee.Path.CollectionsPaymentPromises { .init(contract: contract) }
}

extension Chargebee.Path.CollectionsPaymentPromises {
    public func list(
        limit: Int32? = nil,
        offset: String? = nil,
        customerId: ChargebeeContracts8.CollectionsPaymentPromises.Request.ListQuery.CustomerId? = nil,
        invoiceId: ChargebeeContracts8.CollectionsPaymentPromises.Request.ListQuery.InvoiceId? = nil,
        status: ChargebeeContracts8.CollectionsPaymentPromises.Request.ListQuery.Status? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts8.CollectionsPaymentPromises.Reply.List {
        try await self.contract.collectionsPaymentPromises.list(
            ChargebeeContracts8.CollectionsPaymentPromises.Request.ListQuery(limit: limit, offset: offset, customerId: customerId, invoiceId: invoiceId, status: status),
            ChargebeeContracts8.CollectionsPaymentPromises.Request.ListHeaders(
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
        amount: Int64,
        promisedOn: Int64,
        invoiceId: String? = nil,
        currencyCode: String? = nil,
        reason: String? = nil,
        promisedBy: String? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts8.CollectionsPaymentPromises.Reply.Create {
        try await self.contract.collectionsPaymentPromises.create(
            ChargebeeContracts8.CollectionsPaymentPromises.Request.CreateHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts8.CollectionsPaymentPromises.Request.Create(
                customerId: customerId,
                amount: amount,
                promisedOn: promisedOn,
                invoiceId: invoiceId,
                currencyCode: currencyCode,
                reason: reason,
                promisedBy: promisedBy
            )
        )
    }
}
