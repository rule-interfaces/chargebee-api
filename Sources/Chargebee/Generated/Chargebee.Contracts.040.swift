public import Chargebee_Contracts_4
public import Chargebee_Types

extension Chargebee.Path.Transactions {
    public struct CreateAuthorization: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path.Transactions {
    public var createAuthorization: Chargebee.Path.Transactions.CreateAuthorization { .init(contract: contract) }
}

extension Chargebee.Path.Transactions.CreateAuthorization {
    public func create(
        _ headers: ChargebeeContracts4.Transactions.CreateAuthorization.Request.CreateHeaders,
        _ request: ChargebeeContracts4.Transactions.CreateAuthorization.Request.Create
    ) async throws(Chargebee.Failure) -> ChargebeeContracts4.Transactions.CreateAuthorization.Reply.Create {
        try await self.contract.transactions.createAuthorization.create(headers, request)
    }
}
