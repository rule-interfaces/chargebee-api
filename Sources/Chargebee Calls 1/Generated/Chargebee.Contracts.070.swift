public import Chargebee_Contracts_5
public import Coder
public import Email
public import JSON

extension Chargebee.Path.Coupons {
    public struct CreateForItems: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path.Coupons {
    public var createForItems: Chargebee.Path.Coupons.CreateForItems { .init(contract: contract) }
}

extension Chargebee.Path.Coupons.CreateForItems {
    public func create(
        id: String,
        name: String,
        applyOn: ChargebeeContracts5.Coupons.CreateForItems.Request.Create.ApplyOn,
        invoiceName: String? = nil,
        discountType: ChargebeeContracts5.Coupons.CreateForItems.Request.Create.DiscountType? = nil,
        discountAmount: Int64? = nil,
        currencyCode: String? = nil,
        discountPercentage: Double? = nil,
        discountQuantity: Int32? = nil,
        durationType: ChargebeeContracts5.Coupons.CreateForItems.Request.Create.DurationType? = nil,
        durationMonth: Int32? = nil,
        validFrom: Int64? = nil,
        validTill: Int64? = nil,
        maxRedemptions: Int32? = nil,
        invoiceNotes: String? = nil,
        metaData: Chargebee.Encoded<JSON>? = nil,
        includedInMrr: Bool? = nil,
        period: Int32? = nil,
        periodUnit: ChargebeeContracts5.Coupons.CreateForItems.Request.Create.PeriodUnit? = nil,
        status: ChargebeeContracts5.Coupons.CreateForItems.Request.Create.Status? = nil,
        accountingDetail: ChargebeeContracts5.Coupons.CreateForItems.Request.Create.AccountingDetail? = nil,
        itemConstraints: ChargebeeContracts5.Coupons.CreateForItems.Request.Create.ItemConstraints? = nil,
        itemConstraintCriteria: ChargebeeContracts5.Coupons.CreateForItems.Request.Create.ItemConstraintCriteria? = nil,
        couponConstraints: ChargebeeContracts5.Coupons.CreateForItems.Request.Create.CouponConstraints? = nil,
        additional: [String: String] = [:],
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts5.Coupons.CreateForItems.Reply.Create {
        try await self.contract.coupons.createForItems.create(
            ChargebeeContracts5.Coupons.CreateForItems.Request.CreateHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts5.Coupons.CreateForItems.Request.Create(
                id: id,
                name: name,
                applyOn: applyOn,
                invoiceName: invoiceName,
                discountType: discountType,
                discountAmount: discountAmount,
                currencyCode: currencyCode,
                discountPercentage: discountPercentage,
                discountQuantity: discountQuantity,
                durationType: durationType,
                durationMonth: durationMonth,
                validFrom: validFrom,
                validTill: validTill,
                maxRedemptions: maxRedemptions,
                invoiceNotes: invoiceNotes,
                metaData: metaData,
                includedInMrr: includedInMrr,
                period: period,
                periodUnit: periodUnit,
                status: status,
                accountingDetail: accountingDetail,
                itemConstraints: itemConstraints,
                itemConstraintCriteria: itemConstraintCriteria,
                couponConstraints: couponConstraints,
                additional: additional
            )
        )
    }
}
