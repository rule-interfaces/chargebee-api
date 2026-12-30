public import Chargebee_Calls_1
public import Chargebee_Contracts_1
public import Coder
public import Email
public import JSON

extension Chargebee.Path {
    public struct Subscription: Sendable {
        package let contract: ChargebeeContracts.API
        package let subscriptionId: String
    }
}

extension Chargebee.Path {
    public func subscription(_ subscriptionId: String) -> Chargebee.Path.Subscription { .init(contract: contract, subscriptionId: subscriptionId) }
}

extension Chargebee.Path.Subscription {
    public func removeAdvanceInvoiceSchedule(
        specificDatesSchedule: ChargebeeContracts1.Subscriptions.Request.RemoveAdvanceInvoiceSchedule.SpecificDatesSchedule? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts1.Subscriptions.Reply.RemoveAdvanceInvoiceSchedule {
        try await self.contract.subscriptions.removeAdvanceInvoiceSchedule(
            subscriptionId: self.subscriptionId,
            ChargebeeContracts1.Subscriptions.Request.RemoveAdvanceInvoiceScheduleHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts1.Subscriptions.Request.RemoveAdvanceInvoiceSchedule(specificDatesSchedule: specificDatesSchedule)
        )
    }

    public func updateForItems(
        mandatoryItemsToRemove: [String]? = nil,
        replaceItemsList: Bool? = nil,
        netTermDays: Int32? = nil,
        invoiceDate: Int64? = nil,
        startDate: Int64? = nil,
        trialEnd: Int64? = nil,
        billingCycles: Int32? = nil,
        termsToCharge: Int32? = nil,
        reactivateFrom: Int64? = nil,
        billingAlignmentMode: ChargebeeContracts1.Subscriptions.Request.UpdateForItems.BillingAlignmentMode? = nil,
        autoCollection: ChargebeeContracts1.Subscriptions.Request.UpdateForItems.AutoCollection? = nil,
        offlinePaymentMethod: ChargebeeContracts1.Subscriptions.Request.UpdateForItems.OfflinePaymentMethod? = nil,
        poNumber: String? = nil,
        couponIds: [String]? = nil,
        replaceCouponList: Bool? = nil,
        prorate: Bool? = nil,
        endOfTerm: Bool? = nil,
        forceTermReset: Bool? = nil,
        reactivate: Bool? = nil,
        tokenId: String? = nil,
        invoiceNotes: String? = nil,
        metaData: Chargebee.Encoded<JSON>? = nil,
        invoiceImmediately: Bool? = nil,
        overrideRelationship: Bool? = nil,
        changesScheduledAt: Int64? = nil,
        changeOption: ChargebeeContracts1.Subscriptions.Request.UpdateForItems.ChangeOption? = nil,
        contractTermBillingCycleOnRenewal: Int32? = nil,
        freePeriod: Int32? = nil,
        freePeriodUnit: ChargebeeContracts1.Subscriptions.Request.UpdateForItems.FreePeriodUnit? = nil,
        createPendingInvoices: Bool? = nil,
        autoCloseInvoices: Bool? = nil,
        trialEndAction: ChargebeeContracts1.Subscriptions.Request.UpdateForItems.TrialEndAction? = nil,
        paymentInitiator: ChargebeeContracts1.Subscriptions.Request.UpdateForItems.PaymentInitiator? = nil,
        invoiceUsages: Bool? = nil,
        card: ChargebeeContracts1.Subscriptions.Request.UpdateForItems.Card? = nil,
        paymentMethod: ChargebeeContracts1.Subscriptions.Request.UpdateForItems.PaymentMethod? = nil,
        paymentIntent: ChargebeeContracts1.Subscriptions.Request.UpdateForItems.PaymentIntent? = nil,
        billingAddress: ChargebeeContracts1.Subscriptions.Request.UpdateForItems.BillingAddress? = nil,
        shippingAddress: ChargebeeContracts1.Subscriptions.Request.UpdateForItems.ShippingAddress? = nil,
        statementDescriptor: ChargebeeContracts1.Subscriptions.Request.UpdateForItems.StatementDescriptor? = nil,
        customer: ChargebeeContracts1.Subscriptions.Request.UpdateForItems.Customer? = nil,
        contractTerm: ChargebeeContracts1.Subscriptions.Request.UpdateForItems.ContractTerm? = nil,
        billingOverride: ChargebeeContracts1.Subscriptions.Request.UpdateForItems.BillingOverride? = nil,
        subscriptionItems: ChargebeeContracts1.Subscriptions.Request.UpdateForItems.SubscriptionItems? = nil,
        discounts: ChargebeeContracts1.Subscriptions.Request.UpdateForItems.Discounts? = nil,
        itemTiers: ChargebeeContracts1.Subscriptions.Request.UpdateForItems.ItemTiers? = nil,
        additional: [String: String] = [:],
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts1.Subscriptions.Reply.UpdateForItems {
        try await self.contract.subscriptions.updateForItems(
            subscriptionId: self.subscriptionId,
            ChargebeeContracts1.Subscriptions.Request.UpdateForItemsHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts1.Subscriptions.Request.UpdateForItems(
                mandatoryItemsToRemove: mandatoryItemsToRemove,
                replaceItemsList: replaceItemsList,
                netTermDays: netTermDays,
                invoiceDate: invoiceDate,
                startDate: startDate,
                trialEnd: trialEnd,
                billingCycles: billingCycles,
                termsToCharge: termsToCharge,
                reactivateFrom: reactivateFrom,
                billingAlignmentMode: billingAlignmentMode,
                autoCollection: autoCollection,
                offlinePaymentMethod: offlinePaymentMethod,
                poNumber: poNumber,
                couponIds: couponIds,
                replaceCouponList: replaceCouponList,
                prorate: prorate,
                endOfTerm: endOfTerm,
                forceTermReset: forceTermReset,
                reactivate: reactivate,
                tokenId: tokenId,
                invoiceNotes: invoiceNotes,
                metaData: metaData,
                invoiceImmediately: invoiceImmediately,
                overrideRelationship: overrideRelationship,
                changesScheduledAt: changesScheduledAt,
                changeOption: changeOption,
                contractTermBillingCycleOnRenewal: contractTermBillingCycleOnRenewal,
                freePeriod: freePeriod,
                freePeriodUnit: freePeriodUnit,
                createPendingInvoices: createPendingInvoices,
                autoCloseInvoices: autoCloseInvoices,
                trialEndAction: trialEndAction,
                paymentInitiator: paymentInitiator,
                invoiceUsages: invoiceUsages,
                card: card,
                paymentMethod: paymentMethod,
                paymentIntent: paymentIntent,
                billingAddress: billingAddress,
                shippingAddress: shippingAddress,
                statementDescriptor: statementDescriptor,
                customer: customer,
                contractTerm: contractTerm,
                billingOverride: billingOverride,
                subscriptionItems: subscriptionItems,
                discounts: discounts,
                itemTiers: itemTiers,
                additional: additional
            )
        )
    }

    public func removeCoupons(
        couponIds: [String]? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts1.Subscriptions.Reply.RemoveCoupons {
        try await self.contract.subscriptions.removeCoupons(
            subscriptionId: self.subscriptionId,
            ChargebeeContracts1.Subscriptions.Request.RemoveCouponsHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts1.Subscriptions.Request.RemoveCoupons(couponIds: couponIds)
        )
    }

    public func resume(
        resumeOption: ChargebeeContracts1.Subscriptions.Request.Resume.ResumeOption? = nil,
        resumeDate: Int64? = nil,
        chargesHandling: ChargebeeContracts1.Subscriptions.Request.Resume.ChargesHandling? = nil,
        unpaidInvoicesHandling: ChargebeeContracts1.Subscriptions.Request.Resume.UnpaidInvoicesHandling? = nil,
        paymentInitiator: ChargebeeContracts1.Subscriptions.Request.Resume.PaymentInitiator? = nil,
        paymentIntent: ChargebeeContracts1.Subscriptions.Request.Resume.PaymentIntent? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts1.Subscriptions.Reply.Resume {
        try await self.contract.subscriptions.resume(
            subscriptionId: self.subscriptionId,
            ChargebeeContracts1.Subscriptions.Request.ResumeHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts1.Subscriptions.Request.Resume(
                resumeOption: resumeOption,
                resumeDate: resumeDate,
                chargesHandling: chargesHandling,
                unpaidInvoicesHandling: unpaidInvoicesHandling,
                paymentInitiator: paymentInitiator,
                paymentIntent: paymentIntent
            )
        )
    }

    public func cancelForItems(
        cancelOption: ChargebeeContracts1.Subscriptions.Request.CancelForItems.CancelOption? = nil,
        endOfTerm: Bool? = nil,
        cancelAt: Int64? = nil,
        creditOptionForCurrentTermCharges: ChargebeeContracts1.Subscriptions.Request.CancelForItems.CreditOptionForCurrentTermCharges? = nil,
        unbilledChargesOption: ChargebeeContracts1.Subscriptions.Request.CancelForItems.UnbilledChargesOption? = nil,
        accountReceivablesHandling: ChargebeeContracts1.Subscriptions.Request.CancelForItems.AccountReceivablesHandling? = nil,
        refundableCreditsHandling: ChargebeeContracts1.Subscriptions.Request.CancelForItems.RefundableCreditsHandling? = nil,
        contractTermCancelOption: ChargebeeContracts1.Subscriptions.Request.CancelForItems.ContractTermCancelOption? = nil,
        invoiceDate: Int64? = nil,
        includeCancellationDayInBilling: Bool? = nil,
        cancelReasonCode: String? = nil,
        decommissioned: Bool? = nil,
        subscriptionItems: ChargebeeContracts1.Subscriptions.Request.CancelForItems.SubscriptionItems? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts1.Subscriptions.Reply.CancelForItems {
        try await self.contract.subscriptions.cancelForItems(
            subscriptionId: self.subscriptionId,
            ChargebeeContracts1.Subscriptions.Request.CancelForItemsHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts1.Subscriptions.Request.CancelForItems(
                cancelOption: cancelOption,
                endOfTerm: endOfTerm,
                cancelAt: cancelAt,
                creditOptionForCurrentTermCharges: creditOptionForCurrentTermCharges,
                unbilledChargesOption: unbilledChargesOption,
                accountReceivablesHandling: accountReceivablesHandling,
                refundableCreditsHandling: refundableCreditsHandling,
                contractTermCancelOption: contractTermCancelOption,
                invoiceDate: invoiceDate,
                includeCancellationDayInBilling: includeCancellationDayInBilling,
                cancelReasonCode: cancelReasonCode,
                decommissioned: decommissioned,
                subscriptionItems: subscriptionItems
            )
        )
    }

    public func regenerateInvoice(
        dateFrom: Int64? = nil,
        dateTo: Int64? = nil,
        prorate: Bool? = nil,
        invoiceImmediately: Bool? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts1.Subscriptions.Reply.RegenerateInvoice {
        try await self.contract.subscriptions.regenerateInvoice(
            subscriptionId: self.subscriptionId,
            ChargebeeContracts1.Subscriptions.Request.RegenerateInvoiceHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts1.Subscriptions.Request.RegenerateInvoice(dateFrom: dateFrom, dateTo: dateTo, prorate: prorate, invoiceImmediately: invoiceImmediately)
        )
    }

    public func move(
        toCustomerId: String,
        copyPaymentSource: Bool? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts1.Subscriptions.Reply.Move {
        try await self.contract.subscriptions.move(
            subscriptionId: self.subscriptionId,
            ChargebeeContracts1.Subscriptions.Request.MoveHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts1.Subscriptions.Request.Move(toCustomerId: toCustomerId, copyPaymentSource: copyPaymentSource)
        )
    }

    public func removeScheduledCancellation(
        billingCycles: Int32? = nil,
        contractTermBillingCycleOnRenewal: Int32? = nil,
        contractTerm: ChargebeeContracts1.Subscriptions.Request.RemoveScheduledCancellation.ContractTerm? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts1.Subscriptions.Reply.RemoveScheduledCancellation {
        try await self.contract.subscriptions.removeScheduledCancellation(
            subscriptionId: self.subscriptionId,
            ChargebeeContracts1.Subscriptions.Request.RemoveScheduledCancellationHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts1.Subscriptions.Request.RemoveScheduledCancellation(
                billingCycles: billingCycles,
                contractTermBillingCycleOnRenewal: contractTermBillingCycleOnRenewal,
                contractTerm: contractTerm
            )
        )
    }

    public func reactivate(
        trialEnd: Int64? = nil,
        billingCycles: Int32? = nil,
        reactivateFrom: Int64? = nil,
        invoiceImmediately: Bool? = nil,
        billingAlignmentMode: ChargebeeContracts1.Subscriptions.Request.Reactivate.BillingAlignmentMode? = nil,
        termsToCharge: Int32? = nil,
        invoiceDate: Int64? = nil,
        contractTermBillingCycleOnRenewal: Int32? = nil,
        paymentInitiator: ChargebeeContracts1.Subscriptions.Request.Reactivate.PaymentInitiator? = nil,
        contractTerm: ChargebeeContracts1.Subscriptions.Request.Reactivate.ContractTerm? = nil,
        statementDescriptor: ChargebeeContracts1.Subscriptions.Request.Reactivate.StatementDescriptor? = nil,
        paymentIntent: ChargebeeContracts1.Subscriptions.Request.Reactivate.PaymentIntent? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts1.Subscriptions.Reply.Reactivate {
        try await self.contract.subscriptions.reactivate(
            subscriptionId: self.subscriptionId,
            ChargebeeContracts1.Subscriptions.Request.ReactivateHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts1.Subscriptions.Request.Reactivate(
                trialEnd: trialEnd,
                billingCycles: billingCycles,
                reactivateFrom: reactivateFrom,
                invoiceImmediately: invoiceImmediately,
                billingAlignmentMode: billingAlignmentMode,
                termsToCharge: termsToCharge,
                invoiceDate: invoiceDate,
                contractTermBillingCycleOnRenewal: contractTermBillingCycleOnRenewal,
                paymentInitiator: paymentInitiator,
                contractTerm: contractTerm,
                statementDescriptor: statementDescriptor,
                paymentIntent: paymentIntent
            )
        )
    }

    public func chargeFutureRenewals(
        termsToCharge: Int32? = nil,
        invoiceImmediately: Bool? = nil,
        scheduleType: ChargebeeContracts1.Subscriptions.Request.ChargeFutureRenewals.ScheduleType? = nil,
        fixedIntervalSchedule: ChargebeeContracts1.Subscriptions.Request.ChargeFutureRenewals.FixedIntervalSchedule? = nil,
        specificDatesSchedule: ChargebeeContracts1.Subscriptions.Request.ChargeFutureRenewals.SpecificDatesSchedule? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts1.Subscriptions.Reply.ChargeFutureRenewals {
        try await self.contract.subscriptions.chargeFutureRenewals(
            subscriptionId: self.subscriptionId,
            ChargebeeContracts1.Subscriptions.Request.ChargeFutureRenewalsHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts1.Subscriptions.Request.ChargeFutureRenewals(
                termsToCharge: termsToCharge,
                invoiceImmediately: invoiceImmediately,
                scheduleType: scheduleType,
                fixedIntervalSchedule: fixedIntervalSchedule,
                specificDatesSchedule: specificDatesSchedule
            )
        )
    }

    public func addChargeAtTermEnd(
        description: String,
        amount: Int64? = nil,
        amountInDecimal: String? = nil,
        avalaraSaleType: ChargebeeContracts1.Subscriptions.Request.AddChargeAtTermEnd.AvalaraSaleType? = nil,
        avalaraTransactionType: Int32? = nil,
        avalaraServiceType: Int32? = nil,
        dateFrom: Int64? = nil,
        dateTo: Int64? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts1.Subscriptions.Reply.AddChargeAtTermEnd {
        try await self.contract.subscriptions.addChargeAtTermEnd(
            subscriptionId: self.subscriptionId,
            ChargebeeContracts1.Subscriptions.Request.AddChargeAtTermEndHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts1.Subscriptions.Request.AddChargeAtTermEnd(
                description: description,
                amount: amount,
                amountInDecimal: amountInDecimal,
                avalaraSaleType: avalaraSaleType,
                avalaraTransactionType: avalaraTransactionType,
                avalaraServiceType: avalaraServiceType,
                dateFrom: dateFrom,
                dateTo: dateTo
            )
        )
    }

    public func removeScheduledChanges(
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts1.Subscriptions.Reply.RemoveScheduledChanges {
        try await self.contract.subscriptions.removeScheduledChanges(
            subscriptionId: self.subscriptionId,
            ChargebeeContracts1.Subscriptions.Request.RemoveScheduledChangesHeaders(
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

    public func changeTermEnd(
        termEndsAt: Int64,
        prorate: Bool? = nil,
        invoiceImmediately: Bool? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts1.Subscriptions.Reply.ChangeTermEnd {
        try await self.contract.subscriptions.changeTermEnd(
            subscriptionId: self.subscriptionId,
            ChargebeeContracts1.Subscriptions.Request.ChangeTermEndHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts1.Subscriptions.Request.ChangeTermEnd(termEndsAt: termEndsAt, prorate: prorate, invoiceImmediately: invoiceImmediately)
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
    ) async throws(Chargebee.Failure) -> ChargebeeContracts1.Subscriptions.Reply.Delete {
        try await self.contract.subscriptions.delete(
            subscriptionId: self.subscriptionId,
            ChargebeeContracts1.Subscriptions.Request.DeleteHeaders(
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

    public func importUnbilledCharges(
        unbilledCharges: ChargebeeContracts1.Subscriptions.Request.ImportUnbilledCharges.UnbilledCharges? = nil,
        discounts: ChargebeeContracts1.Subscriptions.Request.ImportUnbilledCharges.Discounts? = nil,
        tiers: ChargebeeContracts1.Subscriptions.Request.ImportUnbilledCharges.Tiers? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts1.Subscriptions.Reply.ImportUnbilledCharges {
        try await self.contract.subscriptions.importUnbilledCharges(
            subscriptionId: self.subscriptionId,
            ChargebeeContracts1.Subscriptions.Request.ImportUnbilledChargesHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts1.Subscriptions.Request.ImportUnbilledCharges(unbilledCharges: unbilledCharges, discounts: discounts, tiers: tiers)
        )
    }

    public func removeScheduledResumption(
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts1.Subscriptions.Reply.RemoveScheduledResumption {
        try await self.contract.subscriptions.removeScheduledResumption(
            subscriptionId: self.subscriptionId,
            ChargebeeContracts1.Subscriptions.Request.RemoveScheduledResumptionHeaders(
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
    ) async throws(Chargebee.Failure) -> ChargebeeContracts1.Subscriptions.Reply.Get {
        try await self.contract.subscriptions.get(
            subscriptionId: self.subscriptionId,
            ChargebeeContracts1.Subscriptions.Request.GetHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            )
        )
    }

    public func importContractTerm(
        contractTermBillingCycleOnRenewal: Int32? = nil,
        contractTerm: ChargebeeContracts1.Subscriptions.Request.ImportContractTerm.ContractTerm? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts1.Subscriptions.Reply.ImportContractTerm {
        try await self.contract.subscriptions.importContractTerm(
            subscriptionId: self.subscriptionId,
            ChargebeeContracts1.Subscriptions.Request.ImportContractTermHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts1.Subscriptions.Request.ImportContractTerm(contractTermBillingCycleOnRenewal: contractTermBillingCycleOnRenewal, contractTerm: contractTerm)
        )
    }

    public func overrideBillingProfile(
        paymentSourceId: String? = nil,
        autoCollection: ChargebeeContracts1.Subscriptions.Request.OverrideBillingProfile.AutoCollection? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts1.Subscriptions.Reply.OverrideBillingProfile {
        try await self.contract.subscriptions.overrideBillingProfile(
            subscriptionId: self.subscriptionId,
            ChargebeeContracts1.Subscriptions.Request.OverrideBillingProfileHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts1.Subscriptions.Request.OverrideBillingProfile(paymentSourceId: paymentSourceId, autoCollection: autoCollection)
        )
    }

    public func removeScheduledPause(
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts1.Subscriptions.Reply.RemoveScheduledPause {
        try await self.contract.subscriptions.removeScheduledPause(
            subscriptionId: self.subscriptionId,
            ChargebeeContracts1.Subscriptions.Request.RemoveScheduledPauseHeaders(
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

    public func editAdvanceInvoiceSchedule(
        termsToCharge: Int32? = nil,
        scheduleType: ChargebeeContracts1.Subscriptions.Request.EditAdvanceInvoiceSchedule.ScheduleType? = nil,
        fixedIntervalSchedule: ChargebeeContracts1.Subscriptions.Request.EditAdvanceInvoiceSchedule.FixedIntervalSchedule? = nil,
        specificDatesSchedule: ChargebeeContracts1.Subscriptions.Request.EditAdvanceInvoiceSchedule.SpecificDatesSchedule? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts1.Subscriptions.Reply.EditAdvanceInvoiceSchedule {
        try await self.contract.subscriptions.editAdvanceInvoiceSchedule(
            subscriptionId: self.subscriptionId,
            ChargebeeContracts1.Subscriptions.Request.EditAdvanceInvoiceScheduleHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts1.Subscriptions.Request.EditAdvanceInvoiceSchedule(
                termsToCharge: termsToCharge,
                scheduleType: scheduleType,
                fixedIntervalSchedule: fixedIntervalSchedule,
                specificDatesSchedule: specificDatesSchedule
            )
        )
    }

    public func pause(
        pauseOption: ChargebeeContracts1.Subscriptions.Request.Pause.PauseOption? = nil,
        pauseDate: Int64? = nil,
        unbilledChargesHandling: ChargebeeContracts1.Subscriptions.Request.Pause.UnbilledChargesHandling? = nil,
        invoiceDunningHandling: ChargebeeContracts1.Subscriptions.Request.Pause.InvoiceDunningHandling? = nil,
        skipBillingCycles: Int32? = nil,
        resumeDate: Int64? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts1.Subscriptions.Reply.Pause {
        try await self.contract.subscriptions.pause(
            subscriptionId: self.subscriptionId,
            ChargebeeContracts1.Subscriptions.Request.PauseHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts1.Subscriptions.Request.Pause(
                pauseOption: pauseOption,
                pauseDate: pauseDate,
                unbilledChargesHandling: unbilledChargesHandling,
                invoiceDunningHandling: invoiceDunningHandling,
                skipBillingCycles: skipBillingCycles,
                resumeDate: resumeDate
            )
        )
    }

    public func updateScheduledChanges(
        cancelReasonCode: String? = nil,
        actionType: ChargebeeContracts1.Subscriptions.Request.UpdateScheduledChanges.ActionType? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts1.Subscriptions.Reply.UpdateScheduledChanges {
        try await self.contract.subscriptions.updateScheduledChanges(
            subscriptionId: self.subscriptionId,
            ChargebeeContracts1.Subscriptions.Request.UpdateScheduledChangesHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts1.Subscriptions.Request.UpdateScheduledChanges(cancelReasonCode: cancelReasonCode, actionType: actionType)
        )
    }

    public func cancelSubscriptionForItemsEstimate(
        cancelOption: ChargebeeContracts1.Subscriptions.Request.CancelSubscriptionForItemsEstimate.CancelOption? = nil,
        endOfTerm: Bool? = nil,
        cancelAt: Int64? = nil,
        creditOptionForCurrentTermCharges: ChargebeeContracts1.Subscriptions.Request.CancelSubscriptionForItemsEstimate.CreditOptionForCurrentTermCharges? = nil,
        unbilledChargesOption: ChargebeeContracts1.Subscriptions.Request.CancelSubscriptionForItemsEstimate.UnbilledChargesOption? = nil,
        accountReceivablesHandling: ChargebeeContracts1.Subscriptions.Request.CancelSubscriptionForItemsEstimate.AccountReceivablesHandling? = nil,
        refundableCreditsHandling: ChargebeeContracts1.Subscriptions.Request.CancelSubscriptionForItemsEstimate.RefundableCreditsHandling? = nil,
        contractTermCancelOption: ChargebeeContracts1.Subscriptions.Request.CancelSubscriptionForItemsEstimate.ContractTermCancelOption? = nil,
        invoiceDate: Int64? = nil,
        includeCancellationDayInBilling: Bool? = nil,
        cancelReasonCode: String? = nil,
        subscriptionItems: ChargebeeContracts1.Subscriptions.Request.CancelSubscriptionForItemsEstimate.SubscriptionItems? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts1.Subscriptions.Reply.CancelSubscriptionForItemsEstimate {
        try await self.contract.subscriptions.cancelSubscriptionForItemsEstimate(
            subscriptionId: self.subscriptionId,
            ChargebeeContracts1.Subscriptions.Request.CancelSubscriptionForItemsEstimateHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts1.Subscriptions.Request.CancelSubscriptionForItemsEstimate(
                cancelOption: cancelOption,
                endOfTerm: endOfTerm,
                cancelAt: cancelAt,
                creditOptionForCurrentTermCharges: creditOptionForCurrentTermCharges,
                unbilledChargesOption: unbilledChargesOption,
                accountReceivablesHandling: accountReceivablesHandling,
                refundableCreditsHandling: refundableCreditsHandling,
                contractTermCancelOption: contractTermCancelOption,
                invoiceDate: invoiceDate,
                includeCancellationDayInBilling: includeCancellationDayInBilling,
                cancelReasonCode: cancelReasonCode,
                subscriptionItems: subscriptionItems
            )
        )
    }

    public func resumeSubscriptionEstimate(
        resumeOption: ChargebeeContracts1.Subscriptions.Request.ResumeSubscriptionEstimate.ResumeOption? = nil,
        chargesHandling: ChargebeeContracts1.Subscriptions.Request.ResumeSubscriptionEstimate.ChargesHandling? = nil,
        subscription: ChargebeeContracts1.Subscriptions.Request.ResumeSubscriptionEstimate.Subscription? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts1.Subscriptions.Reply.ResumeSubscriptionEstimate {
        try await self.contract.subscriptions.resumeSubscriptionEstimate(
            subscriptionId: self.subscriptionId,
            ChargebeeContracts1.Subscriptions.Request.ResumeSubscriptionEstimateHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts1.Subscriptions.Request.ResumeSubscriptionEstimate(resumeOption: resumeOption, chargesHandling: chargesHandling, subscription: subscription)
        )
    }

    public func regenerateInvoiceEstimate(
        dateFrom: Int64? = nil,
        dateTo: Int64? = nil,
        prorate: Bool? = nil,
        invoiceImmediately: Bool? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts1.Subscriptions.Reply.RegenerateInvoiceEstimate {
        try await self.contract.subscriptions.regenerateInvoiceEstimate(
            subscriptionId: self.subscriptionId,
            ChargebeeContracts1.Subscriptions.Request.RegenerateInvoiceEstimateHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts1.Subscriptions.Request.RegenerateInvoiceEstimate(dateFrom: dateFrom, dateTo: dateTo, prorate: prorate, invoiceImmediately: invoiceImmediately)
        )
    }

    public func changeTermEndEstimate(
        termEndsAt: Int64,
        prorate: Bool? = nil,
        invoiceImmediately: Bool? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts1.Subscriptions.Reply.ChangeTermEndEstimate {
        try await self.contract.subscriptions.changeTermEndEstimate(
            subscriptionId: self.subscriptionId,
            ChargebeeContracts1.Subscriptions.Request.ChangeTermEndEstimateHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts1.Subscriptions.Request.ChangeTermEndEstimate(termEndsAt: termEndsAt, prorate: prorate, invoiceImmediately: invoiceImmediately)
        )
    }

    public func pauseSubscriptionEstimate(
        pauseOption: ChargebeeContracts1.Subscriptions.Request.PauseSubscriptionEstimate.PauseOption? = nil,
        unbilledChargesHandling: ChargebeeContracts1.Subscriptions.Request.PauseSubscriptionEstimate.UnbilledChargesHandling? = nil,
        subscription: ChargebeeContracts1.Subscriptions.Request.PauseSubscriptionEstimate.Subscription? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts1.Subscriptions.Reply.PauseSubscriptionEstimate {
        try await self.contract.subscriptions.pauseSubscriptionEstimate(
            subscriptionId: self.subscriptionId,
            ChargebeeContracts1.Subscriptions.Request.PauseSubscriptionEstimateHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts1.Subscriptions.Request.PauseSubscriptionEstimate(pauseOption: pauseOption, unbilledChargesHandling: unbilledChargesHandling, subscription: subscription)
        )
    }

    public func advanceInvoiceEstimate(
        termsToCharge: Int32? = nil,
        invoiceImmediately: Bool? = nil,
        scheduleType: ChargebeeContracts1.Subscriptions.Request.AdvanceInvoiceEstimate.ScheduleType? = nil,
        fixedIntervalSchedule: ChargebeeContracts1.Subscriptions.Request.AdvanceInvoiceEstimate.FixedIntervalSchedule? = nil,
        specificDatesSchedule: ChargebeeContracts1.Subscriptions.Request.AdvanceInvoiceEstimate.SpecificDatesSchedule? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts1.Subscriptions.Reply.AdvanceInvoiceEstimate {
        try await self.contract.subscriptions.advanceInvoiceEstimate(
            subscriptionId: self.subscriptionId,
            ChargebeeContracts1.Subscriptions.Request.AdvanceInvoiceEstimateHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts1.Subscriptions.Request.AdvanceInvoiceEstimate(
                termsToCharge: termsToCharge,
                invoiceImmediately: invoiceImmediately,
                scheduleType: scheduleType,
                fixedIntervalSchedule: fixedIntervalSchedule,
                specificDatesSchedule: specificDatesSchedule
            )
        )
    }

    public func deleteUsage(
        id: String,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts1.Subscriptions.Reply.DeleteUsage {
        try await self.contract.subscriptions.deleteUsage(
            subscriptionId: self.subscriptionId,
            ChargebeeContracts1.Subscriptions.Request.DeleteUsageHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts1.Subscriptions.Request.DeleteUsage(id: id)
        )
    }

    public func createRamp(
        effectiveFrom: Int64,
        description: String? = nil,
        couponsToRemove: [String]? = nil,
        discountsToRemove: [String]? = nil,
        itemsToRemove: [String]? = nil,
        billingConfiguration: ChargebeeContracts1.Subscriptions.Request.CreateRamp.BillingConfiguration? = nil,
        contractTerm: ChargebeeContracts1.Subscriptions.Request.CreateRamp.ContractTerm? = nil,
        itemsToAdd: ChargebeeContracts1.Subscriptions.Request.CreateRamp.ItemsToAdd? = nil,
        itemsToUpdate: ChargebeeContracts1.Subscriptions.Request.CreateRamp.ItemsToUpdate? = nil,
        itemTiers: ChargebeeContracts1.Subscriptions.Request.CreateRamp.ItemTiers? = nil,
        couponsToAdd: ChargebeeContracts1.Subscriptions.Request.CreateRamp.CouponsToAdd? = nil,
        discountsToAdd: ChargebeeContracts1.Subscriptions.Request.CreateRamp.DiscountsToAdd? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts1.Subscriptions.Reply.CreateRamp {
        try await self.contract.subscriptions.createRamp(
            subscriptionId: self.subscriptionId,
            ChargebeeContracts1.Subscriptions.Request.CreateRampHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts1.Subscriptions.Request.CreateRamp(
                effectiveFrom: effectiveFrom,
                description: description,
                couponsToRemove: couponsToRemove,
                discountsToRemove: discountsToRemove,
                itemsToRemove: itemsToRemove,
                billingConfiguration: billingConfiguration,
                contractTerm: contractTerm,
                itemsToAdd: itemsToAdd,
                itemsToUpdate: itemsToUpdate,
                itemTiers: itemTiers,
                couponsToAdd: couponsToAdd,
                discountsToAdd: discountsToAdd
            )
        )
    }
}
