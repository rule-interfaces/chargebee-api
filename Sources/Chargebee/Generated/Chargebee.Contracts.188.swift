public import Chargebee_Contracts_2
public import Chargebee_Types

extension Chargebee.Path.Customer {
    public struct HierarchyDetail: Sendable {
        package let contract: ChargebeeContracts.API
        package let customerId: String
    }
}

extension Chargebee.Path.Customer {
    public var hierarchyDetail: Chargebee.Path.Customer.HierarchyDetail { .init(contract: contract, customerId: customerId) }
}

extension Chargebee.Path.Customer.HierarchyDetail {
    public func list(
        _ query: ChargebeeContracts2.Customers.HierarchyDetail.Request.ListQuery,
        _ headers: ChargebeeContracts2.Customers.HierarchyDetail.Request.ListHeaders
    ) async throws(Chargebee.Failure) -> ChargebeeContracts2.Customers.HierarchyDetail.Reply.List {
        try await self.contract.customers.hierarchyDetail.list(customerId: self.customerId, query, headers)
    }
}
