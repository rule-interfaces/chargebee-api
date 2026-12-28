public import Chargebee_Contracts_7
public import Chargebee_Types

extension Chargebee.Path {
    public struct BusinessEntities: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var businessEntities: Chargebee.Path.BusinessEntities { .init(contract: contract) }
}

extension Chargebee.Path.BusinessEntities {
    public func list(
        _ query: ChargebeeContracts7.BusinessEntities.Request.ListQuery,
        _ headers: ChargebeeContracts7.BusinessEntities.Request.ListHeaders
    ) async throws(Chargebee.Failure) -> ChargebeeContracts7.BusinessEntities.Reply.List {
        try await self.contract.businessEntities.list(query, headers)
    }

    public func create(
        _ headers: ChargebeeContracts7.BusinessEntities.Request.CreateHeaders,
        _ request: ChargebeeContracts7.BusinessEntities.Request.Create
    ) async throws(Chargebee.Failure) -> ChargebeeContracts7.BusinessEntities.Reply.Create {
        try await self.contract.businessEntities.create(headers, request)
    }
}
