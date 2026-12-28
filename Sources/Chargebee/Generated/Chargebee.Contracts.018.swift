public import Chargebee_Contracts_2
public import Chargebee_Types

extension Chargebee.Path.VirtualBankAccounts {
    public struct CreateUsingPermanentToken: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path.VirtualBankAccounts {
    public var createUsingPermanentToken: Chargebee.Path.VirtualBankAccounts.CreateUsingPermanentToken { .init(contract: contract) }
}

extension Chargebee.Path.VirtualBankAccounts.CreateUsingPermanentToken {
    public func create(
        _ headers: ChargebeeContracts2.VirtualBankAccounts.CreateUsingPermanentToken.Request.CreateHeaders,
        _ request: ChargebeeContracts2.VirtualBankAccounts.CreateUsingPermanentToken.Request.Create
    ) async throws(Chargebee.Failure) -> ChargebeeContracts2.VirtualBankAccounts.CreateUsingPermanentToken.Reply.Create {
        try await self.contract.virtualBankAccounts.createUsingPermanentToken.create(headers, request)
    }
}
