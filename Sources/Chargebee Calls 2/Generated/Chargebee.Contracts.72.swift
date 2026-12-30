public import Chargebee_Calls_1
public import Chargebee_Contracts_2
public import Coder
public import Email

extension Chargebee.Path.Customer {
    public struct UpcomingInvoicesEstimate: Sendable {
        package let contract: ChargebeeContracts.API
        package let customerId: String
    }
}

extension Chargebee.Path.Customer {
    public var upcomingInvoicesEstimate: Chargebee.Path.Customer.UpcomingInvoicesEstimate { .init(contract: contract, customerId: customerId) }
}

extension Chargebee.Path.Customer.UpcomingInvoicesEstimate {
    public func get(
        includeUsageCharges: Bool? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts2.Customers.UpcomingInvoicesEstimate.Reply.Get {
        try await self.contract.customers.upcomingInvoicesEstimate.get(
            customerId: self.customerId,
            ChargebeeContracts2.Customers.UpcomingInvoicesEstimate.Request.GetQuery(includeUsageCharges: includeUsageCharges),
            ChargebeeContracts2.Customers.UpcomingInvoicesEstimate.Request.GetHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            )
        )
    }
}
