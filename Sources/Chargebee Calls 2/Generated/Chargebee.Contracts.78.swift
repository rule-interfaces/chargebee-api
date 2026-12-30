public import Chargebee_Calls_1
public import Chargebee_Contracts_2
public import Coder
public import Email

extension Chargebee.Path {
    public struct VaultedPaymentMethod: Sendable {
        package let contract: ChargebeeContracts.API
        package let vaultedPaymentMethodId: String
    }
}

extension Chargebee.Path {
    public func vaultedPaymentMethod(_ vaultedPaymentMethodId: String) -> Chargebee.Path.VaultedPaymentMethod { .init(contract: contract, vaultedPaymentMethodId: vaultedPaymentMethodId) }
}

extension Chargebee.Path.VaultedPaymentMethod {
    public func get(
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts2.VaultedPaymentMethods.Reply.Get {
        try await self.contract.vaultedPaymentMethods.get(
            vaultedPaymentMethodId: self.vaultedPaymentMethodId,
            ChargebeeContracts2.VaultedPaymentMethods.Request.GetHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            )
        )
    }
}
