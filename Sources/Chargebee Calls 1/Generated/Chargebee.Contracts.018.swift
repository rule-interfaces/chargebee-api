public import Chargebee_Types

extension Chargebee.Path {
    public struct VaultedPaymentMethods: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var vaultedPaymentMethods: Chargebee.Path.VaultedPaymentMethods { .init(contract: contract) }
}
