public import Chargebee_Contracts_2
public import Chargebee_Types

extension Chargebee.Path.PaymentSource {
    public struct GatewayPaymentMethodTokens: Sendable {
        package let contract: ChargebeeContracts.API
        package let custPaymentSourceId: String
    }
}

extension Chargebee.Path.PaymentSource {
    public var gatewayPaymentMethodTokens: Chargebee.Path.PaymentSource.GatewayPaymentMethodTokens { .init(contract: contract, custPaymentSourceId: custPaymentSourceId) }
}

extension Chargebee.Path.PaymentSource.GatewayPaymentMethodTokens {
    public func list(
        _ query: ChargebeeContracts2.PaymentSources.GatewayPaymentMethodTokens.Request.ListQuery,
        _ headers: ChargebeeContracts2.PaymentSources.GatewayPaymentMethodTokens.Request.ListHeaders
    ) async throws(Chargebee.Failure) -> ChargebeeContracts2.PaymentSources.GatewayPaymentMethodTokens.Reply.List {
        try await self.contract.paymentSources.gatewayPaymentMethodTokens.list(custPaymentSourceId: self.custPaymentSourceId, query, headers)
    }
}
