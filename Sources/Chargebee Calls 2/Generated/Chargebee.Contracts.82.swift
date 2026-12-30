public import Chargebee_Calls_1
public import Chargebee_Contracts_3
public import Coder
public import Email

extension Chargebee.Path {
    public struct GatewayRequestLog: Sendable {
        package let contract: ChargebeeContracts.API
        package let gatewayRequestLogLogId: String
    }
}

extension Chargebee.Path {
    public func gatewayRequestLog(_ gatewayRequestLogLogId: String) -> Chargebee.Path.GatewayRequestLog { .init(contract: contract, gatewayRequestLogLogId: gatewayRequestLogLogId) }
}

extension Chargebee.Path.GatewayRequestLog {
    public func get(
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts3.GatewayRequestLogs.Reply.Get {
        try await self.contract.gatewayRequestLogs.get(
            gatewayRequestLogLogId: self.gatewayRequestLogLogId,
            ChargebeeContracts3.GatewayRequestLogs.Request.GetHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            )
        )
    }
}
