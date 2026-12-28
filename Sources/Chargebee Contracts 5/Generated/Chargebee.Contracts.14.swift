public import HTTP
public import HTTP_Router_Interface
public import Interface

extension ChargebeeContracts5 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ResourceMigrations: ResourceMigrations.Interface, Sendable {
        public protocol Interface {
            var retrieveLatest: ChargebeeContracts5.ResourceMigrations.RetrieveLatest { get }
        }
    }
}

extension ChargebeeContracts5.ResourceMigrations: HTTP.Interface {}
