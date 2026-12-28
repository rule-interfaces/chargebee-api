public import Chargebee_Contracts_6
public import Chargebee_Types

extension Chargebee.Path {
    public struct CustomFieldConfigs: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var customFieldConfigs: Chargebee.Path.CustomFieldConfigs { .init(contract: contract) }
}

extension Chargebee.Path.CustomFieldConfigs {
    public func list(
        _ query: ChargebeeContracts6.CustomFieldConfigs.Request.ListQuery,
        _ headers: ChargebeeContracts6.CustomFieldConfigs.Request.ListHeaders
    ) async throws(Chargebee.Failure) -> ChargebeeContracts6.CustomFieldConfigs.Reply.List {
        try await self.contract.customFieldConfigs.list(query, headers)
    }
}
