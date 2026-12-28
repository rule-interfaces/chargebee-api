#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Chargebee_Contracts_8
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("ChargebeeContracts8.Batch.UsageEvents.Create.route", expected: 2) { Benchmark.consume(ChargebeeContracts8.Batch.UsageEvents.Create.route) }
            Self.record("ChargebeeContracts8.MeteredFeatures.MeterConfigurations.Remove.Create.route", expected: 5) {
                Benchmark.consume(ChargebeeContracts8.MeteredFeatures.MeterConfigurations.Remove.Create.route)
            }
            Self.record("ChargebeeContracts8.MeteredFeatures.MeterConfigurations.List.route", expected: 4) { Benchmark.consume(ChargebeeContracts8.MeteredFeatures.MeterConfigurations.List.route) }
            Self.record("ChargebeeContracts8.MeteredFeatures.MeterConfigurations.Create.route", expected: 4) {
                Benchmark.consume(ChargebeeContracts8.MeteredFeatures.MeterConfigurations.Create.route)
            }
            Self.record("ChargebeeContracts8.MeteredFeatures.CreditRateVersions.List.route", expected: 4) { Benchmark.consume(ChargebeeContracts8.MeteredFeatures.CreditRateVersions.List.route) }
            Self.record("ChargebeeContracts8.MeteredFeatures.CreditRate.Get.route", expected: 4) { Benchmark.consume(ChargebeeContracts8.MeteredFeatures.CreditRate.Get.route) }
            Self.record("ChargebeeContracts8.MeteredFeatures.CreditRateOverride.Get.route", expected: 4) { Benchmark.consume(ChargebeeContracts8.MeteredFeatures.CreditRateOverride.Get.route) }
            Self.record("ChargebeeContracts8.MeteredFeatures.ReactivateCommand.route", expected: 4) { Benchmark.consume(ChargebeeContracts8.MeteredFeatures.ReactivateCommand.route) }
            Self.record("ChargebeeContracts8.MeteredFeatures.Delete.route", expected: 4) { Benchmark.consume(ChargebeeContracts8.MeteredFeatures.Delete.route) }
            Self.record("ChargebeeContracts8.MeteredFeatures.Create.route", expected: 3) { Benchmark.consume(ChargebeeContracts8.MeteredFeatures.Create.route) }
            Self.record("ChargebeeContracts8.MeteredFeatures.ArchiveCommand.route", expected: 4) { Benchmark.consume(ChargebeeContracts8.MeteredFeatures.ArchiveCommand.route) }
            Self.record("ChargebeeContracts8.MeteredFeatures.CancelScheduledCreditRateChange.route", expected: 4) {
                Benchmark.consume(ChargebeeContracts8.MeteredFeatures.CancelScheduledCreditRateChange.route)
            }
            Self.record("ChargebeeContracts8.MeteredFeatures.UpdateCreditRate.route", expected: 4) { Benchmark.consume(ChargebeeContracts8.MeteredFeatures.UpdateCreditRate.route) }
            Self.record("ChargebeeContracts8.MeteredFeatures.CreateCreditRate.route", expected: 4) { Benchmark.consume(ChargebeeContracts8.MeteredFeatures.CreateCreditRate.route) }
            Self.record("ChargebeeContracts8.MeteredFeatures.RemoveCreditRateOverride.route", expected: 4) { Benchmark.consume(ChargebeeContracts8.MeteredFeatures.RemoveCreditRateOverride.route) }
            Self.record("ChargebeeContracts8.MeteredFeatures.SetCreditRateOverride.route", expected: 4) { Benchmark.consume(ChargebeeContracts8.MeteredFeatures.SetCreditRateOverride.route) }
            Self.record("ChargebeeContracts8.MeteredFeatures.CancelScheduledCreditRateOverrideChange.route", expected: 4) {
                Benchmark.consume(ChargebeeContracts8.MeteredFeatures.CancelScheduledCreditRateOverrideChange.route)
            }
            Self.record("ChargebeeContracts8.UsageFiles.ProcessingStatus.Get.route", expected: 3) { Benchmark.consume(ChargebeeContracts8.UsageFiles.ProcessingStatus.Get.route) }
            Self.record("ChargebeeContracts8.UsageFiles.UploadUrl.Create.route", expected: 2) { Benchmark.consume(ChargebeeContracts8.UsageFiles.UploadUrl.Create.route) }
            Self.record("ChargebeeContracts8.Einvoices.List.route", expected: 2) { Benchmark.consume(ChargebeeContracts8.Einvoices.List.route) }
            Self.record("ChargebeeContracts8.Einvoices.Get.route", expected: 2) { Benchmark.consume(ChargebeeContracts8.Einvoices.Get.route) }
            Self.record("ChargebeeContracts8.PersonalizedOffers.Create.route", expected: 3) { Benchmark.consume(ChargebeeContracts8.PersonalizedOffers.Create.route) }
            Self.record("ChargebeeContracts8.OfferFulfillments.Create.route", expected: 3) { Benchmark.consume(ChargebeeContracts8.OfferFulfillments.Create.route) }
            Self.record("ChargebeeContracts8.OfferFulfillments.Get.route", expected: 3) { Benchmark.consume(ChargebeeContracts8.OfferFulfillments.Get.route) }
            Self.record("ChargebeeContracts8.OfferFulfillments.Update.route", expected: 3) { Benchmark.consume(ChargebeeContracts8.OfferFulfillments.Update.route) }
            Self.record("ChargebeeContracts8.OfferEvents.Create.route", expected: 2) { Benchmark.consume(ChargebeeContracts8.OfferEvents.Create.route) }
            Self.record("ChargebeeContracts8.WebhookEndpoints.Delete.route", expected: 4) { Benchmark.consume(ChargebeeContracts8.WebhookEndpoints.Delete.route) }
            Self.record("ChargebeeContracts8.WebhookEndpoints.Get.route", expected: 3) { Benchmark.consume(ChargebeeContracts8.WebhookEndpoints.Get.route) }
            Self.record("ChargebeeContracts8.WebhookEndpoints.Update.route", expected: 3) { Benchmark.consume(ChargebeeContracts8.WebhookEndpoints.Update.route) }
            Self.record("ChargebeeContracts8.WebhookEndpoints.List.route", expected: 3) { Benchmark.consume(ChargebeeContracts8.WebhookEndpoints.List.route) }
            Self.record("ChargebeeContracts8.WebhookEndpoints.Create.route", expected: 3) { Benchmark.consume(ChargebeeContracts8.WebhookEndpoints.Create.route) }
            Self.record("ChargebeeContracts8.BusinessRules.ApplyRules.Create.route", expected: 2) { Benchmark.consume(ChargebeeContracts8.BusinessRules.ApplyRules.Create.route) }
            Self.record("ChargebeeContracts8.BusinessRules.Draft.Get.route", expected: 3) { Benchmark.consume(ChargebeeContracts8.BusinessRules.Draft.Get.route) }
            Self.record("ChargebeeContracts8.BusinessRules.Draft.Update.route", expected: 3) { Benchmark.consume(ChargebeeContracts8.BusinessRules.Draft.Update.route) }
            Self.record("ChargebeeContracts8.BusinessRules.DeleteDraft.route", expected: 3) { Benchmark.consume(ChargebeeContracts8.BusinessRules.DeleteDraft.route) }
            Self.record("ChargebeeContracts8.BusinessRules.Release.route", expected: 3) { Benchmark.consume(ChargebeeContracts8.BusinessRules.Release.route) }
            Self.record("ChargebeeContracts8.BusinessRules.Activate.route", expected: 3) { Benchmark.consume(ChargebeeContracts8.BusinessRules.Activate.route) }
            Self.record("ChargebeeContracts8.BusinessRules.Delete.route", expected: 3) { Benchmark.consume(ChargebeeContracts8.BusinessRules.Delete.route) }
            Self.record("ChargebeeContracts8.BusinessRules.Deactivate.route", expected: 3) { Benchmark.consume(ChargebeeContracts8.BusinessRules.Deactivate.route) }
            Self.record("ChargebeeContracts8.BusinessRules.Get.route", expected: 2) { Benchmark.consume(ChargebeeContracts8.BusinessRules.Get.route) }
            Self.record("ChargebeeContracts8.BusinessRules.List.route", expected: 2) { Benchmark.consume(ChargebeeContracts8.BusinessRules.List.route) }
            Self.record("ChargebeeContracts8.BusinessRules.Create.route", expected: 2) { Benchmark.consume(ChargebeeContracts8.BusinessRules.Create.route) }
            Self.record("ChargebeeContracts8.BusinessRulesets.Rules.Get.route", expected: 4) { Benchmark.consume(ChargebeeContracts8.BusinessRulesets.Rules.Get.route) }
            Self.record("ChargebeeContracts8.BusinessRulesets.Get.route", expected: 3) { Benchmark.consume(ChargebeeContracts8.BusinessRulesets.Get.route) }
            Self.record("ChargebeeContracts8.BusinessRulesets.Update.route", expected: 3) { Benchmark.consume(ChargebeeContracts8.BusinessRulesets.Update.route) }
            Self.record("ChargebeeContracts8.BusinessRulesets.RemoveRules.route", expected: 4) { Benchmark.consume(ChargebeeContracts8.BusinessRulesets.RemoveRules.route) }
            Self.record("ChargebeeContracts8.BusinessRulesets.Delete.route", expected: 4) { Benchmark.consume(ChargebeeContracts8.BusinessRulesets.Delete.route) }
            Self.record("ChargebeeContracts8.BusinessRulesets.Deactivate.route", expected: 4) { Benchmark.consume(ChargebeeContracts8.BusinessRulesets.Deactivate.route) }
            Self.record("ChargebeeContracts8.BusinessRulesets.List.route", expected: 3) { Benchmark.consume(ChargebeeContracts8.BusinessRulesets.List.route) }
            Self.record("ChargebeeContracts8.BusinessRulesets.Create.route", expected: 3) { Benchmark.consume(ChargebeeContracts8.BusinessRulesets.Create.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("ChargebeeContracts8.BusinessRulesets.Activate.route", expected: 4) { Benchmark.consume(ChargebeeContracts8.BusinessRulesets.Activate.route) }
            Self.record("ChargebeeContracts8.BusinessRulesets.AddRules.route", expected: 4) { Benchmark.consume(ChargebeeContracts8.BusinessRulesets.AddRules.route) }
            Self.record("ChargebeeContracts8.Alerts.AlertStatuses.List.route", expected: 3) { Benchmark.consume(ChargebeeContracts8.Alerts.AlertStatuses.List.route) }
            Self.record("ChargebeeContracts8.Alerts.Get.route", expected: 2) { Benchmark.consume(ChargebeeContracts8.Alerts.Get.route) }
            Self.record("ChargebeeContracts8.Alerts.Update.route", expected: 2) { Benchmark.consume(ChargebeeContracts8.Alerts.Update.route) }
            Self.record("ChargebeeContracts8.Alerts.Delete.route", expected: 3) { Benchmark.consume(ChargebeeContracts8.Alerts.Delete.route) }
            Self.record("ChargebeeContracts8.Alerts.List.route", expected: 2) { Benchmark.consume(ChargebeeContracts8.Alerts.List.route) }
            Self.record("ChargebeeContracts8.Alerts.Create.route", expected: 2) { Benchmark.consume(ChargebeeContracts8.Alerts.Create.route) }
            Self.record("ChargebeeContracts8.CollectionsPaymentPromises.List.route", expected: 3) { Benchmark.consume(ChargebeeContracts8.CollectionsPaymentPromises.List.route) }
            Self.record("ChargebeeContracts8.CollectionsPaymentPromises.Create.route", expected: 3) { Benchmark.consume(ChargebeeContracts8.CollectionsPaymentPromises.Create.route) }
            Self.record("ChargebeeContracts8.CollectionsPaymentPromises.Cancel.route", expected: 4) { Benchmark.consume(ChargebeeContracts8.CollectionsPaymentPromises.Cancel.route) }
            Self.record("ChargebeeContracts8.CollectionsPaymentPromises.Get.route", expected: 3) { Benchmark.consume(ChargebeeContracts8.CollectionsPaymentPromises.Get.route) }
            Self.record("ChargebeeContracts8.CollectionsPaymentPromises.Update.route", expected: 3) { Benchmark.consume(ChargebeeContracts8.CollectionsPaymentPromises.Update.route) }
            Self.record("ChargebeeContracts8.LedgerAccountBalances.UpdateOverdraftLimit.Create.route", expected: 4) {
                Benchmark.consume(ChargebeeContracts8.LedgerAccountBalances.UpdateOverdraftLimit.Create.route)
            }
            Self.record("ChargebeeContracts8.LedgerAccountBalances.List.route", expected: 3) { Benchmark.consume(ChargebeeContracts8.LedgerAccountBalances.List.route) }
            Self.record("ChargebeeContracts8.LedgerOperations.ReleaseAuthorization.Create.route", expected: 4) {
                Benchmark.consume(ChargebeeContracts8.LedgerOperations.ReleaseAuthorization.Create.route)
            }
            Self.record("ChargebeeContracts8.LedgerOperations.Capture.Create.route", expected: 3) { Benchmark.consume(ChargebeeContracts8.LedgerOperations.Capture.Create.route) }
            Self.record("ChargebeeContracts8.LedgerOperations.Allocate.Create.route", expected: 3) { Benchmark.consume(ChargebeeContracts8.LedgerOperations.Allocate.Create.route) }
            Self.record("ChargebeeContracts8.LedgerOperations.Authorize.Create.route", expected: 3) { Benchmark.consume(ChargebeeContracts8.LedgerOperations.Authorize.Create.route) }
            Self.record("ChargebeeContracts8.LedgerOperations.CaptureAuthorization.Create.route", expected: 4) {
                Benchmark.consume(ChargebeeContracts8.LedgerOperations.CaptureAuthorization.Create.route)
            }
            Self.record("ChargebeeContracts8.LedgerOperations.List.route", expected: 3) { Benchmark.consume(ChargebeeContracts8.LedgerOperations.List.route) }
            Self.record("ChargebeeContracts8.LedgerOperations.Get.route", expected: 3) { Benchmark.consume(ChargebeeContracts8.LedgerOperations.Get.route) }
            Self.record("ChargebeeContracts8.GrantBlocks.List.route", expected: 2) { Benchmark.consume(ChargebeeContracts8.GrantBlocks.List.route) }
            Self.record("ChargebeeContracts8.LedgerEntries.List.route", expected: 2) { Benchmark.consume(ChargebeeContracts8.LedgerEntries.List.route) }
            Self.record("ChargebeeContracts8.PromotionalGrants.Create.route", expected: 3) { Benchmark.consume(ChargebeeContracts8.PromotionalGrants.Create.route) }
        }
    }
#endif
