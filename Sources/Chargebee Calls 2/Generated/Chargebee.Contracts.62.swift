public import Chargebee_Calls_1
public import Chargebee_Contracts_1
public import Coder
public import Email

extension Chargebee.Path.Subscription {
    public struct UsageSummary: Sendable {
        package let contract: ChargebeeContracts.API
        package let subscriptionId: String
    }
}

extension Chargebee.Path.Subscription {
    public var usageSummary: Chargebee.Path.Subscription.UsageSummary { .init(contract: contract, subscriptionId: subscriptionId) }
}

extension Chargebee.Path.Subscription.UsageSummary {
    public func list(
        featureId: String,
        limit: Int32? = nil,
        offset: String? = nil,
        windowSize: ChargebeeContracts1.Subscriptions.UsageSummary.Request.ListQuery.WindowSize? = nil,
        timeframeStart: Int64? = nil,
        timeframeEnd: Int64? = nil,
        groupBy: [String]? = nil,
        attributes: ChargebeeContracts1.Subscriptions.UsageSummary.Request.ListQuery.Attributes? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts1.Subscriptions.UsageSummary.Reply.List {
        try await self.contract.subscriptions.usageSummary.list(
            subscriptionId: self.subscriptionId,
            ChargebeeContracts1.Subscriptions.UsageSummary.Request.ListQuery(
                featureId: featureId,
                limit: limit,
                offset: offset,
                windowSize: windowSize,
                timeframeStart: timeframeStart,
                timeframeEnd: timeframeEnd,
                groupBy: groupBy,
                attributes: attributes
            ),
            ChargebeeContracts1.Subscriptions.UsageSummary.Request.ListHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            )
        )
    }
}
