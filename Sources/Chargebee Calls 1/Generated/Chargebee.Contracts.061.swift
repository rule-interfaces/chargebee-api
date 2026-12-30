public import Chargebee_Contracts_4
public import Coder
public import Email

extension Chargebee.Path.Estimates {
    public struct PaymentSchedules: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path.Estimates {
    public var paymentSchedules: Chargebee.Path.Estimates.PaymentSchedules { .init(contract: contract) }
}

extension Chargebee.Path.Estimates.PaymentSchedules {
    public func create(
        schemeId: String,
        amount: Int64? = nil,
        invoiceId: String? = nil,
        paymentScheduleStartDate: Int64? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts4.Estimates.PaymentSchedules.Reply.Create {
        try await self.contract.estimates.paymentSchedules.create(
            ChargebeeContracts4.Estimates.PaymentSchedules.Request.CreateHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts4.Estimates.PaymentSchedules.Request.Create(schemeId: schemeId, amount: amount, invoiceId: invoiceId, paymentScheduleStartDate: paymentScheduleStartDate)
        )
    }
}
