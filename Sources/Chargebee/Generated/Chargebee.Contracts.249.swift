public import Chargebee_Contracts_7
public import Chargebee_Types
public import Coder
public import Email

extension Chargebee.Path {
    public struct Currency: Sendable {
        package let contract: ChargebeeContracts.API
        package let siteCurrencyId: String
    }
}

extension Chargebee.Path {
    public func currency(_ siteCurrencyId: String) -> Chargebee.Path.Currency { .init(contract: contract, siteCurrencyId: siteCurrencyId) }
}

extension Chargebee.Path.Currency {
    public func addSchedule(
        _ headers: ChargebeeContracts7.Currencies.Request.AddScheduleHeaders,
        _ request: ChargebeeContracts7.Currencies.Request.AddSchedule
    ) async throws(Chargebee.Failure) -> ChargebeeContracts7.Currencies.Reply.AddSchedule {
        try await self.contract.currencies.addSchedule(siteCurrencyId: self.siteCurrencyId, headers, request)
    }

    public func get(
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts7.Currencies.Reply.Get {
        try await self.contract.currencies.get(
            siteCurrencyId: self.siteCurrencyId,
            ChargebeeContracts7.Currencies.Request.GetHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            )
        )
    }

    public func update(
        _ headers: ChargebeeContracts7.Currencies.Request.UpdateHeaders,
        _ request: ChargebeeContracts7.Currencies.Request.Update
    ) async throws(Chargebee.Failure) -> ChargebeeContracts7.Currencies.Reply.Update {
        try await self.contract.currencies.update(siteCurrencyId: self.siteCurrencyId, headers, request)
    }

    public func removeSchedule(
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts7.Currencies.Reply.RemoveSchedule {
        try await self.contract.currencies.removeSchedule(
            siteCurrencyId: self.siteCurrencyId,
            ChargebeeContracts7.Currencies.Request.RemoveScheduleHeaders(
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
}
