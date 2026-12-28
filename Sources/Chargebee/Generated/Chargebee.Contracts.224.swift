public import Chargebee_Contracts_5
public import Chargebee_Types
public import Coder
public import Email

extension Chargebee.Path {
    public struct TimeMachine: Sendable {
        package let contract: ChargebeeContracts.API
        package let timeMachineName: String
    }
}

extension Chargebee.Path {
    public func timeMachine(_ timeMachineName: String) -> Chargebee.Path.TimeMachine { .init(contract: contract, timeMachineName: timeMachineName) }
}

extension Chargebee.Path.TimeMachine {
    public func get(
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts5.TimeMachines.Reply.Get {
        try await self.contract.timeMachines.get(
            timeMachineName: self.timeMachineName,
            ChargebeeContracts5.TimeMachines.Request.GetHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            )
        )
    }

    public func travelForward(
        _ headers: ChargebeeContracts5.TimeMachines.Request.TravelForwardHeaders,
        _ request: ChargebeeContracts5.TimeMachines.Request.TravelForward
    ) async throws(Chargebee.Failure) -> ChargebeeContracts5.TimeMachines.Reply.TravelForward {
        try await self.contract.timeMachines.travelForward(timeMachineName: self.timeMachineName, headers, request)
    }

    public func startAfresh(
        _ headers: ChargebeeContracts5.TimeMachines.Request.StartAfreshHeaders,
        _ request: ChargebeeContracts5.TimeMachines.Request.StartAfresh
    ) async throws(Chargebee.Failure) -> ChargebeeContracts5.TimeMachines.Reply.StartAfresh {
        try await self.contract.timeMachines.startAfresh(timeMachineName: self.timeMachineName, headers, request)
    }
}
