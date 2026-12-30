public import Chargebee_Contracts_2
public import Coder
public import Email
public import JSON

extension Chargebee.Path {
    public struct Customers: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var customers: Chargebee.Path.Customers { .init(contract: contract) }
}

extension Chargebee.Path.Customers {
    public func list(
        limit: Int32? = nil,
        offset: String? = nil,
        includeDeleted: Bool? = nil,
        id: ChargebeeContracts2.Customers.Request.ListQuery.Id? = nil,
        firstName: ChargebeeContracts2.Customers.Request.ListQuery.FirstName? = nil,
        lastName: ChargebeeContracts2.Customers.Request.ListQuery.LastName? = nil,
        email: ChargebeeContracts2.Customers.Request.ListQuery.Email? = nil,
        company: ChargebeeContracts2.Customers.Request.ListQuery.Company? = nil,
        phone: ChargebeeContracts2.Customers.Request.ListQuery.Phone? = nil,
        autoCollection: ChargebeeContracts2.Customers.Request.ListQuery.AutoCollection? = nil,
        taxability: ChargebeeContracts2.Customers.Request.ListQuery.Taxability? = nil,
        createdAt: ChargebeeContracts2.Customers.Request.ListQuery.CreatedAt? = nil,
        updatedAt: ChargebeeContracts2.Customers.Request.ListQuery.UpdatedAt? = nil,
        offlinePaymentMethod: ChargebeeContracts2.Customers.Request.ListQuery.OfflinePaymentMethod? = nil,
        autoCloseInvoices: ChargebeeContracts2.Customers.Request.ListQuery.AutoCloseInvoices? = nil,
        channel: ChargebeeContracts2.Customers.Request.ListQuery.Channel? = nil,
        businessEntityId: ChargebeeContracts2.Customers.Request.ListQuery.BusinessEntityId? = nil,
        sortBy: ChargebeeContracts2.Customers.Request.ListQuery.SortBy? = nil,
        relationship: ChargebeeContracts2.Customers.Request.ListQuery.Relationship? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts2.Customers.Reply.List {
        try await self.contract.customers.list(
            ChargebeeContracts2.Customers.Request.ListQuery(
                limit: limit,
                offset: offset,
                includeDeleted: includeDeleted,
                id: id,
                firstName: firstName,
                lastName: lastName,
                email: email,
                company: company,
                phone: phone,
                autoCollection: autoCollection,
                taxability: taxability,
                createdAt: createdAt,
                updatedAt: updatedAt,
                offlinePaymentMethod: offlinePaymentMethod,
                autoCloseInvoices: autoCloseInvoices,
                channel: channel,
                businessEntityId: businessEntityId,
                sortBy: sortBy,
                relationship: relationship
            ),
            ChargebeeContracts2.Customers.Request.ListHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            )
        )
    }

    public func create(
        id: String? = nil,
        firstName: String? = nil,
        lastName: String? = nil,
        email: Coder::Coder.Text<Email::Email.Address>? = nil,
        preferredCurrencyCode: String? = nil,
        phone: String? = nil,
        company: String? = nil,
        autoCollection: ChargebeeContracts2.Customers.Request.Create.AutoCollection? = nil,
        netTermDays: Int32? = nil,
        allowDirectDebit: Bool? = nil,
        vatNumber: String? = nil,
        vatNumberPrefix: String? = nil,
        entityIdentifierScheme: String? = nil,
        entityIdentifierStandard: String? = nil,
        registeredForGst: Bool? = nil,
        isEinvoiceEnabled: Bool? = nil,
        einvoicingMethod: ChargebeeContracts2.Customers.Request.Create.EinvoicingMethod? = nil,
        taxability: ChargebeeContracts2.Customers.Request.Create.Taxability? = nil,
        exemptionDetails: Chargebee.Encoded<[JSON]>? = nil,
        customerType: ChargebeeContracts2.Customers.Request.Create.CustomerType? = nil,
        clientProfileId: String? = nil,
        taxjarExemptionCategory: ChargebeeContracts2.Customers.Request.Create.TaxjarExemptionCategory? = nil,
        businessCustomerWithoutVatNumber: Bool? = nil,
        locale: String? = nil,
        entityCode: ChargebeeContracts2.Customers.Request.Create.EntityCode? = nil,
        exemptNumber: String? = nil,
        metaData: Chargebee.Encoded<JSON>? = nil,
        offlinePaymentMethod: ChargebeeContracts2.Customers.Request.Create.OfflinePaymentMethod? = nil,
        autoCloseInvoices: Bool? = nil,
        consolidatedInvoicing: Bool? = nil,
        tokenId: String? = nil,
        businessEntityId: String? = nil,
        brandId: String? = nil,
        invoiceNotes: String? = nil,
        card: ChargebeeContracts2.Customers.Request.Create.Card? = nil,
        bankAccount: ChargebeeContracts2.Customers.Request.Create.BankAccount? = nil,
        paymentMethod: ChargebeeContracts2.Customers.Request.Create.PaymentMethod? = nil,
        paymentIntent: ChargebeeContracts2.Customers.Request.Create.PaymentIntent? = nil,
        billingAddress: ChargebeeContracts2.Customers.Request.Create.BillingAddress? = nil,
        entityIdentifiers: ChargebeeContracts2.Customers.Request.Create.EntityIdentifiers? = nil,
        taxProvidersFields: ChargebeeContracts2.Customers.Request.Create.TaxProvidersFields? = nil,
        additional: [String: String] = [:],
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts2.Customers.Reply.Create {
        try await self.contract.customers.create(
            ChargebeeContracts2.Customers.Request.CreateHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts2.Customers.Request.Create(
                id: id,
                firstName: firstName,
                lastName: lastName,
                email: email,
                preferredCurrencyCode: preferredCurrencyCode,
                phone: phone,
                company: company,
                autoCollection: autoCollection,
                netTermDays: netTermDays,
                allowDirectDebit: allowDirectDebit,
                vatNumber: vatNumber,
                vatNumberPrefix: vatNumberPrefix,
                entityIdentifierScheme: entityIdentifierScheme,
                entityIdentifierStandard: entityIdentifierStandard,
                registeredForGst: registeredForGst,
                isEinvoiceEnabled: isEinvoiceEnabled,
                einvoicingMethod: einvoicingMethod,
                taxability: taxability,
                exemptionDetails: exemptionDetails,
                customerType: customerType,
                clientProfileId: clientProfileId,
                taxjarExemptionCategory: taxjarExemptionCategory,
                businessCustomerWithoutVatNumber: businessCustomerWithoutVatNumber,
                locale: locale,
                entityCode: entityCode,
                exemptNumber: exemptNumber,
                metaData: metaData,
                offlinePaymentMethod: offlinePaymentMethod,
                autoCloseInvoices: autoCloseInvoices,
                consolidatedInvoicing: consolidatedInvoicing,
                tokenId: tokenId,
                businessEntityId: businessEntityId,
                brandId: brandId,
                invoiceNotes: invoiceNotes,
                card: card,
                bankAccount: bankAccount,
                paymentMethod: paymentMethod,
                paymentIntent: paymentIntent,
                billingAddress: billingAddress,
                entityIdentifiers: entityIdentifiers,
                taxProvidersFields: taxProvidersFields,
                additional: additional
            )
        )
    }
}
