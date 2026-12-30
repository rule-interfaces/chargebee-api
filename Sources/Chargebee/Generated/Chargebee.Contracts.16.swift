public import Chargebee_Calls_1
public import Chargebee_Contracts_5
public import Coder
public import Email
public import JSON

extension Chargebee.Path {
    public struct Coupon: Sendable {
        package let contract: ChargebeeContracts.API
        package let couponId: String
    }
}

extension Chargebee.Path {
    public func coupon(_ couponId: String) -> Chargebee.Path.Coupon { .init(contract: contract, couponId: couponId) }
}

extension Chargebee.Path.Coupon {
    public func updateForItems(
        name: String? = nil,
        invoiceName: String? = nil,
        discountType: ChargebeeContracts5.Coupons.Request.UpdateForItems.DiscountType? = nil,
        discountAmount: Int64? = nil,
        currencyCode: String? = nil,
        discountPercentage: Double? = nil,
        discountQuantity: Int32? = nil,
        applyOn: ChargebeeContracts5.Coupons.Request.UpdateForItems.ApplyOn? = nil,
        durationType: ChargebeeContracts5.Coupons.Request.UpdateForItems.DurationType? = nil,
        durationMonth: Int32? = nil,
        validFrom: Int64? = nil,
        validTill: Int64? = nil,
        maxRedemptions: Int32? = nil,
        invoiceNotes: String? = nil,
        metaData: Chargebee.Encoded<JSON>? = nil,
        includedInMrr: Bool? = nil,
        period: Int32? = nil,
        periodUnit: ChargebeeContracts5.Coupons.Request.UpdateForItems.PeriodUnit? = nil,
        accountingDetail: ChargebeeContracts5.Coupons.Request.UpdateForItems.AccountingDetail? = nil,
        itemConstraints: ChargebeeContracts5.Coupons.Request.UpdateForItems.ItemConstraints? = nil,
        itemConstraintCriteria: ChargebeeContracts5.Coupons.Request.UpdateForItems.ItemConstraintCriteria? = nil,
        couponConstraints: ChargebeeContracts5.Coupons.Request.UpdateForItems.CouponConstraints? = nil,
        additional: [String: String] = [:],
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts5.Coupons.Reply.UpdateForItems {
        try await self.contract.coupons.updateForItems(
            couponId: self.couponId,
            ChargebeeContracts5.Coupons.Request.UpdateForItemsHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts5.Coupons.Request.UpdateForItems(
                name: name,
                invoiceName: invoiceName,
                discountType: discountType,
                discountAmount: discountAmount,
                currencyCode: currencyCode,
                discountPercentage: discountPercentage,
                discountQuantity: discountQuantity,
                applyOn: applyOn,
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
                accountingDetail: accountingDetail,
                itemConstraints: itemConstraints,
                itemConstraintCriteria: itemConstraintCriteria,
                couponConstraints: couponConstraints,
                additional: additional
            )
        )
    }

    public func unarchive(
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts5.Coupons.Reply.Unarchive {
        try await self.contract.coupons.unarchive(
            couponId: self.couponId,
            ChargebeeContracts5.Coupons.Request.UnarchiveHeaders(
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

    public func delete(
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts5.Coupons.Reply.Delete {
        try await self.contract.coupons.delete(
            couponId: self.couponId,
            ChargebeeContracts5.Coupons.Request.DeleteHeaders(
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

    public func get(
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts5.Coupons.Reply.Get {
        try await self.contract.coupons.get(
            couponId: self.couponId,
            ChargebeeContracts5.Coupons.Request.GetHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            )
        )
    }
}
