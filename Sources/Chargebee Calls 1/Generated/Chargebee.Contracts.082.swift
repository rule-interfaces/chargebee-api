public import Chargebee_Types

extension Chargebee.Path {
    public struct TimeMachines: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var timeMachines: Chargebee.Path.TimeMachines { .init(contract: contract) }
}
