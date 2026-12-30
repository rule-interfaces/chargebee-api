public import Chargebee_Contracts_5
public import Coder
public import Email

extension Chargebee.Path.Exports {
    public struct Customers: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path.Exports {
    public var customers: Chargebee.Path.Exports.Customers { .init(contract: contract) }
}

extension Chargebee.Path.Exports.Customers {
    public func create(
        exportType: ChargebeeContracts5.Exports.Customers.Request.Create.ExportType? = nil,
        businessEntityId: ChargebeeContracts5.Exports.Customers.Request.Create.BusinessEntityId? = nil,
        customer: ChargebeeContracts5.Exports.Customers.Request.Create.Customer? = nil,
        relationship: ChargebeeContracts5.Exports.Customers.Request.Create.Relationship? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts5.Exports.Customers.Reply.Create {
        try await self.contract.exports.customers.create(
            ChargebeeContracts5.Exports.Customers.Request.CreateHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts5.Exports.Customers.Request.Create(exportType: exportType, businessEntityId: businessEntityId, customer: customer, relationship: relationship)
        )
    }
}
