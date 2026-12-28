public import HTTP
public import HTTP_Router_Interface
public import Interface

extension ChargebeeContracts6 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct FullExports: FullExports.Interface, Sendable {
        public protocol Interface {
            var status: ChargebeeContracts6.FullExports.Status { get }
        }
    }
}

extension ChargebeeContracts6.FullExports: HTTP.Interface {}
