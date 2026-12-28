public import Chargebee_Contracts_2
public import Chargebee_Types
public import Coder
public import Email

extension Chargebee.Path {
    public struct PaymentSource: Sendable {
        package let contract: ChargebeeContracts.API
        package let custPaymentSourceId: String
    }
}

extension Chargebee.Path {
    public func paymentSource(_ custPaymentSourceId: String) -> Chargebee.Path.PaymentSource { .init(contract: contract, custPaymentSourceId: custPaymentSourceId) }
}

extension Chargebee.Path.PaymentSource {
    public func delete(
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts2.PaymentSources.Reply.Delete {
        try await self.contract.paymentSources.delete(
            custPaymentSourceId: self.custPaymentSourceId,
            ChargebeeContracts2.PaymentSources.Request.DeleteHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            )
        )
    }

    public func verifyBankAccount(
        _ headers: ChargebeeContracts2.PaymentSources.Request.VerifyBankAccountHeaders,
        _ request: ChargebeeContracts2.PaymentSources.Request.VerifyBankAccount
    ) async throws(Chargebee.Failure) -> ChargebeeContracts2.PaymentSources.Reply.VerifyBankAccount {
        try await self.contract.paymentSources.verifyBankAccount(custPaymentSourceId: self.custPaymentSourceId, headers, request)
    }

    public func exportPaymentSource(
        _ headers: ChargebeeContracts2.PaymentSources.Request.ExportPaymentSourceHeaders,
        _ request: ChargebeeContracts2.PaymentSources.Request.ExportPaymentSource
    ) async throws(Chargebee.Failure) -> ChargebeeContracts2.PaymentSources.Reply.ExportPaymentSource {
        try await self.contract.paymentSources.exportPaymentSource(custPaymentSourceId: self.custPaymentSourceId, headers, request)
    }

    public func get(
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts2.PaymentSources.Reply.Get {
        try await self.contract.paymentSources.get(
            custPaymentSourceId: self.custPaymentSourceId,
            ChargebeeContracts2.PaymentSources.Request.GetHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            )
        )
    }

    public func updateCard(
        _ headers: ChargebeeContracts2.PaymentSources.Request.UpdateCardHeaders,
        _ request: ChargebeeContracts2.PaymentSources.Request.UpdateCard
    ) async throws(Chargebee.Failure) -> ChargebeeContracts2.PaymentSources.Reply.UpdateCard {
        try await self.contract.paymentSources.updateCard(custPaymentSourceId: self.custPaymentSourceId, headers, request)
    }

    public func switchGatewayAccount(
        _ headers: ChargebeeContracts2.PaymentSources.Request.SwitchGatewayAccountHeaders,
        _ request: ChargebeeContracts2.PaymentSources.Request.SwitchGatewayAccount
    ) async throws(Chargebee.Failure) -> ChargebeeContracts2.PaymentSources.Reply.SwitchGatewayAccount {
        try await self.contract.paymentSources.switchGatewayAccount(custPaymentSourceId: self.custPaymentSourceId, headers, request)
    }

    public func deleteLocal(
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts2.PaymentSources.Reply.DeleteLocal {
        try await self.contract.paymentSources.deleteLocal(
            custPaymentSourceId: self.custPaymentSourceId,
            ChargebeeContracts2.PaymentSources.Request.DeleteLocalHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            )
        )
    }

    public func updateBankAccount(
        _ headers: ChargebeeContracts2.PaymentSources.Request.UpdateBankAccountHeaders,
        _ request: ChargebeeContracts2.PaymentSources.Request.UpdateBankAccount
    ) async throws(Chargebee.Failure) -> ChargebeeContracts2.PaymentSources.Reply.UpdateBankAccount {
        try await self.contract.paymentSources.updateBankAccount(custPaymentSourceId: self.custPaymentSourceId, headers, request)
    }
}
