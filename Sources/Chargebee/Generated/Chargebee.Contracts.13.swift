public import Chargebee_Calls_1
public import Chargebee_Contracts_4
public import Coder
public import Email

extension Chargebee.Path {
    public struct Quote: Sendable {
        package let contract: ChargebeeContracts.API
        package let quoteId: String
    }
}

extension Chargebee.Path {
    public func quote(_ quoteId: String) -> Chargebee.Path.Quote { .init(contract: contract, quoteId: quoteId) }
}

extension Chargebee.Path.Quote {
    public func get(
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts4.Quotes.Reply.Get {
        try await self.contract.quotes.get(
            quoteId: self.quoteId,
            ChargebeeContracts4.Quotes.Request.GetHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            )
        )
    }

    public func updateStatus(
        status: ChargebeeContracts4.Quotes.Request.UpdateStatus.Status,
        comment: String? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts4.Quotes.Reply.UpdateStatus {
        try await self.contract.quotes.updateStatus(
            quoteId: self.quoteId,
            ChargebeeContracts4.Quotes.Request.UpdateStatusHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts4.Quotes.Request.UpdateStatus(status: status, comment: comment)
        )
    }

    public func extendExpiryDate(
        validTill: Int64,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts4.Quotes.Reply.ExtendExpiryDate {
        try await self.contract.quotes.extendExpiryDate(
            quoteId: self.quoteId,
            ChargebeeContracts4.Quotes.Request.ExtendExpiryDateHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts4.Quotes.Request.ExtendExpiryDate(validTill: validTill)
        )
    }

    public func editUpdateSubscriptionQuoteForItems(
        notes: String? = nil,
        expiresAt: Int64? = nil,
        mandatoryItemsToRemove: [String]? = nil,
        replaceItemsList: Bool? = nil,
        billingCycles: Int32? = nil,
        termsToCharge: Int32? = nil,
        reactivateFrom: Int64? = nil,
        billingAlignmentMode: ChargebeeContracts4.Quotes.Request.EditUpdateSubscriptionQuoteForItems.BillingAlignmentMode? = nil,
        couponIds: [String]? = nil,
        replaceCouponList: Bool? = nil,
        changeOption: ChargebeeContracts4.Quotes.Request.EditUpdateSubscriptionQuoteForItems.ChangeOption? = nil,
        changesScheduledAt: Int64? = nil,
        forceTermReset: Bool? = nil,
        reactivate: Bool? = nil,
        netTermDays: Int32? = nil,
        subscription: ChargebeeContracts4.Quotes.Request.EditUpdateSubscriptionQuoteForItems.Subscription? = nil,
        billingAddress: ChargebeeContracts4.Quotes.Request.EditUpdateSubscriptionQuoteForItems.BillingAddress? = nil,
        shippingAddress: ChargebeeContracts4.Quotes.Request.EditUpdateSubscriptionQuoteForItems.ShippingAddress? = nil,
        customer: ChargebeeContracts4.Quotes.Request.EditUpdateSubscriptionQuoteForItems.Customer? = nil,
        contractTerm: ChargebeeContracts4.Quotes.Request.EditUpdateSubscriptionQuoteForItems.ContractTerm? = nil,
        subscriptionItems: ChargebeeContracts4.Quotes.Request.EditUpdateSubscriptionQuoteForItems.SubscriptionItems? = nil,
        discounts: ChargebeeContracts4.Quotes.Request.EditUpdateSubscriptionQuoteForItems.Discounts? = nil,
        itemTiers: ChargebeeContracts4.Quotes.Request.EditUpdateSubscriptionQuoteForItems.ItemTiers? = nil,
        coupons: ChargebeeContracts4.Quotes.Request.EditUpdateSubscriptionQuoteForItems.Coupons? = nil,
        entitlementOverrides: ChargebeeContracts4.Quotes.Request.EditUpdateSubscriptionQuoteForItems.EntitlementOverrides? = nil,
        additional: [String: String] = [:],
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts4.Quotes.Reply.EditUpdateSubscriptionQuoteForItems {
        try await self.contract.quotes.editUpdateSubscriptionQuoteForItems(
            quoteId: self.quoteId,
            ChargebeeContracts4.Quotes.Request.EditUpdateSubscriptionQuoteForItemsHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts4.Quotes.Request.EditUpdateSubscriptionQuoteForItems(
                notes: notes,
                expiresAt: expiresAt,
                mandatoryItemsToRemove: mandatoryItemsToRemove,
                replaceItemsList: replaceItemsList,
                billingCycles: billingCycles,
                termsToCharge: termsToCharge,
                reactivateFrom: reactivateFrom,
                billingAlignmentMode: billingAlignmentMode,
                couponIds: couponIds,
                replaceCouponList: replaceCouponList,
                changeOption: changeOption,
                changesScheduledAt: changesScheduledAt,
                forceTermReset: forceTermReset,
                reactivate: reactivate,
                netTermDays: netTermDays,
                subscription: subscription,
                billingAddress: billingAddress,
                shippingAddress: shippingAddress,
                customer: customer,
                contractTerm: contractTerm,
                subscriptionItems: subscriptionItems,
                discounts: discounts,
                itemTiers: itemTiers,
                coupons: coupons,
                entitlementOverrides: entitlementOverrides,
                additional: additional
            )
        )
    }

    public func convert(
        invoiceDate: Int64? = nil,
        invoiceImmediately: Bool? = nil,
        createPendingInvoices: Bool? = nil,
        firstInvoicePending: Bool? = nil,
        subscription: ChargebeeContracts4.Quotes.Request.Convert.Subscription? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts4.Quotes.Reply.Convert {
        try await self.contract.quotes.convert(
            quoteId: self.quoteId,
            ChargebeeContracts4.Quotes.Request.ConvertHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts4.Quotes.Request.Convert(
                invoiceDate: invoiceDate,
                invoiceImmediately: invoiceImmediately,
                createPendingInvoices: createPendingInvoices,
                firstInvoicePending: firstInvoicePending,
                subscription: subscription
            )
        )
    }

    public func delete(
        comment: String? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts4.Quotes.Reply.Delete {
        try await self.contract.quotes.delete(
            quoteId: self.quoteId,
            ChargebeeContracts4.Quotes.Request.DeleteHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts4.Quotes.Request.Delete(comment: comment)
        )
    }

    public func editCreateSubscriptionQuoteForItems(
        notes: String? = nil,
        expiresAt: Int64? = nil,
        billingCycles: Int32? = nil,
        mandatoryItemsToRemove: [String]? = nil,
        termsToCharge: Int32? = nil,
        billingAlignmentMode: ChargebeeContracts4.Quotes.Request.EditCreateSubscriptionQuoteForItems.BillingAlignmentMode? = nil,
        couponIds: [String]? = nil,
        billingStartOption: ChargebeeContracts4.Quotes.Request.EditCreateSubscriptionQuoteForItems.BillingStartOption? = nil,
        netTermDays: Int32? = nil,
        subscription: ChargebeeContracts4.Quotes.Request.EditCreateSubscriptionQuoteForItems.Subscription? = nil,
        shippingAddress: ChargebeeContracts4.Quotes.Request.EditCreateSubscriptionQuoteForItems.ShippingAddress? = nil,
        contractTerm: ChargebeeContracts4.Quotes.Request.EditCreateSubscriptionQuoteForItems.ContractTerm? = nil,
        billingAddress: ChargebeeContracts4.Quotes.Request.EditCreateSubscriptionQuoteForItems.BillingAddress? = nil,
        subscriptionItems: ChargebeeContracts4.Quotes.Request.EditCreateSubscriptionQuoteForItems.SubscriptionItems? = nil,
        discounts: ChargebeeContracts4.Quotes.Request.EditCreateSubscriptionQuoteForItems.Discounts? = nil,
        itemTiers: ChargebeeContracts4.Quotes.Request.EditCreateSubscriptionQuoteForItems.ItemTiers? = nil,
        coupons: ChargebeeContracts4.Quotes.Request.EditCreateSubscriptionQuoteForItems.Coupons? = nil,
        entitlementOverrides: ChargebeeContracts4.Quotes.Request.EditCreateSubscriptionQuoteForItems.EntitlementOverrides? = nil,
        additional: [String: String] = [:],
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts4.Quotes.Reply.EditCreateSubscriptionQuoteForItems {
        try await self.contract.quotes.editCreateSubscriptionQuoteForItems(
            quoteId: self.quoteId,
            ChargebeeContracts4.Quotes.Request.EditCreateSubscriptionQuoteForItemsHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts4.Quotes.Request.EditCreateSubscriptionQuoteForItems(
                notes: notes,
                expiresAt: expiresAt,
                billingCycles: billingCycles,
                mandatoryItemsToRemove: mandatoryItemsToRemove,
                termsToCharge: termsToCharge,
                billingAlignmentMode: billingAlignmentMode,
                couponIds: couponIds,
                billingStartOption: billingStartOption,
                netTermDays: netTermDays,
                subscription: subscription,
                shippingAddress: shippingAddress,
                contractTerm: contractTerm,
                billingAddress: billingAddress,
                subscriptionItems: subscriptionItems,
                discounts: discounts,
                itemTiers: itemTiers,
                coupons: coupons,
                entitlementOverrides: entitlementOverrides,
                additional: additional
            )
        )
    }

    public func editForChargeItemsAndCharges(
        poNumber: String? = nil,
        notes: String? = nil,
        expiresAt: Int64? = nil,
        currencyCode: String? = nil,
        coupon: String? = nil,
        couponIds: [String]? = nil,
        netTermDays: Int32? = nil,
        billingAddress: ChargebeeContracts4.Quotes.Request.EditForChargeItemsAndCharges.BillingAddress? = nil,
        shippingAddress: ChargebeeContracts4.Quotes.Request.EditForChargeItemsAndCharges.ShippingAddress? = nil,
        itemPrices: ChargebeeContracts4.Quotes.Request.EditForChargeItemsAndCharges.ItemPrices? = nil,
        itemTiers: ChargebeeContracts4.Quotes.Request.EditForChargeItemsAndCharges.ItemTiers? = nil,
        charges: ChargebeeContracts4.Quotes.Request.EditForChargeItemsAndCharges.Charges? = nil,
        discounts: ChargebeeContracts4.Quotes.Request.EditForChargeItemsAndCharges.Discounts? = nil,
        taxProvidersFields: ChargebeeContracts4.Quotes.Request.EditForChargeItemsAndCharges.TaxProvidersFields? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts4.Quotes.Reply.EditForChargeItemsAndCharges {
        try await self.contract.quotes.editForChargeItemsAndCharges(
            quoteId: self.quoteId,
            ChargebeeContracts4.Quotes.Request.EditForChargeItemsAndChargesHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts4.Quotes.Request.EditForChargeItemsAndCharges(
                poNumber: poNumber,
                notes: notes,
                expiresAt: expiresAt,
                currencyCode: currencyCode,
                coupon: coupon,
                couponIds: couponIds,
                netTermDays: netTermDays,
                billingAddress: billingAddress,
                shippingAddress: shippingAddress,
                itemPrices: itemPrices,
                itemTiers: itemTiers,
                charges: charges,
                discounts: discounts,
                taxProvidersFields: taxProvidersFields
            )
        )
    }

    public func pdf(
        consolidatedView: Bool? = nil,
        dispositionType: ChargebeeContracts4.Quotes.Request.Pdf.DispositionType? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts4.Quotes.Reply.Pdf {
        try await self.contract.quotes.pdf(
            quoteId: self.quoteId,
            ChargebeeContracts4.Quotes.Request.PdfHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts4.Quotes.Request.Pdf(consolidatedView: consolidatedView, dispositionType: dispositionType)
        )
    }
}
