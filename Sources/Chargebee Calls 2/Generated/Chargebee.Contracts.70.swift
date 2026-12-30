public import Chargebee_Calls_1
public import Chargebee_Contracts_2
public import Coder
public import Email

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
        hierarchyOperationType: ChargebeeContracts2.Customers.HierarchyDetail.Request.ListQuery.HierarchyOperationType,
        limit: Int32? = nil,
        offset: String? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts2.Customers.HierarchyDetail.Reply.List {
        try await self.contract.customers.hierarchyDetail.list(
            customerId: self.customerId,
            ChargebeeContracts2.Customers.HierarchyDetail.Request.ListQuery(hierarchyOperationType: hierarchyOperationType, limit: limit, offset: offset),
            ChargebeeContracts2.Customers.HierarchyDetail.Request.ListHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            )
        )
    }
}
