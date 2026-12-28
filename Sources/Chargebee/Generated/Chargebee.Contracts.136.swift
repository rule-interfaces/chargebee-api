public import Chargebee_Contracts_7
public import Chargebee_Types

extension Chargebee.Path {
    public struct SitePcMetaRecords: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var sitePcMetaRecords: Chargebee.Path.SitePcMetaRecords { .init(contract: contract) }
}

extension Chargebee.Path.SitePcMetaRecords {
    public func list(
        _ query: ChargebeeContracts7.SitePcMetaRecords.Request.ListQuery,
        _ headers: ChargebeeContracts7.SitePcMetaRecords.Request.ListHeaders
    ) async throws(Chargebee.Failure) -> ChargebeeContracts7.SitePcMetaRecords.Reply.List {
        try await self.contract.sitePcMetaRecords.list(query, headers)
    }
}
