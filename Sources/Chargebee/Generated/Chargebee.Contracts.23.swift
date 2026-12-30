public import Chargebee_Calls_1
public import Chargebee_Contracts_5
public import Coder
public import Email

extension Chargebee.Path {
    public struct Export: Sendable {
        package let contract: ChargebeeContracts.API
        package let exportId: String
    }
}

extension Chargebee.Path {
    public func export(_ exportId: String) -> Chargebee.Path.Export { .init(contract: contract, exportId: exportId) }
}

extension Chargebee.Path.Export {
    public func get(
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts5.Exports.Reply.Get {
        try await self.contract.exports.get(
            exportId: self.exportId,
            ChargebeeContracts5.Exports.Request.GetHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            )
        )
    }
}
