public import Chargebee_Calls_1
public import Chargebee_Contracts_5
public import Coder
public import Email

extension Chargebee.Path {
    public struct CouponCode: Sendable {
        package let contract: ChargebeeContracts.API
        package let couponCodeCode: String
    }
}

extension Chargebee.Path {
    public func couponCode(_ couponCodeCode: String) -> Chargebee.Path.CouponCode { .init(contract: contract, couponCodeCode: couponCodeCode) }
}

extension Chargebee.Path.CouponCode {
    public func get(
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts5.CouponCodes.Reply.Get {
        try await self.contract.couponCodes.get(
            couponCodeCode: self.couponCodeCode,
            ChargebeeContracts5.CouponCodes.Request.GetHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            )
        )
    }

    public func archive(
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts5.CouponCodes.Reply.Archive {
        try await self.contract.couponCodes.archive(
            couponCodeCode: self.couponCodeCode,
            ChargebeeContracts5.CouponCodes.Request.ArchiveHeaders(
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
