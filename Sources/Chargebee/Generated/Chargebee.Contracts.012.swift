public import Chargebee_Contracts_2
public import Chargebee_Types

extension Chargebee.Path.PaymentSources {
    public struct CreateVoucherPaymentSource: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path.PaymentSources {
    public var createVoucherPaymentSource: Chargebee.Path.PaymentSources.CreateVoucherPaymentSource { .init(contract: contract) }
}

extension Chargebee.Path.PaymentSources.CreateVoucherPaymentSource {
    public func create(
        _ headers: ChargebeeContracts2.PaymentSources.CreateVoucherPaymentSource.Request.CreateHeaders,
        _ request: ChargebeeContracts2.PaymentSources.CreateVoucherPaymentSource.Request.Create
    ) async throws(Chargebee.Failure) -> ChargebeeContracts2.PaymentSources.CreateVoucherPaymentSource.Reply.Create {
        try await self.contract.paymentSources.createVoucherPaymentSource.create(headers, request)
    }
}
