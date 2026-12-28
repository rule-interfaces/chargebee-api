public import Chargebee_Contracts_4
public import Chargebee_Types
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
        _ headers: ChargebeeContracts4.Quotes.Request.UpdateStatusHeaders,
        _ request: ChargebeeContracts4.Quotes.Request.UpdateStatus
    ) async throws(Chargebee.Failure) -> ChargebeeContracts4.Quotes.Reply.UpdateStatus {
        try await self.contract.quotes.updateStatus(quoteId: self.quoteId, headers, request)
    }

    public func extendExpiryDate(
        _ headers: ChargebeeContracts4.Quotes.Request.ExtendExpiryDateHeaders,
        _ request: ChargebeeContracts4.Quotes.Request.ExtendExpiryDate
    ) async throws(Chargebee.Failure) -> ChargebeeContracts4.Quotes.Reply.ExtendExpiryDate {
        try await self.contract.quotes.extendExpiryDate(quoteId: self.quoteId, headers, request)
    }

    public func editUpdateSubscriptionQuoteForItems(
        _ headers: ChargebeeContracts4.Quotes.Request.EditUpdateSubscriptionQuoteForItemsHeaders,
        _ request: ChargebeeContracts4.Quotes.Request.EditUpdateSubscriptionQuoteForItems
    ) async throws(Chargebee.Failure) -> ChargebeeContracts4.Quotes.Reply.EditUpdateSubscriptionQuoteForItems {
        try await self.contract.quotes.editUpdateSubscriptionQuoteForItems(quoteId: self.quoteId, headers, request)
    }

    public func convert(
        _ headers: ChargebeeContracts4.Quotes.Request.ConvertHeaders,
        _ request: ChargebeeContracts4.Quotes.Request.Convert
    ) async throws(Chargebee.Failure) -> ChargebeeContracts4.Quotes.Reply.Convert {
        try await self.contract.quotes.convert(quoteId: self.quoteId, headers, request)
    }

    public func delete(
        _ headers: ChargebeeContracts4.Quotes.Request.DeleteHeaders,
        _ request: ChargebeeContracts4.Quotes.Request.Delete
    ) async throws(Chargebee.Failure) -> ChargebeeContracts4.Quotes.Reply.Delete {
        try await self.contract.quotes.delete(quoteId: self.quoteId, headers, request)
    }

    public func editCreateSubscriptionQuoteForItems(
        _ headers: ChargebeeContracts4.Quotes.Request.EditCreateSubscriptionQuoteForItemsHeaders,
        _ request: ChargebeeContracts4.Quotes.Request.EditCreateSubscriptionQuoteForItems
    ) async throws(Chargebee.Failure) -> ChargebeeContracts4.Quotes.Reply.EditCreateSubscriptionQuoteForItems {
        try await self.contract.quotes.editCreateSubscriptionQuoteForItems(quoteId: self.quoteId, headers, request)
    }

    public func editForChargeItemsAndCharges(
        _ headers: ChargebeeContracts4.Quotes.Request.EditForChargeItemsAndChargesHeaders,
        _ request: ChargebeeContracts4.Quotes.Request.EditForChargeItemsAndCharges
    ) async throws(Chargebee.Failure) -> ChargebeeContracts4.Quotes.Reply.EditForChargeItemsAndCharges {
        try await self.contract.quotes.editForChargeItemsAndCharges(quoteId: self.quoteId, headers, request)
    }

    public func pdf(
        _ headers: ChargebeeContracts4.Quotes.Request.PdfHeaders,
        _ request: ChargebeeContracts4.Quotes.Request.Pdf
    ) async throws(Chargebee.Failure) -> ChargebeeContracts4.Quotes.Reply.Pdf {
        try await self.contract.quotes.pdf(quoteId: self.quoteId, headers, request)
    }
}
