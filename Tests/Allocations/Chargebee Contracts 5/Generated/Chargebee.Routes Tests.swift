#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Chargebee_Contracts_5
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("ChargebeeContracts5.Coupons.Copy.Create.route", expected: 2) { Benchmark.consume(ChargebeeContracts5.Coupons.Copy.Create.route) }
            Self.record("ChargebeeContracts5.Coupons.CreateForItems.Create.route", expected: 3) { Benchmark.consume(ChargebeeContracts5.Coupons.CreateForItems.Create.route) }
            Self.record("ChargebeeContracts5.Coupons.List.route", expected: 2) { Benchmark.consume(ChargebeeContracts5.Coupons.List.route) }
            Self.record("ChargebeeContracts5.Coupons.UpdateForItems.route", expected: 3) { Benchmark.consume(ChargebeeContracts5.Coupons.UpdateForItems.route) }
            Self.record("ChargebeeContracts5.Coupons.Unarchive.route", expected: 3) { Benchmark.consume(ChargebeeContracts5.Coupons.Unarchive.route) }
            Self.record("ChargebeeContracts5.Coupons.Delete.route", expected: 3) { Benchmark.consume(ChargebeeContracts5.Coupons.Delete.route) }
            Self.record("ChargebeeContracts5.Coupons.Get.route", expected: 2) { Benchmark.consume(ChargebeeContracts5.Coupons.Get.route) }
            Self.record("ChargebeeContracts5.CouponSets.List.route", expected: 2) { Benchmark.consume(ChargebeeContracts5.CouponSets.List.route) }
            Self.record("ChargebeeContracts5.CouponSets.Create.route", expected: 2) { Benchmark.consume(ChargebeeContracts5.CouponSets.Create.route) }
            Self.record("ChargebeeContracts5.CouponSets.Update.route", expected: 3) { Benchmark.consume(ChargebeeContracts5.CouponSets.Update.route) }
            Self.record("ChargebeeContracts5.CouponSets.Get.route", expected: 2) { Benchmark.consume(ChargebeeContracts5.CouponSets.Get.route) }
            Self.record("ChargebeeContracts5.CouponSets.AddCouponCodes.route", expected: 3) { Benchmark.consume(ChargebeeContracts5.CouponSets.AddCouponCodes.route) }
            Self.record("ChargebeeContracts5.CouponSets.DeleteUnusedCouponCodes.route", expected: 3) { Benchmark.consume(ChargebeeContracts5.CouponSets.DeleteUnusedCouponCodes.route) }
            Self.record("ChargebeeContracts5.CouponSets.Delete.route", expected: 3) { Benchmark.consume(ChargebeeContracts5.CouponSets.Delete.route) }
            Self.record("ChargebeeContracts5.CouponCodes.List.route", expected: 2) { Benchmark.consume(ChargebeeContracts5.CouponCodes.List.route) }
            Self.record("ChargebeeContracts5.CouponCodes.Get.route", expected: 2) { Benchmark.consume(ChargebeeContracts5.CouponCodes.Get.route) }
            Self.record("ChargebeeContracts5.CouponCodes.Archive.route", expected: 3) { Benchmark.consume(ChargebeeContracts5.CouponCodes.Archive.route) }
            Self.record("ChargebeeContracts5.Addresses.Get.route", expected: 2) { Benchmark.consume(ChargebeeContracts5.Addresses.Get.route) }
            Self.record("ChargebeeContracts5.Addresses.Update.route", expected: 2) { Benchmark.consume(ChargebeeContracts5.Addresses.Update.route) }
            Self.record("ChargebeeContracts5.Usages.Pdf.Create.route", expected: 2) { Benchmark.consume(ChargebeeContracts5.Usages.Pdf.Create.route) }
            Self.record("ChargebeeContracts5.Usages.List.route", expected: 2) { Benchmark.consume(ChargebeeContracts5.Usages.List.route) }
            Self.record("ChargebeeContracts5.Events.List.route", expected: 2) { Benchmark.consume(ChargebeeContracts5.Events.List.route) }
            Self.record("ChargebeeContracts5.Events.Get.route", expected: 2) { Benchmark.consume(ChargebeeContracts5.Events.Get.route) }
            Self.record("ChargebeeContracts5.Comments.Delete.route", expected: 3) { Benchmark.consume(ChargebeeContracts5.Comments.Delete.route) }
            Self.record("ChargebeeContracts5.Comments.Get.route", expected: 2) { Benchmark.consume(ChargebeeContracts5.Comments.Get.route) }
            Self.record("ChargebeeContracts5.Comments.List.route", expected: 2) { Benchmark.consume(ChargebeeContracts5.Comments.List.route) }
            Self.record("ChargebeeContracts5.Comments.Create.route", expected: 2) { Benchmark.consume(ChargebeeContracts5.Comments.Create.route) }
            Self.record("ChargebeeContracts5.PortalSessions.Create.route", expected: 2) { Benchmark.consume(ChargebeeContracts5.PortalSessions.Create.route) }
            Self.record("ChargebeeContracts5.PortalSessions.Activate.route", expected: 3) { Benchmark.consume(ChargebeeContracts5.PortalSessions.Activate.route) }
            Self.record("ChargebeeContracts5.PortalSessions.Logout.route", expected: 3) { Benchmark.consume(ChargebeeContracts5.PortalSessions.Logout.route) }
            Self.record("ChargebeeContracts5.PortalSessions.Get.route", expected: 2) { Benchmark.consume(ChargebeeContracts5.PortalSessions.Get.route) }
            Self.record("ChargebeeContracts5.SiteMigrationDetails.List.route", expected: 3) { Benchmark.consume(ChargebeeContracts5.SiteMigrationDetails.List.route) }
            Self.record("ChargebeeContracts5.ResourceMigrations.RetrieveLatest.Get.route", expected: 3) { Benchmark.consume(ChargebeeContracts5.ResourceMigrations.RetrieveLatest.Get.route) }
            Self.record("ChargebeeContracts5.TimeMachines.Get.route", expected: 2) { Benchmark.consume(ChargebeeContracts5.TimeMachines.Get.route) }
            Self.record("ChargebeeContracts5.TimeMachines.TravelForward.route", expected: 3) { Benchmark.consume(ChargebeeContracts5.TimeMachines.TravelForward.route) }
            Self.record("ChargebeeContracts5.TimeMachines.StartAfresh.route", expected: 3) { Benchmark.consume(ChargebeeContracts5.TimeMachines.StartAfresh.route) }
            Self.record("ChargebeeContracts5.Exports.Customers.Create.route", expected: 2) { Benchmark.consume(ChargebeeContracts5.Exports.Customers.Create.route) }
            Self.record("ChargebeeContracts5.Exports.AttachedItems.Create.route", expected: 2) { Benchmark.consume(ChargebeeContracts5.Exports.AttachedItems.Create.route) }
            Self.record("ChargebeeContracts5.Exports.Transactions.Create.route", expected: 2) { Benchmark.consume(ChargebeeContracts5.Exports.Transactions.Create.route) }
            Self.record("ChargebeeContracts5.Exports.Ramps.Create.route", expected: 2) { Benchmark.consume(ChargebeeContracts5.Exports.Ramps.Create.route) }
            Self.record("ChargebeeContracts5.Exports.DifferentialPrices.Create.route", expected: 3) { Benchmark.consume(ChargebeeContracts5.Exports.DifferentialPrices.Create.route) }
            Self.record("ChargebeeContracts5.Exports.ItemFamilies.Create.route", expected: 2) { Benchmark.consume(ChargebeeContracts5.Exports.ItemFamilies.Create.route) }
            Self.record("ChargebeeContracts5.Exports.Invoices.Create.route", expected: 2) { Benchmark.consume(ChargebeeContracts5.Exports.Invoices.Create.route) }
            Self.record("ChargebeeContracts5.Exports.PriceVariants.Create.route", expected: 2) { Benchmark.consume(ChargebeeContracts5.Exports.PriceVariants.Create.route) }
            Self.record("ChargebeeContracts5.Exports.Items.Create.route", expected: 2) { Benchmark.consume(ChargebeeContracts5.Exports.Items.Create.route) }
            Self.record("ChargebeeContracts5.Exports.DeferredRevenue.Create.route", expected: 3) { Benchmark.consume(ChargebeeContracts5.Exports.DeferredRevenue.Create.route) }
            Self.record("ChargebeeContracts5.Exports.Entitlements.Create.route", expected: 2) { Benchmark.consume(ChargebeeContracts5.Exports.Entitlements.Create.route) }
            Self.record("ChargebeeContracts5.Exports.RevenueRecognition.Create.route", expected: 3) { Benchmark.consume(ChargebeeContracts5.Exports.RevenueRecognition.Create.route) }
            Self.record("ChargebeeContracts5.Exports.Features.Create.route", expected: 2) { Benchmark.consume(ChargebeeContracts5.Exports.Features.Create.route) }
            Self.record("ChargebeeContracts5.Exports.CreditNotes.Create.route", expected: 2) { Benchmark.consume(ChargebeeContracts5.Exports.CreditNotes.Create.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("ChargebeeContracts5.Exports.Coupons.Create.route", expected: 2) { Benchmark.consume(ChargebeeContracts5.Exports.Coupons.Create.route) }
            Self.record("ChargebeeContracts5.Exports.Orders.Create.route", expected: 2) { Benchmark.consume(ChargebeeContracts5.Exports.Orders.Create.route) }
            Self.record("ChargebeeContracts5.Exports.ItemPrices.Create.route", expected: 2) { Benchmark.consume(ChargebeeContracts5.Exports.ItemPrices.Create.route) }
            Self.record("ChargebeeContracts5.Exports.Subscriptions.Create.route", expected: 2) { Benchmark.consume(ChargebeeContracts5.Exports.Subscriptions.Create.route) }
            Self.record("ChargebeeContracts5.Exports.Get.route", expected: 2) { Benchmark.consume(ChargebeeContracts5.Exports.Get.route) }
        }
    }
#endif
