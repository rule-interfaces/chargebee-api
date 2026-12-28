public import Chargebee_Contracts_8
public import Chargebee_Types

extension Chargebee.Path {
    public struct BusinessRules: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var businessRules: Chargebee.Path.BusinessRules { .init(contract: contract) }
}

extension Chargebee.Path.BusinessRules {
    public func list(
        _ query: ChargebeeContracts8.BusinessRules.Request.ListQuery,
        _ headers: ChargebeeContracts8.BusinessRules.Request.ListHeaders
    ) async throws(Chargebee.Failure) -> ChargebeeContracts8.BusinessRules.Reply.List {
        try await self.contract.businessRules.list(query, headers)
    }

    public func create(
        _ headers: ChargebeeContracts8.BusinessRules.Request.CreateHeaders,
        _ request: ChargebeeContracts8.BusinessRules.Request.Create
    ) async throws(Chargebee.Failure) -> ChargebeeContracts8.BusinessRules.Reply.Create {
        try await self.contract.businessRules.create(headers, request)
    }
}
