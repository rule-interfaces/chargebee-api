public import Chargebee_Calls_1
public import Chargebee_Contracts_2
public import Coder
public import Email
public import IETF_RFC_3986
public import JSON

extension Chargebee.Path {
    public struct Customer: Sendable {
        package let contract: ChargebeeContracts.API
        package let customerId: String
    }
}

extension Chargebee.Path {
    public func customer(_ customerId: String) -> Chargebee.Path.Customer { .init(contract: contract, customerId: customerId) }
}

extension Chargebee.Path.Customer {
    public func importForItems(
        status: ChargebeeContracts2.Customers.Request.ImportForItems.Status,
        exhaustedCouponIds: [String]? = nil,
        id: String? = nil,
        trialEnd: Int64? = nil,
        billingCycles: Int32? = nil,
        netTermDays: Int32? = nil,
        startDate: Int64? = nil,
        autoCollection: ChargebeeContracts2.Customers.Request.ImportForItems.AutoCollection? = nil,
        poNumber: String? = nil,
        couponIds: [String]? = nil,
        paymentSourceId: String? = nil,
        currentTermEnd: Int64? = nil,
        currentTermStart: Int64? = nil,
        trialStart: Int64? = nil,
        cancelledAt: Int64? = nil,
        startedAt: Int64? = nil,
        activatedAt: Int64? = nil,
        pauseDate: Int64? = nil,
        resumeDate: Int64? = nil,
        contractTermBillingCycleOnRenewal: Int32? = nil,
        createCurrentTermInvoice: Bool? = nil,
        invoiceNotes: String? = nil,
        metaData: Chargebee.Encoded<JSON>? = nil,
        cancelReasonCode: String? = nil,
        createPendingInvoices: Bool? = nil,
        autoCloseInvoices: Bool? = nil,
        contractTerm: ChargebeeContracts2.Customers.Request.ImportForItems.ContractTerm? = nil,
        transaction: ChargebeeContracts2.Customers.Request.ImportForItems.Transaction? = nil,
        shippingAddress: ChargebeeContracts2.Customers.Request.ImportForItems.ShippingAddress? = nil,
        subscriptionItems: ChargebeeContracts2.Customers.Request.ImportForItems.SubscriptionItems? = nil,
        discounts: ChargebeeContracts2.Customers.Request.ImportForItems.Discounts? = nil,
        chargedItems: ChargebeeContracts2.Customers.Request.ImportForItems.ChargedItems? = nil,
        itemTiers: ChargebeeContracts2.Customers.Request.ImportForItems.ItemTiers? = nil,
        additional: [String: String] = [:],
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts2.Customers.Reply.ImportForItems {
        try await self.contract.customers.importForItems(
            customerId: self.customerId,
            ChargebeeContracts2.Customers.Request.ImportForItemsHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts2.Customers.Request.ImportForItems(
                status: status,
                exhaustedCouponIds: exhaustedCouponIds,
                id: id,
                trialEnd: trialEnd,
                billingCycles: billingCycles,
                netTermDays: netTermDays,
                startDate: startDate,
                autoCollection: autoCollection,
                poNumber: poNumber,
                couponIds: couponIds,
                paymentSourceId: paymentSourceId,
                currentTermEnd: currentTermEnd,
                currentTermStart: currentTermStart,
                trialStart: trialStart,
                cancelledAt: cancelledAt,
                startedAt: startedAt,
                activatedAt: activatedAt,
                pauseDate: pauseDate,
                resumeDate: resumeDate,
                contractTermBillingCycleOnRenewal: contractTermBillingCycleOnRenewal,
                createCurrentTermInvoice: createCurrentTermInvoice,
                invoiceNotes: invoiceNotes,
                metaData: metaData,
                cancelReasonCode: cancelReasonCode,
                createPendingInvoices: createPendingInvoices,
                autoCloseInvoices: autoCloseInvoices,
                contractTerm: contractTerm,
                transaction: transaction,
                shippingAddress: shippingAddress,
                subscriptionItems: subscriptionItems,
                discounts: discounts,
                chargedItems: chargedItems,
                itemTiers: itemTiers,
                additional: additional
            )
        )
    }

    public func subscriptionForItems(
        id: String? = nil,
        businessEntityId: String? = nil,
        brandId: String? = nil,
        trialEnd: Int64? = nil,
        billingCycles: Int32? = nil,
        mandatoryItemsToRemove: [String]? = nil,
        netTermDays: Int32? = nil,
        startDate: Int64? = nil,
        autoCollection: ChargebeeContracts2.Customers.Request.SubscriptionForItems.AutoCollection? = nil,
        termsToCharge: Int32? = nil,
        billingAlignmentMode: ChargebeeContracts2.Customers.Request.SubscriptionForItems.BillingAlignmentMode? = nil,
        offlinePaymentMethod: ChargebeeContracts2.Customers.Request.SubscriptionForItems.OfflinePaymentMethod? = nil,
        poNumber: String? = nil,
        couponIds: [String]? = nil,
        paymentSourceId: String? = nil,
        overrideRelationship: Bool? = nil,
        invoiceNotes: String? = nil,
        invoiceDate: Int64? = nil,
        metaData: Chargebee.Encoded<JSON>? = nil,
        invoiceImmediately: Bool? = nil,
        replacePrimaryPaymentSource: Bool? = nil,
        freePeriod: Int32? = nil,
        freePeriodUnit: ChargebeeContracts2.Customers.Request.SubscriptionForItems.FreePeriodUnit? = nil,
        contractTermBillingCycleOnRenewal: Int32? = nil,
        createPendingInvoices: Bool? = nil,
        autoCloseInvoices: Bool? = nil,
        firstInvoicePending: Bool? = nil,
        trialEndAction: ChargebeeContracts2.Customers.Request.SubscriptionForItems.TrialEndAction? = nil,
        paymentInitiator: ChargebeeContracts2.Customers.Request.SubscriptionForItems.PaymentInitiator? = nil,
        shippingAddress: ChargebeeContracts2.Customers.Request.SubscriptionForItems.ShippingAddress? = nil,
        statementDescriptor: ChargebeeContracts2.Customers.Request.SubscriptionForItems.StatementDescriptor? = nil,
        paymentIntent: ChargebeeContracts2.Customers.Request.SubscriptionForItems.PaymentIntent? = nil,
        contractTerm: ChargebeeContracts2.Customers.Request.SubscriptionForItems.ContractTerm? = nil,
        billingOverride: ChargebeeContracts2.Customers.Request.SubscriptionForItems.BillingOverride? = nil,
        subscriptionItems: ChargebeeContracts2.Customers.Request.SubscriptionForItems.SubscriptionItems? = nil,
        discounts: ChargebeeContracts2.Customers.Request.SubscriptionForItems.Discounts? = nil,
        itemTiers: ChargebeeContracts2.Customers.Request.SubscriptionForItems.ItemTiers? = nil,
        additional: [String: String] = [:],
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts2.Customers.Reply.SubscriptionForItems {
        try await self.contract.customers.subscriptionForItems(
            customerId: self.customerId,
            ChargebeeContracts2.Customers.Request.SubscriptionForItemsHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts2.Customers.Request.SubscriptionForItems(
                id: id,
                businessEntityId: businessEntityId,
                brandId: brandId,
                trialEnd: trialEnd,
                billingCycles: billingCycles,
                mandatoryItemsToRemove: mandatoryItemsToRemove,
                netTermDays: netTermDays,
                startDate: startDate,
                autoCollection: autoCollection,
                termsToCharge: termsToCharge,
                billingAlignmentMode: billingAlignmentMode,
                offlinePaymentMethod: offlinePaymentMethod,
                poNumber: poNumber,
                couponIds: couponIds,
                paymentSourceId: paymentSourceId,
                overrideRelationship: overrideRelationship,
                invoiceNotes: invoiceNotes,
                invoiceDate: invoiceDate,
                metaData: metaData,
                invoiceImmediately: invoiceImmediately,
                replacePrimaryPaymentSource: replacePrimaryPaymentSource,
                freePeriod: freePeriod,
                freePeriodUnit: freePeriodUnit,
                contractTermBillingCycleOnRenewal: contractTermBillingCycleOnRenewal,
                createPendingInvoices: createPendingInvoices,
                autoCloseInvoices: autoCloseInvoices,
                firstInvoicePending: firstInvoicePending,
                trialEndAction: trialEndAction,
                paymentInitiator: paymentInitiator,
                shippingAddress: shippingAddress,
                statementDescriptor: statementDescriptor,
                paymentIntent: paymentIntent,
                contractTerm: contractTerm,
                billingOverride: billingOverride,
                subscriptionItems: subscriptionItems,
                discounts: discounts,
                itemTiers: itemTiers,
                additional: additional
            )
        )
    }

    public func relationships(
        parentId: String? = nil,
        paymentOwnerId: String? = nil,
        invoiceOwnerId: String? = nil,
        useDefaultHierarchySettings: Bool? = nil,
        parentAccountAccess: ChargebeeContracts2.Customers.Request.Relationships.ParentAccountAccess? = nil,
        childAccountAccess: ChargebeeContracts2.Customers.Request.Relationships.ChildAccountAccess? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts2.Customers.Reply.Relationships {
        try await self.contract.customers.relationships(
            customerId: self.customerId,
            ChargebeeContracts2.Customers.Request.RelationshipsHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts2.Customers.Request.Relationships(
                parentId: parentId,
                paymentOwnerId: paymentOwnerId,
                invoiceOwnerId: invoiceOwnerId,
                useDefaultHierarchySettings: useDefaultHierarchySettings,
                parentAccountAccess: parentAccountAccess,
                childAccountAccess: childAccountAccess
            )
        )
    }

    public func deleteRelationship(
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts2.Customers.Reply.DeleteRelationship {
        try await self.contract.customers.deleteRelationship(
            customerId: self.customerId,
            ChargebeeContracts2.Customers.Request.DeleteRelationshipHeaders(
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

    public func deleteContact(
        contact: ChargebeeContracts2.Customers.Request.DeleteContact.Contact? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts2.Customers.Reply.DeleteContact {
        try await self.contract.customers.deleteContact(
            customerId: self.customerId,
            ChargebeeContracts2.Customers.Request.DeleteContactHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts2.Customers.Request.DeleteContact(contact: contact)
        )
    }

    public func assignPaymentRole(
        paymentSourceId: String,
        role: ChargebeeContracts2.Customers.Request.AssignPaymentRole.Role,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts2.Customers.Reply.AssignPaymentRole {
        try await self.contract.customers.assignPaymentRole(
            customerId: self.customerId,
            ChargebeeContracts2.Customers.Request.AssignPaymentRoleHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts2.Customers.Request.AssignPaymentRole(paymentSourceId: paymentSourceId, role: role)
        )
    }

    public func updatePaymentMethod(
        paymentMethod: ChargebeeContracts2.Customers.Request.UpdatePaymentMethod.PaymentMethod? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts2.Customers.Reply.UpdatePaymentMethod {
        try await self.contract.customers.updatePaymentMethod(
            customerId: self.customerId,
            ChargebeeContracts2.Customers.Request.UpdatePaymentMethodHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts2.Customers.Request.UpdatePaymentMethod(paymentMethod: paymentMethod)
        )
    }

    public func clearPersonalData(
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts2.Customers.Reply.ClearPersonalData {
        try await self.contract.customers.clearPersonalData(
            customerId: self.customerId,
            ChargebeeContracts2.Customers.Request.ClearPersonalDataHeaders(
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

    public func recordExcessPayment(
        comment: String? = nil,
        transaction: ChargebeeContracts2.Customers.Request.RecordExcessPayment.Transaction? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts2.Customers.Reply.RecordExcessPayment {
        try await self.contract.customers.recordExcessPayment(
            customerId: self.customerId,
            ChargebeeContracts2.Customers.Request.RecordExcessPaymentHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts2.Customers.Request.RecordExcessPayment(comment: comment, transaction: transaction)
        )
    }

    public func sendPaymentRequest(
        prefer: String,
        chargebeeRequestId: String,
        chargebeeAsyncCallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts2.Customers.Reply.SendPaymentRequest {
        try await self.contract.customers.sendPaymentRequest(
            customerId: self.customerId,
            ChargebeeContracts2.Customers.Request.SendPaymentRequestHeaders(
                prefer: prefer,
                chargebeeRequestId: chargebeeRequestId,
                chargebeeAsyncCallbackUrl: chargebeeAsyncCallbackUrl,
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

    public func updateHierarchySettings(
        useDefaultHierarchySettings: Bool? = nil,
        parentAccountAccess: ChargebeeContracts2.Customers.Request.UpdateHierarchySettings.ParentAccountAccess? = nil,
        childAccountAccess: ChargebeeContracts2.Customers.Request.UpdateHierarchySettings.ChildAccountAccess? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts2.Customers.Reply.UpdateHierarchySettings {
        try await self.contract.customers.updateHierarchySettings(
            customerId: self.customerId,
            ChargebeeContracts2.Customers.Request.UpdateHierarchySettingsHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts2.Customers.Request.UpdateHierarchySettings(
                useDefaultHierarchySettings: useDefaultHierarchySettings,
                parentAccountAccess: parentAccountAccess,
                childAccountAccess: childAccountAccess
            )
        )
    }

    public func updateBillingInfo(
        vatNumber: String? = nil,
        vatNumberPrefix: String? = nil,
        entityIdentifierScheme: String? = nil,
        entityIdentifierStandard: String? = nil,
        registeredForGst: Bool? = nil,
        businessCustomerWithoutVatNumber: Bool? = nil,
        isEinvoiceEnabled: Bool? = nil,
        einvoicingMethod: ChargebeeContracts2.Customers.Request.UpdateBillingInfo.EinvoicingMethod? = nil,
        billingAddress: ChargebeeContracts2.Customers.Request.UpdateBillingInfo.BillingAddress? = nil,
        entityIdentifiers: ChargebeeContracts2.Customers.Request.UpdateBillingInfo.EntityIdentifiers? = nil,
        taxProvidersFields: ChargebeeContracts2.Customers.Request.UpdateBillingInfo.TaxProvidersFields? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts2.Customers.Reply.UpdateBillingInfo {
        try await self.contract.customers.updateBillingInfo(
            customerId: self.customerId,
            ChargebeeContracts2.Customers.Request.UpdateBillingInfoHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts2.Customers.Request.UpdateBillingInfo(
                vatNumber: vatNumber,
                vatNumberPrefix: vatNumberPrefix,
                entityIdentifierScheme: entityIdentifierScheme,
                entityIdentifierStandard: entityIdentifierStandard,
                registeredForGst: registeredForGst,
                businessCustomerWithoutVatNumber: businessCustomerWithoutVatNumber,
                isEinvoiceEnabled: isEinvoiceEnabled,
                einvoicingMethod: einvoicingMethod,
                billingAddress: billingAddress,
                entityIdentifiers: entityIdentifiers,
                taxProvidersFields: taxProvidersFields
            )
        )
    }

    public func delete(
        deletePaymentMethod: Bool? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts2.Customers.Reply.Delete {
        try await self.contract.customers.delete(
            customerId: self.customerId,
            ChargebeeContracts2.Customers.Request.DeleteHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts2.Customers.Request.Delete(deletePaymentMethod: deletePaymentMethod)
        )
    }

    public func get(
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts2.Customers.Reply.Get {
        try await self.contract.customers.get(
            customerId: self.customerId,
            ChargebeeContracts2.Customers.Request.GetHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            )
        )
    }

    public func update(
        firstName: String? = nil,
        lastName: String? = nil,
        email: Coder::Coder.Text<Email::Email.Address>? = nil,
        preferredCurrencyCode: String? = nil,
        phone: String? = nil,
        company: String? = nil,
        autoCollection: ChargebeeContracts2.Customers.Request.Update.AutoCollection? = nil,
        allowDirectDebit: Bool? = nil,
        netTermDays: Int32? = nil,
        taxability: ChargebeeContracts2.Customers.Request.Update.Taxability? = nil,
        exemptionDetails: Chargebee.Encoded<[JSON]>? = nil,
        customerType: ChargebeeContracts2.Customers.Request.Update.CustomerType? = nil,
        clientProfileId: String? = nil,
        taxjarExemptionCategory: ChargebeeContracts2.Customers.Request.Update.TaxjarExemptionCategory? = nil,
        locale: String? = nil,
        entityCode: ChargebeeContracts2.Customers.Request.Update.EntityCode? = nil,
        exemptNumber: String? = nil,
        offlinePaymentMethod: ChargebeeContracts2.Customers.Request.Update.OfflinePaymentMethod? = nil,
        invoiceNotes: String? = nil,
        autoCloseInvoices: Bool? = nil,
        metaData: Chargebee.Encoded<JSON>? = nil,
        fraudFlag: ChargebeeContracts2.Customers.Request.Update.FraudFlag? = nil,
        consolidatedInvoicing: Bool? = nil,
        taxProvidersFields: ChargebeeContracts2.Customers.Request.Update.TaxProvidersFields? = nil,
        additional: [String: String] = [:],
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts2.Customers.Reply.Update {
        try await self.contract.customers.update(
            customerId: self.customerId,
            ChargebeeContracts2.Customers.Request.UpdateHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts2.Customers.Request.Update(
                firstName: firstName,
                lastName: lastName,
                email: email,
                preferredCurrencyCode: preferredCurrencyCode,
                phone: phone,
                company: company,
                autoCollection: autoCollection,
                allowDirectDebit: allowDirectDebit,
                netTermDays: netTermDays,
                taxability: taxability,
                exemptionDetails: exemptionDetails,
                customerType: customerType,
                clientProfileId: clientProfileId,
                taxjarExemptionCategory: taxjarExemptionCategory,
                locale: locale,
                entityCode: entityCode,
                exemptNumber: exemptNumber,
                offlinePaymentMethod: offlinePaymentMethod,
                invoiceNotes: invoiceNotes,
                autoCloseInvoices: autoCloseInvoices,
                metaData: metaData,
                fraudFlag: fraudFlag,
                consolidatedInvoicing: consolidatedInvoicing,
                taxProvidersFields: taxProvidersFields,
                additional: additional
            )
        )
    }

    public func changeBillingDate(
        billingDate: Int32? = nil,
        billingMonth: Int32? = nil,
        billingDateMode: ChargebeeContracts2.Customers.Request.ChangeBillingDate.BillingDateMode? = nil,
        billingDayOfWeek: ChargebeeContracts2.Customers.Request.ChangeBillingDate.BillingDayOfWeek? = nil,
        billingDayOfWeekMode: ChargebeeContracts2.Customers.Request.ChangeBillingDate.BillingDayOfWeekMode? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts2.Customers.Reply.ChangeBillingDate {
        try await self.contract.customers.changeBillingDate(
            customerId: self.customerId,
            ChargebeeContracts2.Customers.Request.ChangeBillingDateHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts2.Customers.Request.ChangeBillingDate(
                billingDate: billingDate,
                billingMonth: billingMonth,
                billingDateMode: billingDateMode,
                billingDayOfWeek: billingDayOfWeek,
                billingDayOfWeekMode: billingDayOfWeekMode
            )
        )
    }

    public func addContact(
        contact: ChargebeeContracts2.Customers.Request.AddContact.Contact? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts2.Customers.Reply.AddContact {
        try await self.contract.customers.addContact(
            customerId: self.customerId,
            ChargebeeContracts2.Customers.Request.AddContactHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts2.Customers.Request.AddContact(contact: contact)
        )
    }

    public func collectPayment(
        amount: Int64? = nil,
        paymentSourceId: String? = nil,
        tokenId: String? = nil,
        replacePrimaryPaymentSource: Bool? = nil,
        retainPaymentSource: Bool? = nil,
        paymentInitiator: ChargebeeContracts2.Customers.Request.CollectPayment.PaymentInitiator? = nil,
        paymentMethod: ChargebeeContracts2.Customers.Request.CollectPayment.PaymentMethod? = nil,
        card: ChargebeeContracts2.Customers.Request.CollectPayment.Card? = nil,
        paymentIntent: ChargebeeContracts2.Customers.Request.CollectPayment.PaymentIntent? = nil,
        invoiceAllocations: ChargebeeContracts2.Customers.Request.CollectPayment.InvoiceAllocations? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts2.Customers.Reply.CollectPayment {
        try await self.contract.customers.collectPayment(
            customerId: self.customerId,
            ChargebeeContracts2.Customers.Request.CollectPaymentHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts2.Customers.Request.CollectPayment(
                amount: amount,
                paymentSourceId: paymentSourceId,
                tokenId: tokenId,
                replacePrimaryPaymentSource: replacePrimaryPaymentSource,
                retainPaymentSource: retainPaymentSource,
                paymentInitiator: paymentInitiator,
                paymentMethod: paymentMethod,
                card: card,
                paymentIntent: paymentIntent,
                invoiceAllocations: invoiceAllocations
            )
        )
    }

    public func updateContact(
        contact: ChargebeeContracts2.Customers.Request.UpdateContact.Contact? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts2.Customers.Reply.UpdateContact {
        try await self.contract.customers.updateContact(
            customerId: self.customerId,
            ChargebeeContracts2.Customers.Request.UpdateContactHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts2.Customers.Request.UpdateContact(contact: contact)
        )
    }

    public func copyCard(
        gatewayAccountId: String,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts2.Customers.Reply.CopyCard {
        try await self.contract.customers.copyCard(
            customerId: self.customerId,
            ChargebeeContracts2.Customers.Request.CopyCardHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts2.Customers.Request.CopyCard(gatewayAccountId: gatewayAccountId)
        )
    }

    public func switchGateway(
        gatewayAccountId: String,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts2.Customers.Reply.SwitchGateway {
        try await self.contract.customers.switchGateway(
            customerId: self.customerId,
            ChargebeeContracts2.Customers.Request.SwitchGatewayHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts2.Customers.Request.SwitchGateway(gatewayAccountId: gatewayAccountId)
        )
    }

    public func deleteCard(
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts2.Customers.Reply.DeleteCard {
        try await self.contract.customers.deleteCard(
            customerId: self.customerId,
            ChargebeeContracts2.Customers.Request.DeleteCardHeaders(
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

    public func creditCard(
        number: String,
        expiryMonth: Int32,
        expiryYear: Int32,
        gatewayAccountId: String? = nil,
        tmpToken: String? = nil,
        firstName: String? = nil,
        lastName: String? = nil,
        cvv: String? = nil,
        preferredScheme: ChargebeeContracts2.Customers.Request.CreditCard.PreferredScheme? = nil,
        billingAddr1: String? = nil,
        billingAddr2: String? = nil,
        billingCity: String? = nil,
        billingStateCode: String? = nil,
        billingState: String? = nil,
        billingZip: String? = nil,
        billingCountry: String? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts2.Customers.Reply.CreditCard {
        try await self.contract.customers.creditCard(
            customerId: self.customerId,
            ChargebeeContracts2.Customers.Request.CreditCardHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts2.Customers.Request.CreditCard(
                number: number,
                expiryMonth: expiryMonth,
                expiryYear: expiryYear,
                gatewayAccountId: gatewayAccountId,
                tmpToken: tmpToken,
                firstName: firstName,
                lastName: lastName,
                cvv: cvv,
                preferredScheme: preferredScheme,
                billingAddr1: billingAddr1,
                billingAddr2: billingAddr2,
                billingCity: billingCity,
                billingStateCode: billingStateCode,
                billingState: billingState,
                billingZip: billingZip,
                billingCountry: billingCountry
            )
        )
    }

    public func createSubscriptionForItemsEstimate(
        useExistingBalances: Bool? = nil,
        invoiceImmediately: Bool? = nil,
        billingCycles: Int32? = nil,
        mandatoryItemsToRemove: [String]? = nil,
        termsToCharge: Int32? = nil,
        billingAlignmentMode: ChargebeeContracts2.Customers.Request.CreateSubscriptionForItemsEstimate.BillingAlignmentMode? = nil,
        invoiceDate: Int64? = nil,
        couponIds: [String]? = nil,
        subscription: ChargebeeContracts2.Customers.Request.CreateSubscriptionForItemsEstimate.Subscription? = nil,
        shippingAddress: ChargebeeContracts2.Customers.Request.CreateSubscriptionForItemsEstimate.ShippingAddress? = nil,
        billingAddress: ChargebeeContracts2.Customers.Request.CreateSubscriptionForItemsEstimate.BillingAddress? = nil,
        contractTerm: ChargebeeContracts2.Customers.Request.CreateSubscriptionForItemsEstimate.ContractTerm? = nil,
        billingOverride: ChargebeeContracts2.Customers.Request.CreateSubscriptionForItemsEstimate.BillingOverride? = nil,
        subscriptionItems: ChargebeeContracts2.Customers.Request.CreateSubscriptionForItemsEstimate.SubscriptionItems? = nil,
        discounts: ChargebeeContracts2.Customers.Request.CreateSubscriptionForItemsEstimate.Discounts? = nil,
        itemTiers: ChargebeeContracts2.Customers.Request.CreateSubscriptionForItemsEstimate.ItemTiers? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts2.Customers.Reply.CreateSubscriptionForItemsEstimate {
        try await self.contract.customers.createSubscriptionForItemsEstimate(
            customerId: self.customerId,
            ChargebeeContracts2.Customers.Request.CreateSubscriptionForItemsEstimateHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts2.Customers.Request.CreateSubscriptionForItemsEstimate(
                useExistingBalances: useExistingBalances,
                invoiceImmediately: invoiceImmediately,
                billingCycles: billingCycles,
                mandatoryItemsToRemove: mandatoryItemsToRemove,
                termsToCharge: termsToCharge,
                billingAlignmentMode: billingAlignmentMode,
                invoiceDate: invoiceDate,
                couponIds: couponIds,
                subscription: subscription,
                shippingAddress: shippingAddress,
                billingAddress: billingAddress,
                contractTerm: contractTerm,
                billingOverride: billingOverride,
                subscriptionItems: subscriptionItems,
                discounts: discounts,
                itemTiers: itemTiers
            )
        )
    }

    public func createSubscriptionQuoteForItems(
        name: String? = nil,
        notes: String? = nil,
        expiresAt: Int64? = nil,
        billingCycles: Int32? = nil,
        mandatoryItemsToRemove: [String]? = nil,
        termsToCharge: Int32? = nil,
        billingAlignmentMode: ChargebeeContracts2.Customers.Request.CreateSubscriptionQuoteForItems.BillingAlignmentMode? = nil,
        couponIds: [String]? = nil,
        billingStartOption: ChargebeeContracts2.Customers.Request.CreateSubscriptionQuoteForItems.BillingStartOption? = nil,
        netTermDays: Int32? = nil,
        subscription: ChargebeeContracts2.Customers.Request.CreateSubscriptionQuoteForItems.Subscription? = nil,
        shippingAddress: ChargebeeContracts2.Customers.Request.CreateSubscriptionQuoteForItems.ShippingAddress? = nil,
        contractTerm: ChargebeeContracts2.Customers.Request.CreateSubscriptionQuoteForItems.ContractTerm? = nil,
        billingAddress: ChargebeeContracts2.Customers.Request.CreateSubscriptionQuoteForItems.BillingAddress? = nil,
        subscriptionItems: ChargebeeContracts2.Customers.Request.CreateSubscriptionQuoteForItems.SubscriptionItems? = nil,
        discounts: ChargebeeContracts2.Customers.Request.CreateSubscriptionQuoteForItems.Discounts? = nil,
        itemTiers: ChargebeeContracts2.Customers.Request.CreateSubscriptionQuoteForItems.ItemTiers? = nil,
        coupons: ChargebeeContracts2.Customers.Request.CreateSubscriptionQuoteForItems.Coupons? = nil,
        entitlementOverrides: ChargebeeContracts2.Customers.Request.CreateSubscriptionQuoteForItems.EntitlementOverrides? = nil,
        additional: [String: String] = [:],
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts2.Customers.Reply.CreateSubscriptionQuoteForItems {
        try await self.contract.customers.createSubscriptionQuoteForItems(
            customerId: self.customerId,
            ChargebeeContracts2.Customers.Request.CreateSubscriptionQuoteForItemsHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts2.Customers.Request.CreateSubscriptionQuoteForItems(
                name: name,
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
}
