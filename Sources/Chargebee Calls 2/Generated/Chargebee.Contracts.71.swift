public import Chargebee_Calls_1
public import Chargebee_Contracts_2
public import Coder
public import Email

extension Chargebee.Path.Customer {
    public struct EmailLogs: Sendable {
        package let contract: ChargebeeContracts.API
        package let customerId: String
    }
}

extension Chargebee.Path.Customer {
    public var emailLogs: Chargebee.Path.Customer.EmailLogs { .init(contract: contract, customerId: customerId) }
}

extension Chargebee.Path.Customer.EmailLogs {
    public func list(
        limit: Int32? = nil,
        offset: String? = nil,
        sentOn: ChargebeeContracts2.Customers.EmailLogs.Request.ListQuery.SentOn? = nil,
        businessEntityId: ChargebeeContracts2.Customers.EmailLogs.Request.ListQuery.BusinessEntityId? = nil,
        brandId: ChargebeeContracts2.Customers.EmailLogs.Request.ListQuery.BrandId? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts2.Customers.EmailLogs.Reply.List {
        try await self.contract.customers.emailLogs.list(
            customerId: self.customerId,
            ChargebeeContracts2.Customers.EmailLogs.Request.ListQuery(limit: limit, offset: offset, sentOn: sentOn, businessEntityId: businessEntityId, brandId: brandId),
            ChargebeeContracts2.Customers.EmailLogs.Request.ListHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            )
        )
    }
}
