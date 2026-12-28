#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Chargebee_Contracts_4
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("ChargebeeContracts4.Orders.ImportOrder.Create.route", expected: 2) { Benchmark.consume(ChargebeeContracts4.Orders.ImportOrder.Create.route) }
            Self.record("ChargebeeContracts4.Orders.List.route", expected: 2) { Benchmark.consume(ChargebeeContracts4.Orders.List.route) }
            Self.record("ChargebeeContracts4.Orders.Create.route", expected: 2) { Benchmark.consume(ChargebeeContracts4.Orders.Create.route) }
            Self.record("ChargebeeContracts4.Orders.AssignOrderNumber.route", expected: 3) { Benchmark.consume(ChargebeeContracts4.Orders.AssignOrderNumber.route) }
            Self.record("ChargebeeContracts4.Orders.Resend.route", expected: 3) { Benchmark.consume(ChargebeeContracts4.Orders.Resend.route) }
            Self.record("ChargebeeContracts4.Orders.Reopen.route", expected: 3) { Benchmark.consume(ChargebeeContracts4.Orders.Reopen.route) }
            Self.record("ChargebeeContracts4.Orders.Cancel.route", expected: 3) { Benchmark.consume(ChargebeeContracts4.Orders.Cancel.route) }
            Self.record("ChargebeeContracts4.Orders.Get.route", expected: 2) { Benchmark.consume(ChargebeeContracts4.Orders.Get.route) }
            Self.record("ChargebeeContracts4.Orders.Update.route", expected: 3) { Benchmark.consume(ChargebeeContracts4.Orders.Update.route) }
            Self.record("ChargebeeContracts4.Orders.Delete.route", expected: 3) { Benchmark.consume(ChargebeeContracts4.Orders.Delete.route) }
            Self.record("ChargebeeContracts4.Orders.CreateRefundableCreditNote.route", expected: 3) { Benchmark.consume(ChargebeeContracts4.Orders.CreateRefundableCreditNote.route) }
            Self.record("ChargebeeContracts4.Gifts.CreateForItems.Create.route", expected: 3) { Benchmark.consume(ChargebeeContracts4.Gifts.CreateForItems.Create.route) }
            Self.record("ChargebeeContracts4.Gifts.Cancel.route", expected: 3) { Benchmark.consume(ChargebeeContracts4.Gifts.Cancel.route) }
            Self.record("ChargebeeContracts4.Gifts.UpdateGift.route", expected: 3) { Benchmark.consume(ChargebeeContracts4.Gifts.UpdateGift.route) }
            Self.record("ChargebeeContracts4.Gifts.List.route", expected: 2) { Benchmark.consume(ChargebeeContracts4.Gifts.List.route) }
            Self.record("ChargebeeContracts4.Gifts.Get.route", expected: 2) { Benchmark.consume(ChargebeeContracts4.Gifts.Get.route) }
            Self.record("ChargebeeContracts4.Gifts.Claim.route", expected: 3) { Benchmark.consume(ChargebeeContracts4.Gifts.Claim.route) }
            Self.record("ChargebeeContracts4.Transactions.CreateAuthorization.Create.route", expected: 3) { Benchmark.consume(ChargebeeContracts4.Transactions.CreateAuthorization.Create.route) }
            Self.record("ChargebeeContracts4.Transactions.List.route", expected: 2) { Benchmark.consume(ChargebeeContracts4.Transactions.List.route) }
            Self.record("ChargebeeContracts4.Transactions.Reconcile.route", expected: 3) { Benchmark.consume(ChargebeeContracts4.Transactions.Reconcile.route) }
            Self.record("ChargebeeContracts4.Transactions.Get.route", expected: 2) { Benchmark.consume(ChargebeeContracts4.Transactions.Get.route) }
            Self.record("ChargebeeContracts4.Transactions.Refund.route", expected: 3) { Benchmark.consume(ChargebeeContracts4.Transactions.Refund.route) }
            Self.record("ChargebeeContracts4.Transactions.RecordRefund.route", expected: 3) { Benchmark.consume(ChargebeeContracts4.Transactions.RecordRefund.route) }
            Self.record("ChargebeeContracts4.Transactions.Void.route", expected: 3) { Benchmark.consume(ChargebeeContracts4.Transactions.Void.route) }
            Self.record("ChargebeeContracts4.Transactions.DeleteOfflineTransaction.route", expected: 3) { Benchmark.consume(ChargebeeContracts4.Transactions.DeleteOfflineTransaction.route) }
            Self.record("ChargebeeContracts4.Disputes.Get.route", expected: 2) { Benchmark.consume(ChargebeeContracts4.Disputes.Get.route) }
            Self.record("ChargebeeContracts4.Disputes.List.route", expected: 2) { Benchmark.consume(ChargebeeContracts4.Disputes.List.route) }
            Self.record("ChargebeeContracts4.HostedPages.CheckoutOneTimeForItems.Create.route", expected: 3) {
                Benchmark.consume(ChargebeeContracts4.HostedPages.CheckoutOneTimeForItems.Create.route)
            }
            Self.record("ChargebeeContracts4.HostedPages.ExtendSubscription.Create.route", expected: 3) { Benchmark.consume(ChargebeeContracts4.HostedPages.ExtendSubscription.Create.route) }
            Self.record("ChargebeeContracts4.HostedPages.Events.Create.route", expected: 2) { Benchmark.consume(ChargebeeContracts4.HostedPages.Events.Create.route) }
            Self.record("ChargebeeContracts4.HostedPages.CheckoutGiftForItems.Create.route", expected: 3) { Benchmark.consume(ChargebeeContracts4.HostedPages.CheckoutGiftForItems.Create.route) }
            Self.record("ChargebeeContracts4.HostedPages.ViewVoucher.Create.route", expected: 2) { Benchmark.consume(ChargebeeContracts4.HostedPages.ViewVoucher.Create.route) }
            Self.record("ChargebeeContracts4.HostedPages.CollectNow.Create.route", expected: 2) { Benchmark.consume(ChargebeeContracts4.HostedPages.CollectNow.Create.route) }
            Self.record("ChargebeeContracts4.HostedPages.AcceptQuote.Create.route", expected: 2) { Benchmark.consume(ChargebeeContracts4.HostedPages.AcceptQuote.Create.route) }
            Self.record("ChargebeeContracts4.HostedPages.CheckoutNewForItems.Create.route", expected: 3) { Benchmark.consume(ChargebeeContracts4.HostedPages.CheckoutNewForItems.Create.route) }
            Self.record("ChargebeeContracts4.HostedPages.ClaimGift.Create.route", expected: 2) { Benchmark.consume(ChargebeeContracts4.HostedPages.ClaimGift.Create.route) }
            Self.record("ChargebeeContracts4.HostedPages.CheckoutExistingForItems.Create.route", expected: 3) {
                Benchmark.consume(ChargebeeContracts4.HostedPages.CheckoutExistingForItems.Create.route)
            }
            Self.record("ChargebeeContracts4.HostedPages.PreCancel.Create.route", expected: 2) { Benchmark.consume(ChargebeeContracts4.HostedPages.PreCancel.Create.route) }
            Self.record("ChargebeeContracts4.HostedPages.RetrieveAgreementPdf.Create.route", expected: 3) { Benchmark.consume(ChargebeeContracts4.HostedPages.RetrieveAgreementPdf.Create.route) }
            Self.record("ChargebeeContracts4.HostedPages.ManagePaymentSources.Create.route", expected: 3) { Benchmark.consume(ChargebeeContracts4.HostedPages.ManagePaymentSources.Create.route) }
            Self.record("ChargebeeContracts4.HostedPages.List.route", expected: 2) { Benchmark.consume(ChargebeeContracts4.HostedPages.List.route) }
            Self.record("ChargebeeContracts4.HostedPages.Acknowledge.route", expected: 3) { Benchmark.consume(ChargebeeContracts4.HostedPages.Acknowledge.route) }
            Self.record("ChargebeeContracts4.HostedPages.Get.route", expected: 2) { Benchmark.consume(ChargebeeContracts4.HostedPages.Get.route) }
            Self.record("ChargebeeContracts4.Estimates.CreateSubscriptionForItems.Create.route", expected: 3) {
                Benchmark.consume(ChargebeeContracts4.Estimates.CreateSubscriptionForItems.Create.route)
            }
            Self.record("ChargebeeContracts4.Estimates.PaymentSchedules.Create.route", expected: 3) { Benchmark.consume(ChargebeeContracts4.Estimates.PaymentSchedules.Create.route) }
            Self.record("ChargebeeContracts4.Estimates.CreateInvoiceForItems.Create.route", expected: 3) { Benchmark.consume(ChargebeeContracts4.Estimates.CreateInvoiceForItems.Create.route) }
            Self.record("ChargebeeContracts4.Estimates.GiftSubscriptionForItems.Create.route", expected: 3) { Benchmark.consume(ChargebeeContracts4.Estimates.GiftSubscriptionForItems.Create.route) }
            Self.record("ChargebeeContracts4.Estimates.UpdateSubscriptionForItems.Create.route", expected: 3) {
                Benchmark.consume(ChargebeeContracts4.Estimates.UpdateSubscriptionForItems.Create.route)
            }
            Self.record("ChargebeeContracts4.Quotes.UpdateSubscriptionQuoteForItems.Create.route", expected: 3) {
                Benchmark.consume(ChargebeeContracts4.Quotes.UpdateSubscriptionQuoteForItems.Create.route)
            }
            Self.record("ChargebeeContracts4.Quotes.QuoteLineGroups.List.route", expected: 3) { Benchmark.consume(ChargebeeContracts4.Quotes.QuoteLineGroups.List.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("ChargebeeContracts4.Quotes.CreateForChargeItemsAndCharges.Create.route", expected: 3) {
                Benchmark.consume(ChargebeeContracts4.Quotes.CreateForChargeItemsAndCharges.Create.route)
            }
            Self.record("ChargebeeContracts4.Quotes.QuoteEntitlements.List.route", expected: 3) { Benchmark.consume(ChargebeeContracts4.Quotes.QuoteEntitlements.List.route) }
            Self.record("ChargebeeContracts4.Quotes.Get.route", expected: 2) { Benchmark.consume(ChargebeeContracts4.Quotes.Get.route) }
            Self.record("ChargebeeContracts4.Quotes.UpdateStatus.route", expected: 3) { Benchmark.consume(ChargebeeContracts4.Quotes.UpdateStatus.route) }
            Self.record("ChargebeeContracts4.Quotes.ExtendExpiryDate.route", expected: 3) { Benchmark.consume(ChargebeeContracts4.Quotes.ExtendExpiryDate.route) }
            Self.record("ChargebeeContracts4.Quotes.EditUpdateSubscriptionQuoteForItems.route", expected: 3) {
                Benchmark.consume(ChargebeeContracts4.Quotes.EditUpdateSubscriptionQuoteForItems.route)
            }
            Self.record("ChargebeeContracts4.Quotes.List.route", expected: 2) { Benchmark.consume(ChargebeeContracts4.Quotes.List.route) }
            Self.record("ChargebeeContracts4.Quotes.Convert.route", expected: 3) { Benchmark.consume(ChargebeeContracts4.Quotes.Convert.route) }
            Self.record("ChargebeeContracts4.Quotes.Delete.route", expected: 3) { Benchmark.consume(ChargebeeContracts4.Quotes.Delete.route) }
            Self.record("ChargebeeContracts4.Quotes.EditCreateSubscriptionQuoteForItems.route", expected: 3) {
                Benchmark.consume(ChargebeeContracts4.Quotes.EditCreateSubscriptionQuoteForItems.route)
            }
            Self.record("ChargebeeContracts4.Quotes.EditForChargeItemsAndCharges.route", expected: 3) { Benchmark.consume(ChargebeeContracts4.Quotes.EditForChargeItemsAndCharges.route) }
            Self.record("ChargebeeContracts4.Quotes.Pdf.route", expected: 3) { Benchmark.consume(ChargebeeContracts4.Quotes.Pdf.route) }
        }
    }
#endif
