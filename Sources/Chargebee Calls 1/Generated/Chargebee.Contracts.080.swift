public import Chargebee_Types

extension Chargebee.Path {
    public struct ResourceMigrations: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var resourceMigrations: Chargebee.Path.ResourceMigrations { .init(contract: contract) }
}
