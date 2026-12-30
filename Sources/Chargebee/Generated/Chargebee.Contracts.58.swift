public import Chargebee_Calls_1
public import Chargebee_Contracts_7
public import Coder
public import Email

extension Chargebee.Path {
    public struct RecordedPurchase: Sendable {
        package let contract: ChargebeeContracts.API
        package let recordedPurchaseId: String
    }
}

extension Chargebee.Path {
    public func recordedPurchase(_ recordedPurchaseId: String) -> Chargebee.Path.RecordedPurchase { .init(contract: contract, recordedPurchaseId: recordedPurchaseId) }
}

extension Chargebee.Path.RecordedPurchase {
    public func get(
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts7.RecordedPurchases.Reply.Get {
        try await self.contract.recordedPurchases.get(
            recordedPurchaseId: self.recordedPurchaseId,
            ChargebeeContracts7.RecordedPurchases.Request.GetHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            )
        )
    }
}
