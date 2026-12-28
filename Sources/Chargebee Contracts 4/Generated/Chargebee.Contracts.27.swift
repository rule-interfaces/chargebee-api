public import HTTP
public import HTTP_Router_Interface
public import Interface

extension ChargebeeContracts4 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Estimates: Estimates.Interface, Sendable {
        public protocol Interface {
            var createSubscriptionForItems: ChargebeeContracts4.Estimates.CreateSubscriptionForItems { get }
            var paymentSchedules: ChargebeeContracts4.Estimates.PaymentSchedules { get }
            var createInvoiceForItems: ChargebeeContracts4.Estimates.CreateInvoiceForItems { get }
            var giftSubscriptionForItems: ChargebeeContracts4.Estimates.GiftSubscriptionForItems { get }
            var updateSubscriptionForItems: ChargebeeContracts4.Estimates.UpdateSubscriptionForItems { get }
        }
    }
}

extension ChargebeeContracts4.Estimates: HTTP.Interface {}
