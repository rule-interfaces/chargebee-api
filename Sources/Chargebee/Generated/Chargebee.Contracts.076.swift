public import Chargebee_Contracts_5
public import Chargebee_Types

extension Chargebee.Path {
    public struct SiteMigrationDetails: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var siteMigrationDetails: Chargebee.Path.SiteMigrationDetails { .init(contract: contract) }
}

extension Chargebee.Path.SiteMigrationDetails {
    public func list(
        _ query: ChargebeeContracts5.SiteMigrationDetails.Request.ListQuery,
        _ headers: ChargebeeContracts5.SiteMigrationDetails.Request.ListHeaders
    ) async throws(Chargebee.Failure) -> ChargebeeContracts5.SiteMigrationDetails.Reply.List {
        try await self.contract.siteMigrationDetails.list(query, headers)
    }
}
