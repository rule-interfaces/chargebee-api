public import Chargebee_Contracts_7
public import Chargebee_Types

extension Chargebee.Path {
    public struct Currencies: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var currencies: Chargebee.Path.Currencies { .init(contract: contract) }
}

extension Chargebee.Path.Currencies {
    public func create(
        _ headers: ChargebeeContracts7.Currencies.Request.CreateHeaders,
        _ request: ChargebeeContracts7.Currencies.Request.Create
    ) async throws(Chargebee.Failure) -> ChargebeeContracts7.Currencies.Reply.Create {
        try await self.contract.currencies.create(headers, request)
    }
}
