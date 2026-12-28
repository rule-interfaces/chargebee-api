public import Chargebee_Contracts_7
public import Chargebee_Types

extension Chargebee.Path.BusinessEntities {
    public struct Transfers: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path.BusinessEntities {
    public var transfers: Chargebee.Path.BusinessEntities.Transfers { .init(contract: contract) }
}

extension Chargebee.Path.BusinessEntities.Transfers {
    public func list(
        _ query: ChargebeeContracts7.BusinessEntities.Transfers.Request.ListQuery,
        _ headers: ChargebeeContracts7.BusinessEntities.Transfers.Request.ListHeaders
    ) async throws(Chargebee.Failure) -> ChargebeeContracts7.BusinessEntities.Transfers.Reply.List {
        try await self.contract.businessEntities.transfers.list(query, headers)
    }

    public func create(
        _ headers: ChargebeeContracts7.BusinessEntities.Transfers.Request.CreateHeaders,
        _ request: ChargebeeContracts7.BusinessEntities.Transfers.Request.Create
    ) async throws(Chargebee.Failure) -> ChargebeeContracts7.BusinessEntities.Transfers.Reply.Create {
        try await self.contract.businessEntities.transfers.create(headers, request)
    }
}
