public import Chargebee_Contracts_5
public import Chargebee_Types
public import Coder
public import Email

extension Chargebee.Path {
    public struct CouponSet: Sendable {
        package let contract: ChargebeeContracts.API
        package let couponSetId: String
    }
}

extension Chargebee.Path {
    public func couponSet(_ couponSetId: String) -> Chargebee.Path.CouponSet { .init(contract: contract, couponSetId: couponSetId) }
}

extension Chargebee.Path.CouponSet {
    public func update(
        _ headers: ChargebeeContracts5.CouponSets.Request.UpdateHeaders,
        _ request: ChargebeeContracts5.CouponSets.Request.Update
    ) async throws(Chargebee.Failure) -> ChargebeeContracts5.CouponSets.Reply.Update {
        try await self.contract.couponSets.update(couponSetId: self.couponSetId, headers, request)
    }

    public func get(
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts5.CouponSets.Reply.Get {
        try await self.contract.couponSets.get(
            couponSetId: self.couponSetId,
            ChargebeeContracts5.CouponSets.Request.GetHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            )
        )
    }

    public func addCouponCodes(
        _ headers: ChargebeeContracts5.CouponSets.Request.AddCouponCodesHeaders,
        _ request: ChargebeeContracts5.CouponSets.Request.AddCouponCodes
    ) async throws(Chargebee.Failure) -> ChargebeeContracts5.CouponSets.Reply.AddCouponCodes {
        try await self.contract.couponSets.addCouponCodes(couponSetId: self.couponSetId, headers, request)
    }

    public func deleteUnusedCouponCodes(
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts5.CouponSets.Reply.DeleteUnusedCouponCodes {
        try await self.contract.couponSets.deleteUnusedCouponCodes(
            couponSetId: self.couponSetId,
            ChargebeeContracts5.CouponSets.Request.DeleteUnusedCouponCodesHeaders(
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

    public func delete(
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts5.CouponSets.Reply.Delete {
        try await self.contract.couponSets.delete(
            couponSetId: self.couponSetId,
            ChargebeeContracts5.CouponSets.Request.DeleteHeaders(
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
