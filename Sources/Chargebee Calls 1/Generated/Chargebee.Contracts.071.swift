public import Chargebee_Contracts_5
public import Coder
public import Email
public import JSON

extension Chargebee.Path {
    public struct CouponSets: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var couponSets: Chargebee.Path.CouponSets { .init(contract: contract) }
}

extension Chargebee.Path.CouponSets {
    public func list(
        limit: Int32? = nil,
        offset: String? = nil,
        id: ChargebeeContracts5.CouponSets.Request.ListQuery.Id? = nil,
        name: ChargebeeContracts5.CouponSets.Request.ListQuery.Name? = nil,
        couponId: ChargebeeContracts5.CouponSets.Request.ListQuery.CouponId? = nil,
        totalCount: ChargebeeContracts5.CouponSets.Request.ListQuery.TotalCount? = nil,
        redeemedCount: ChargebeeContracts5.CouponSets.Request.ListQuery.RedeemedCount? = nil,
        archivedCount: ChargebeeContracts5.CouponSets.Request.ListQuery.ArchivedCount? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts5.CouponSets.Reply.List {
        try await self.contract.couponSets.list(
            ChargebeeContracts5.CouponSets.Request.ListQuery(
                limit: limit,
                offset: offset,
                id: id,
                name: name,
                couponId: couponId,
                totalCount: totalCount,
                redeemedCount: redeemedCount,
                archivedCount: archivedCount
            ),
            ChargebeeContracts5.CouponSets.Request.ListHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            )
        )
    }

    public func create(
        couponId: String,
        name: String,
        id: String,
        metaData: Chargebee.Encoded<JSON>? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts5.CouponSets.Reply.Create {
        try await self.contract.couponSets.create(
            ChargebeeContracts5.CouponSets.Request.CreateHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts5.CouponSets.Request.Create(couponId: couponId, name: name, id: id, metaData: metaData)
        )
    }
}
