public import HTTP
public import HTTP_Router_Interface
public import Interface

extension ChargebeeContracts7 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct OmnichannelSubscriptionItems: OmnichannelSubscriptionItems.Interface, Sendable {
        public protocol Interface {
            var scheduledChanges: ChargebeeContracts7.OmnichannelSubscriptionItems.ScheduledChanges { get }
        }
    }
}

extension ChargebeeContracts7.OmnichannelSubscriptionItems: HTTP.Interface {}
