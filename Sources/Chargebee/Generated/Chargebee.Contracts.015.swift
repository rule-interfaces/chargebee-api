public import Chargebee_Contracts_2
public import Chargebee_Types

extension Chargebee.Path.PaymentSources {
    public struct CreateBankAccount: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path.PaymentSources {
    public var createBankAccount: Chargebee.Path.PaymentSources.CreateBankAccount { .init(contract: contract) }
}

extension Chargebee.Path.PaymentSources.CreateBankAccount {
    public func create(
        _ headers: ChargebeeContracts2.PaymentSources.CreateBankAccount.Request.CreateHeaders,
        _ request: ChargebeeContracts2.PaymentSources.CreateBankAccount.Request.Create
    ) async throws(Chargebee.Failure) -> ChargebeeContracts2.PaymentSources.CreateBankAccount.Reply.Create {
        try await self.contract.paymentSources.createBankAccount.create(headers, request)
    }
}
