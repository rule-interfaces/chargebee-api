public import HTTP
public import HTTP_Router_Interface
public import Interface

extension ChargebeeContracts7 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PricingPageSessions: PricingPageSessions.Interface, Sendable {
        public protocol Interface {
            var createForExistingSubscription: ChargebeeContracts7.PricingPageSessions.CreateForExistingSubscription { get }
            var createForNewSubscription: ChargebeeContracts7.PricingPageSessions.CreateForNewSubscription { get }
        }
    }
}

extension ChargebeeContracts7.PricingPageSessions: HTTP.Interface {}
