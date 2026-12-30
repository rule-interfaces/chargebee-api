public import Chargebee_Types

extension Chargebee {
    public struct Path: Sendable {
        package let contract: ChargebeeContracts.API

        public init(_ api: ChargebeeContracts.API) { contract = api }
    }
}
