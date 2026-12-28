public import Chargebee_Contracts_7
public import Chargebee_Types

extension Chargebee.Path {
    public struct PaymentVouchers: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var paymentVouchers: Chargebee.Path.PaymentVouchers { .init(contract: contract) }
}

extension Chargebee.Path.PaymentVouchers {
    public func create(
        _ headers: ChargebeeContracts7.PaymentVouchers.Request.CreateHeaders,
        _ request: ChargebeeContracts7.PaymentVouchers.Request.Create
    ) async throws(Chargebee.Failure) -> ChargebeeContracts7.PaymentVouchers.Reply.Create {
        try await self.contract.paymentVouchers.create(headers, request)
    }
}
