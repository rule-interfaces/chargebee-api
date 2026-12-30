public import Chargebee_Contracts_5
public import Coder
public import Email

extension Chargebee.Path {
    public struct Coupons: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var coupons: Chargebee.Path.Coupons { .init(contract: contract) }
}

extension Chargebee.Path.Coupons {
    public func list(
        limit: Int32? = nil,
        offset: String? = nil,
        id: ChargebeeContracts5.Coupons.Request.ListQuery.Id? = nil,
        name: ChargebeeContracts5.Coupons.Request.ListQuery.Name? = nil,
        discountType: ChargebeeContracts5.Coupons.Request.ListQuery.DiscountType? = nil,
        durationType: ChargebeeContracts5.Coupons.Request.ListQuery.DurationType? = nil,
        status: ChargebeeContracts5.Coupons.Request.ListQuery.Status? = nil,
        applyOn: ChargebeeContracts5.Coupons.Request.ListQuery.ApplyOn? = nil,
        createdAt: ChargebeeContracts5.Coupons.Request.ListQuery.CreatedAt? = nil,
        updatedAt: ChargebeeContracts5.Coupons.Request.ListQuery.UpdatedAt? = nil,
        sortBy: ChargebeeContracts5.Coupons.Request.ListQuery.SortBy? = nil,
        currencyCode: ChargebeeContracts5.Coupons.Request.ListQuery.CurrencyCode? = nil,
        applicableItemPriceIds: ChargebeeContracts5.Coupons.Request.ListQuery.ApplicableItemPriceIds? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts5.Coupons.Reply.List {
        try await self.contract.coupons.list(
            ChargebeeContracts5.Coupons.Request.ListQuery(
                limit: limit,
                offset: offset,
                id: id,
                name: name,
                discountType: discountType,
                durationType: durationType,
                status: status,
                applyOn: applyOn,
                createdAt: createdAt,
                updatedAt: updatedAt,
                sortBy: sortBy,
                currencyCode: currencyCode,
                applicableItemPriceIds: applicableItemPriceIds
            ),
            ChargebeeContracts5.Coupons.Request.ListHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            )
        )
    }
}
