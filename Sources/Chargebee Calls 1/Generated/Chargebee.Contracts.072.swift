public import Chargebee_Contracts_5
public import Coder
public import Email

extension Chargebee.Path {
    public struct CouponCodes: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var couponCodes: Chargebee.Path.CouponCodes { .init(contract: contract) }
}

extension Chargebee.Path.CouponCodes {
    public func list(
        limit: Int32? = nil,
        offset: String? = nil,
        code: ChargebeeContracts5.CouponCodes.Request.ListQuery.Code? = nil,
        couponId: ChargebeeContracts5.CouponCodes.Request.ListQuery.CouponId? = nil,
        couponSetName: ChargebeeContracts5.CouponCodes.Request.ListQuery.CouponSetName? = nil,
        status: ChargebeeContracts5.CouponCodes.Request.ListQuery.Status? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts5.CouponCodes.Reply.List {
        try await self.contract.couponCodes.list(
            ChargebeeContracts5.CouponCodes.Request.ListQuery(limit: limit, offset: offset, code: code, couponId: couponId, couponSetName: couponSetName, status: status),
            ChargebeeContracts5.CouponCodes.Request.ListHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            )
        )
    }
}
