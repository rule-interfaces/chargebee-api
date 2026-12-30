public import Chargebee_Calls_1
public import Chargebee_Contracts_2
public import Coder
public import Email

extension Chargebee.Path.Customer {
    public struct CustomerEntitlements: Sendable {
        package let contract: ChargebeeContracts.API
        package let customerId: String
    }
}

extension Chargebee.Path.Customer {
    public var customerEntitlements: Chargebee.Path.Customer.CustomerEntitlements { .init(contract: contract, customerId: customerId) }
}

extension Chargebee.Path.Customer.CustomerEntitlements {
    public func list(
        limit: Int32? = nil,
        offset: String? = nil,
        consolidateEntitlements: Bool? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts2.Customers.CustomerEntitlements.Reply.List {
        try await self.contract.customers.customerEntitlements.list(
            customerId: self.customerId,
            ChargebeeContracts2.Customers.CustomerEntitlements.Request.ListQuery(limit: limit, offset: offset, consolidateEntitlements: consolidateEntitlements),
            ChargebeeContracts2.Customers.CustomerEntitlements.Request.ListHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            )
        )
    }
}
