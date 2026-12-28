public import Chargebee_Contracts_7
public import Chargebee_Types

extension Chargebee.Path.Preferences {
    public struct Definitions: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path.Preferences {
    public var definitions: Chargebee.Path.Preferences.Definitions { .init(contract: contract) }
}

extension Chargebee.Path.Preferences.Definitions {
    public func list(
        _ query: ChargebeeContracts7.Preferences.Definitions.Request.ListQuery,
        _ headers: ChargebeeContracts7.Preferences.Definitions.Request.ListHeaders
    ) async throws(Chargebee.Failure) -> ChargebeeContracts7.Preferences.Definitions.Reply.List {
        try await self.contract.preferences.definitions.list(query, headers)
    }
}
