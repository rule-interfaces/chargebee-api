public import Chargebee_Contracts_8
public import Chargebee_Types

extension Chargebee.Path {
    public struct BusinessRulesets: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var businessRulesets: Chargebee.Path.BusinessRulesets { .init(contract: contract) }
}

extension Chargebee.Path.BusinessRulesets {
    public func list(
        _ query: ChargebeeContracts8.BusinessRulesets.Request.ListQuery,
        _ headers: ChargebeeContracts8.BusinessRulesets.Request.ListHeaders
    ) async throws(Chargebee.Failure) -> ChargebeeContracts8.BusinessRulesets.Reply.List {
        try await self.contract.businessRulesets.list(query, headers)
    }

    public func create(
        _ headers: ChargebeeContracts8.BusinessRulesets.Request.CreateHeaders,
        _ request: ChargebeeContracts8.BusinessRulesets.Request.Create
    ) async throws(Chargebee.Failure) -> ChargebeeContracts8.BusinessRulesets.Reply.Create {
        try await self.contract.businessRulesets.create(headers, request)
    }
}
