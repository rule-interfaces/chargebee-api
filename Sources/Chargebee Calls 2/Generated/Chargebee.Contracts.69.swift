public import Chargebee_Calls_1
public import Chargebee_Contracts_2
public import Coder
public import Email

extension Chargebee.Path.Customer {
    public struct Hierarchy: Sendable {
        package let contract: ChargebeeContracts.API
        package let customerId: String
    }
}

extension Chargebee.Path.Customer {
    public var hierarchy: Chargebee.Path.Customer.Hierarchy { .init(contract: contract, customerId: customerId) }
}

extension Chargebee.Path.Customer.Hierarchy {
    public func get(
        hierarchyOperationType: ChargebeeContracts2.Customers.Hierarchy.Request.GetQuery.HierarchyOperationType,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts2.Customers.Hierarchy.Reply.Get {
        try await self.contract.customers.hierarchy.get(
            customerId: self.customerId,
            ChargebeeContracts2.Customers.Hierarchy.Request.GetQuery(hierarchyOperationType: hierarchyOperationType),
            ChargebeeContracts2.Customers.Hierarchy.Request.GetHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            )
        )
    }
}
