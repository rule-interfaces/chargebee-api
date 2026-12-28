public import Chargebee_Contracts_8
public import Chargebee_Types

extension Chargebee.Path.BusinessRules {
    public struct ApplyRules: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path.BusinessRules {
    public var applyRules: Chargebee.Path.BusinessRules.ApplyRules { .init(contract: contract) }
}

extension Chargebee.Path.BusinessRules.ApplyRules {
    public func create(
        _ headers: ChargebeeContracts8.BusinessRules.ApplyRules.Request.CreateHeaders,
        _ request: ChargebeeContracts8.BusinessRules.ApplyRules.Request.Create
    ) async throws(Chargebee.Failure) -> ChargebeeContracts8.BusinessRules.ApplyRules.Reply.Create {
        try await self.contract.businessRules.applyRules.create(headers, request)
    }
}
