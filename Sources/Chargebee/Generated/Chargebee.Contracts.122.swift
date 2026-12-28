public import Chargebee_Contracts_7
public import Chargebee_Types

extension Chargebee.Path {
    public struct Preferences: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var preferences: Chargebee.Path.Preferences { .init(contract: contract) }
}

extension Chargebee.Path.Preferences {
    public func list(
        _ query: ChargebeeContracts7.Preferences.Request.ListQuery,
        _ headers: ChargebeeContracts7.Preferences.Request.ListHeaders
    ) async throws(Chargebee.Failure) -> ChargebeeContracts7.Preferences.Reply.List {
        try await self.contract.preferences.list(query, headers)
    }

    public func create(
        _ headers: ChargebeeContracts7.Preferences.Request.CreateHeaders,
        _ request: ChargebeeContracts7.Preferences.Request.Create
    ) async throws(Chargebee.Failure) -> ChargebeeContracts7.Preferences.Reply.Create {
        try await self.contract.preferences.create(headers, request)
    }
}
