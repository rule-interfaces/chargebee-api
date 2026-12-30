public import Chargebee_Calls_1
public import Chargebee_Contracts_7
public import Coder
public import Email

extension Chargebee.Path {
    public struct PaymentScheduleSchemes: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var paymentScheduleSchemes: Chargebee.Path.PaymentScheduleSchemes { .init(contract: contract) }
}

extension Chargebee.Path.PaymentScheduleSchemes {
    public func list(
        limit: Int32? = nil,
        offset: String? = nil,
        id: ChargebeeContracts7.PaymentScheduleSchemes.Request.ListQuery.Id? = nil,
        updatedAt: ChargebeeContracts7.PaymentScheduleSchemes.Request.ListQuery.UpdatedAt? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts7.PaymentScheduleSchemes.Reply.List {
        try await self.contract.paymentScheduleSchemes.list(
            ChargebeeContracts7.PaymentScheduleSchemes.Request.ListQuery(limit: limit, offset: offset, id: id, updatedAt: updatedAt),
            ChargebeeContracts7.PaymentScheduleSchemes.Request.ListHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            )
        )
    }

    public func create(
        numberOfSchedules: Int32,
        periodUnit: ChargebeeContracts7.PaymentScheduleSchemes.Request.Create.PeriodUnit,
        name: String,
        period: Int32? = nil,
        flexibleSchedules: ChargebeeContracts7.PaymentScheduleSchemes.Request.Create.FlexibleSchedules? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts7.PaymentScheduleSchemes.Reply.Create {
        try await self.contract.paymentScheduleSchemes.create(
            ChargebeeContracts7.PaymentScheduleSchemes.Request.CreateHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts7.PaymentScheduleSchemes.Request.Create(numberOfSchedules: numberOfSchedules, periodUnit: periodUnit, name: name, period: period, flexibleSchedules: flexibleSchedules)
        )
    }
}
