public import Chargebee_Contracts_5
public import Coder
public import Email

extension Chargebee.Path.Exports {
    public struct RevenueRecognition: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path.Exports {
    public var revenueRecognition: Chargebee.Path.Exports.RevenueRecognition { .init(contract: contract) }
}

extension Chargebee.Path.Exports.RevenueRecognition {
    public func create(
        reportBy: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.ReportBy,
        reportFromMonth: Int32,
        reportFromYear: Int32,
        reportToMonth: Int32,
        reportToYear: Int32,
        currencyCode: String? = nil,
        includeDiscounts: Bool? = nil,
        paymentOwner: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.PaymentOwner? = nil,
        itemId: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.ItemId? = nil,
        itemPriceId: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.ItemPriceId? = nil,
        cancelReasonCode: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.CancelReasonCode? = nil,
        businessEntityId: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.BusinessEntityId? = nil,
        invoice: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Invoice? = nil,
        subscription: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Subscription? = nil,
        customer: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Customer? = nil,
        relationship: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Relationship? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts5.Exports.RevenueRecognition.Reply.Create {
        try await self.contract.exports.revenueRecognition.create(
            ChargebeeContracts5.Exports.RevenueRecognition.Request.CreateHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts5.Exports.RevenueRecognition.Request.Create(
                reportBy: reportBy,
                reportFromMonth: reportFromMonth,
                reportFromYear: reportFromYear,
                reportToMonth: reportToMonth,
                reportToYear: reportToYear,
                currencyCode: currencyCode,
                includeDiscounts: includeDiscounts,
                paymentOwner: paymentOwner,
                itemId: itemId,
                itemPriceId: itemPriceId,
                cancelReasonCode: cancelReasonCode,
                businessEntityId: businessEntityId,
                invoice: invoice,
                subscription: subscription,
                customer: customer,
                relationship: relationship
            )
        )
    }
}
