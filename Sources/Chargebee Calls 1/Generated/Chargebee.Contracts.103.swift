public import Chargebee_Contracts_6
public import Coder
public import Email
public import IETF_RFC_3339

extension Chargebee.Path.FullExports {
    public struct Status: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path.FullExports {
    public var status: Chargebee.Path.FullExports.Status { .init(contract: contract) }
}

extension Chargebee.Path.FullExports.Status {
    public func get(
        table: String,
        date: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts6.FullExports.Status.Reply.Get {
        try await self.contract.fullExports.status.get(
            ChargebeeContracts6.FullExports.Status.Request.GetQuery(table: table, date: date),
            ChargebeeContracts6.FullExports.Status.Request.GetHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            )
        )
    }
}
