public import Chargebee_Contracts_6
public import Chargebee_Types

extension Chargebee.Path.CustomFieldConfigs {
    public struct Retrieve: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path.CustomFieldConfigs {
    public var retrieve: Chargebee.Path.CustomFieldConfigs.Retrieve { .init(contract: contract) }
}

extension Chargebee.Path.CustomFieldConfigs.Retrieve {
    public func get(
        _ query: ChargebeeContracts6.CustomFieldConfigs.Retrieve.Request.GetQuery,
        _ headers: ChargebeeContracts6.CustomFieldConfigs.Retrieve.Request.GetHeaders
    ) async throws(Chargebee.Failure) -> ChargebeeContracts6.CustomFieldConfigs.Retrieve.Reply.Get {
        try await self.contract.customFieldConfigs.retrieve.get(query, headers)
    }
}
