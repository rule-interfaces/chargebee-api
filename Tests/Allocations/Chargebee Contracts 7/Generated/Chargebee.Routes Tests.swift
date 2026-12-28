#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Chargebee_Contracts_7
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("ChargebeeContracts7.Entitlements.List.route", expected: 2) { Benchmark.consume(ChargebeeContracts7.Entitlements.List.route) }
            Self.record("ChargebeeContracts7.Entitlements.Create.route", expected: 2) { Benchmark.consume(ChargebeeContracts7.Entitlements.Create.route) }
            Self.record("ChargebeeContracts7.InAppSubscriptions.Retrieve.route", expected: 4) { Benchmark.consume(ChargebeeContracts7.InAppSubscriptions.Retrieve.route) }
            Self.record("ChargebeeContracts7.InAppSubscriptions.ImportReceipt.route", expected: 4) { Benchmark.consume(ChargebeeContracts7.InAppSubscriptions.ImportReceipt.route) }
            Self.record("ChargebeeContracts7.InAppSubscriptions.ImportSubscription.route", expected: 4) { Benchmark.consume(ChargebeeContracts7.InAppSubscriptions.ImportSubscription.route) }
            Self.record("ChargebeeContracts7.InAppSubscriptions.ProcessPurchaseCommand.route", expected: 4) { Benchmark.consume(ChargebeeContracts7.InAppSubscriptions.ProcessPurchaseCommand.route) }
            Self.record("ChargebeeContracts7.NonSubscriptions.OneTimePurchase.route", expected: 4) { Benchmark.consume(ChargebeeContracts7.NonSubscriptions.OneTimePurchase.route) }
            Self.record("ChargebeeContracts7.BusinessEntities.Transfers.List.route", expected: 3) { Benchmark.consume(ChargebeeContracts7.BusinessEntities.Transfers.List.route) }
            Self.record("ChargebeeContracts7.BusinessEntities.Transfers.Create.route", expected: 3) { Benchmark.consume(ChargebeeContracts7.BusinessEntities.Transfers.Create.route) }
            Self.record("ChargebeeContracts7.BusinessEntities.Get.route", expected: 4) { Benchmark.consume(ChargebeeContracts7.BusinessEntities.Get.route) }
            Self.record("ChargebeeContracts7.BusinessEntities.Update.route", expected: 4) { Benchmark.consume(ChargebeeContracts7.BusinessEntities.Update.route) }
            Self.record("ChargebeeContracts7.BusinessEntities.List.route", expected: 3) { Benchmark.consume(ChargebeeContracts7.BusinessEntities.List.route) }
            Self.record("ChargebeeContracts7.BusinessEntities.Create.route", expected: 3) { Benchmark.consume(ChargebeeContracts7.BusinessEntities.Create.route) }
            Self.record("ChargebeeContracts7.Purchases.Estimate.Create.route", expected: 2) { Benchmark.consume(ChargebeeContracts7.Purchases.Estimate.Create.route) }
            Self.record("ChargebeeContracts7.Purchases.Create.route", expected: 2) { Benchmark.consume(ChargebeeContracts7.Purchases.Create.route) }
            Self.record("ChargebeeContracts7.PaymentVouchers.Get.route", expected: 3) { Benchmark.consume(ChargebeeContracts7.PaymentVouchers.Get.route) }
            Self.record("ChargebeeContracts7.PaymentVouchers.Create.route", expected: 3) { Benchmark.consume(ChargebeeContracts7.PaymentVouchers.Create.route) }
            Self.record("ChargebeeContracts7.CsvTaxRules.Create.route", expected: 2) { Benchmark.consume(ChargebeeContracts7.CsvTaxRules.Create.route) }
            Self.record("ChargebeeContracts7.OrganizationDetails.List.route", expected: 3) { Benchmark.consume(ChargebeeContracts7.OrganizationDetails.List.route) }
            Self.record("ChargebeeContracts7.OrganizationDetails.Create.route", expected: 3) { Benchmark.consume(ChargebeeContracts7.OrganizationDetails.Create.route) }
            Self.record("ChargebeeContracts7.OrganizationDetails.Get.route", expected: 3) { Benchmark.consume(ChargebeeContracts7.OrganizationDetails.Get.route) }
            Self.record("ChargebeeContracts7.Preferences.Definitions.List.route", expected: 2) { Benchmark.consume(ChargebeeContracts7.Preferences.Definitions.List.route) }
            Self.record("ChargebeeContracts7.Preferences.List.route", expected: 2) { Benchmark.consume(ChargebeeContracts7.Preferences.List.route) }
            Self.record("ChargebeeContracts7.Preferences.Create.route", expected: 2) { Benchmark.consume(ChargebeeContracts7.Preferences.Create.route) }
            Self.record("ChargebeeContracts7.Currencies.List.Get.route", expected: 2) { Benchmark.consume(ChargebeeContracts7.Currencies.List.Get.route) }
            Self.record("ChargebeeContracts7.Currencies.AddSchedule.route", expected: 3) { Benchmark.consume(ChargebeeContracts7.Currencies.AddSchedule.route) }
            Self.record("ChargebeeContracts7.Currencies.Create.route", expected: 2) { Benchmark.consume(ChargebeeContracts7.Currencies.Create.route) }
            Self.record("ChargebeeContracts7.Currencies.Get.route", expected: 3) { Benchmark.consume(ChargebeeContracts7.Currencies.Get.route) }
            Self.record("ChargebeeContracts7.Currencies.Update.route", expected: 2) { Benchmark.consume(ChargebeeContracts7.Currencies.Update.route) }
            Self.record("ChargebeeContracts7.Currencies.RemoveSchedule.route", expected: 3) { Benchmark.consume(ChargebeeContracts7.Currencies.RemoveSchedule.route) }
            Self.record("ChargebeeContracts7.Ramps.Get.route", expected: 2) { Benchmark.consume(ChargebeeContracts7.Ramps.Get.route) }
            Self.record("ChargebeeContracts7.Ramps.List.route", expected: 2) { Benchmark.consume(ChargebeeContracts7.Ramps.List.route) }
            Self.record("ChargebeeContracts7.Ramps.Update.route", expected: 3) { Benchmark.consume(ChargebeeContracts7.Ramps.Update.route) }
            Self.record("ChargebeeContracts7.Ramps.Delete.route", expected: 3) { Benchmark.consume(ChargebeeContracts7.Ramps.Delete.route) }
            Self.record("ChargebeeContracts7.PaymentScheduleSchemes.Get.route", expected: 3) { Benchmark.consume(ChargebeeContracts7.PaymentScheduleSchemes.Get.route) }
            Self.record("ChargebeeContracts7.PaymentScheduleSchemes.List.route", expected: 3) { Benchmark.consume(ChargebeeContracts7.PaymentScheduleSchemes.List.route) }
            Self.record("ChargebeeContracts7.PaymentScheduleSchemes.Create.route", expected: 3) { Benchmark.consume(ChargebeeContracts7.PaymentScheduleSchemes.Create.route) }
            Self.record("ChargebeeContracts7.PaymentScheduleSchemes.Delete.route", expected: 4) { Benchmark.consume(ChargebeeContracts7.PaymentScheduleSchemes.Delete.route) }
            Self.record("ChargebeeContracts7.Pc2Migrations.ContactSupport.route", expected: 3) { Benchmark.consume(ChargebeeContracts7.Pc2Migrations.ContactSupport.route) }
            Self.record("ChargebeeContracts7.Pc2Migrations.Get.route", expected: 2) { Benchmark.consume(ChargebeeContracts7.Pc2Migrations.Get.route) }
            Self.record("ChargebeeContracts7.Pc2Migrations.Create.route", expected: 2) { Benchmark.consume(ChargebeeContracts7.Pc2Migrations.Create.route) }
            Self.record("ChargebeeContracts7.Pc2Migrations.Initiate.route", expected: 3) { Benchmark.consume(ChargebeeContracts7.Pc2Migrations.Initiate.route) }
            Self.record("ChargebeeContracts7.Pc2MigrationItemFamilies.Delete.route", expected: 4) { Benchmark.consume(ChargebeeContracts7.Pc2MigrationItemFamilies.Delete.route) }
            Self.record("ChargebeeContracts7.Pc2MigrationItemFamilies.Get.route", expected: 3) { Benchmark.consume(ChargebeeContracts7.Pc2MigrationItemFamilies.Get.route) }
            Self.record("ChargebeeContracts7.Pc2MigrationItemFamilies.Update.route", expected: 3) { Benchmark.consume(ChargebeeContracts7.Pc2MigrationItemFamilies.Update.route) }
            Self.record("ChargebeeContracts7.Pc2MigrationItemFamilies.List.route", expected: 3) { Benchmark.consume(ChargebeeContracts7.Pc2MigrationItemFamilies.List.route) }
            Self.record("ChargebeeContracts7.Pc2MigrationItemFamilies.Create.route", expected: 3) { Benchmark.consume(ChargebeeContracts7.Pc2MigrationItemFamilies.Create.route) }
            Self.record("ChargebeeContracts7.Pc2MigrationItems.ApplicableItems.List.route", expected: 4) { Benchmark.consume(ChargebeeContracts7.Pc2MigrationItems.ApplicableItems.List.route) }
            Self.record("ChargebeeContracts7.Pc2MigrationItems.Get.route", expected: 4) { Benchmark.consume(ChargebeeContracts7.Pc2MigrationItems.Get.route) }
            Self.record("ChargebeeContracts7.Pc2MigrationItems.Update.route", expected: 3) { Benchmark.consume(ChargebeeContracts7.Pc2MigrationItems.Update.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("ChargebeeContracts7.Pc2MigrationItems.Delete.route", expected: 4) { Benchmark.consume(ChargebeeContracts7.Pc2MigrationItems.Delete.route) }
            Self.record("ChargebeeContracts7.Pc2MigrationItems.List.route", expected: 3) { Benchmark.consume(ChargebeeContracts7.Pc2MigrationItems.List.route) }
            Self.record("ChargebeeContracts7.Pc2MigrationItems.Create.route", expected: 3) { Benchmark.consume(ChargebeeContracts7.Pc2MigrationItems.Create.route) }
            Self.record("ChargebeeContracts7.Pc2MigrationItemPrices.List.route", expected: 3) { Benchmark.consume(ChargebeeContracts7.Pc2MigrationItemPrices.List.route) }
            Self.record("ChargebeeContracts7.Pc2MigrationItemPrices.Delete.route", expected: 4) { Benchmark.consume(ChargebeeContracts7.Pc2MigrationItemPrices.Delete.route) }
            Self.record("ChargebeeContracts7.Pc2MigrationItemPrices.Get.route", expected: 3) { Benchmark.consume(ChargebeeContracts7.Pc2MigrationItemPrices.Get.route) }
            Self.record("ChargebeeContracts7.Pc2MigrationItemPrices.Update.route", expected: 3) { Benchmark.consume(ChargebeeContracts7.Pc2MigrationItemPrices.Update.route) }
            Self.record("ChargebeeContracts7.PricingPageSessions.CreateForExistingSubscription.Create.route", expected: 4) {
                Benchmark.consume(ChargebeeContracts7.PricingPageSessions.CreateForExistingSubscription.Create.route)
            }
            Self.record("ChargebeeContracts7.PricingPageSessions.CreateForNewSubscription.Create.route", expected: 4) {
                Benchmark.consume(ChargebeeContracts7.PricingPageSessions.CreateForNewSubscription.Create.route)
            }
            Self.record("ChargebeeContracts7.SitePcMetaRecords.List.route", expected: 3) { Benchmark.consume(ChargebeeContracts7.SitePcMetaRecords.List.route) }
            Self.record("ChargebeeContracts7.OmnichannelSubscriptions.OmnichannelTransactions.List.route", expected: 4) {
                Benchmark.consume(ChargebeeContracts7.OmnichannelSubscriptions.OmnichannelTransactions.List.route)
            }
            Self.record("ChargebeeContracts7.OmnichannelSubscriptions.Move.route", expected: 4) { Benchmark.consume(ChargebeeContracts7.OmnichannelSubscriptions.Move.route) }
            Self.record("ChargebeeContracts7.OmnichannelSubscriptions.Get.route", expected: 3) { Benchmark.consume(ChargebeeContracts7.OmnichannelSubscriptions.Get.route) }
            Self.record("ChargebeeContracts7.OmnichannelSubscriptions.List.route", expected: 3) { Benchmark.consume(ChargebeeContracts7.OmnichannelSubscriptions.List.route) }
            Self.record("ChargebeeContracts7.OmnichannelSubscriptionItems.ScheduledChanges.List.route", expected: 4) {
                Benchmark.consume(ChargebeeContracts7.OmnichannelSubscriptionItems.ScheduledChanges.List.route)
            }
            Self.record("ChargebeeContracts7.RecordedPurchases.Get.route", expected: 3) { Benchmark.consume(ChargebeeContracts7.RecordedPurchases.Get.route) }
            Self.record("ChargebeeContracts7.RecordedPurchases.Create.route", expected: 3) { Benchmark.consume(ChargebeeContracts7.RecordedPurchases.Create.route) }
            Self.record("ChargebeeContracts7.OmnichannelOneTimeOrders.List.route", expected: 3) { Benchmark.consume(ChargebeeContracts7.OmnichannelOneTimeOrders.List.route) }
            Self.record("ChargebeeContracts7.OmnichannelOneTimeOrders.Get.route", expected: 3) { Benchmark.consume(ChargebeeContracts7.OmnichannelOneTimeOrders.Get.route) }
            Self.record("ChargebeeContracts7.Rules.Get.route", expected: 2) { Benchmark.consume(ChargebeeContracts7.Rules.Get.route) }
            Self.record("ChargebeeContracts7.RetrySegments.List.route", expected: 2) { Benchmark.consume(ChargebeeContracts7.RetrySegments.List.route) }
            Self.record("ChargebeeContracts7.RetrySegments.Get.route", expected: 2) { Benchmark.consume(ChargebeeContracts7.RetrySegments.Get.route) }
            Self.record("ChargebeeContracts7.InvoiceRetryContexts.List.route", expected: 3) { Benchmark.consume(ChargebeeContracts7.InvoiceRetryContexts.List.route) }
            Self.record("ChargebeeContracts7.Meters.List.route", expected: 2) { Benchmark.consume(ChargebeeContracts7.Meters.List.route) }
            Self.record("ChargebeeContracts7.UsageEvents.Create.route", expected: 2) { Benchmark.consume(ChargebeeContracts7.UsageEvents.Create.route) }
        }
    }
#endif
