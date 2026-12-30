public import Chargebee_Calls_1
public import Chargebee_Contracts_2
public import Coder
public import Email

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
        limit: Int32? = nil,
        offset: String? = nil,
        includeDeleted: Bool? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts2.PaymentSources.GatewayPaymentMethodTokens.Reply.List {
        try await self.contract.paymentSources.gatewayPaymentMethodTokens.list(
            custPaymentSourceId: self.custPaymentSourceId,
            ChargebeeContracts2.PaymentSources.GatewayPaymentMethodTokens.Request.ListQuery(limit: limit, offset: offset, includeDeleted: includeDeleted),
            ChargebeeContracts2.PaymentSources.GatewayPaymentMethodTokens.Request.ListHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            )
        )
    }
}
