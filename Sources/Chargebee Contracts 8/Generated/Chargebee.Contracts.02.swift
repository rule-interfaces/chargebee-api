public import HTTP
public import HTTP_Router_Interface
public import Interface

extension ChargebeeContracts8 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Batch: Batch.Interface, Sendable {
        public protocol Interface {
            var usageEvents: ChargebeeContracts8.Batch.UsageEvents { get }
        }
    }
}

extension ChargebeeContracts8.Batch: HTTP.Interface {}
