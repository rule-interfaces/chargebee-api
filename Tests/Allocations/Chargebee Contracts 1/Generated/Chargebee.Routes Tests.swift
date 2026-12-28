#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Chargebee_Contracts_1
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("ChargebeeContracts1.Subscriptions.RetrieveAdvanceInvoiceSchedule.Get.route", expected: 3) {
                Benchmark.consume(ChargebeeContracts1.Subscriptions.RetrieveAdvanceInvoiceSchedule.Get.route)
            }
            Self.record("ChargebeeContracts1.Subscriptions.RetrieveWithScheduledChanges.Get.route", expected: 3) {
                Benchmark.consume(ChargebeeContracts1.Subscriptions.RetrieveWithScheduledChanges.Get.route)
            }
            Self.record("ChargebeeContracts1.Subscriptions.Discounts.List.route", expected: 3) { Benchmark.consume(ChargebeeContracts1.Subscriptions.Discounts.List.route) }
            Self.record("ChargebeeContracts1.Subscriptions.ContractTerms.List.route", expected: 3) { Benchmark.consume(ChargebeeContracts1.Subscriptions.ContractTerms.List.route) }
            Self.record("ChargebeeContracts1.Subscriptions.ScheduledChanges.Get.route", expected: 3) { Benchmark.consume(ChargebeeContracts1.Subscriptions.ScheduledChanges.Get.route) }
            Self.record("ChargebeeContracts1.Subscriptions.RenewalEstimate.Get.route", expected: 3) { Benchmark.consume(ChargebeeContracts1.Subscriptions.RenewalEstimate.Get.route) }
            Self.record("ChargebeeContracts1.Subscriptions.Usages.Get.route", expected: 3) { Benchmark.consume(ChargebeeContracts1.Subscriptions.Usages.Get.route) }
            Self.record("ChargebeeContracts1.Subscriptions.Usages.Update.route", expected: 3) { Benchmark.consume(ChargebeeContracts1.Subscriptions.Usages.Update.route) }
            Self.record("ChargebeeContracts1.Subscriptions.SubscriptionEntitlements.SetAvailability.Create.route", expected: 5) {
                Benchmark.consume(ChargebeeContracts1.Subscriptions.SubscriptionEntitlements.SetAvailability.Create.route)
            }
            Self.record("ChargebeeContracts1.Subscriptions.SubscriptionEntitlements.List.route", expected: 3) {
                Benchmark.consume(ChargebeeContracts1.Subscriptions.SubscriptionEntitlements.List.route)
            }
            Self.record("ChargebeeContracts1.Subscriptions.EntitlementOverrides.List.route", expected: 3) { Benchmark.consume(ChargebeeContracts1.Subscriptions.EntitlementOverrides.List.route) }
            Self.record("ChargebeeContracts1.Subscriptions.EntitlementOverrides.Create.route", expected: 3) { Benchmark.consume(ChargebeeContracts1.Subscriptions.EntitlementOverrides.Create.route) }
            Self.record("ChargebeeContracts1.Subscriptions.UsageSummary.List.route", expected: 3) { Benchmark.consume(ChargebeeContracts1.Subscriptions.UsageSummary.List.route) }
            Self.record("ChargebeeContracts1.Subscriptions.UsageCharges.List.route", expected: 3) { Benchmark.consume(ChargebeeContracts1.Subscriptions.UsageCharges.List.route) }
            Self.record("ChargebeeContracts1.Subscriptions.ApplicableAlerts.List.route", expected: 3) { Benchmark.consume(ChargebeeContracts1.Subscriptions.ApplicableAlerts.List.route) }
            Self.record("ChargebeeContracts1.Subscriptions.AlertStatuses.List.route", expected: 3) { Benchmark.consume(ChargebeeContracts1.Subscriptions.AlertStatuses.List.route) }
            Self.record("ChargebeeContracts1.Subscriptions.CreditRates.List.route", expected: 3) { Benchmark.consume(ChargebeeContracts1.Subscriptions.CreditRates.List.route) }
            Self.record("ChargebeeContracts1.Subscriptions.RemoveAdvanceInvoiceSchedule.route", expected: 3) {
                Benchmark.consume(ChargebeeContracts1.Subscriptions.RemoveAdvanceInvoiceSchedule.route)
            }
            Self.record("ChargebeeContracts1.Subscriptions.UpdateForItems.route", expected: 3) { Benchmark.consume(ChargebeeContracts1.Subscriptions.UpdateForItems.route) }
            Self.record("ChargebeeContracts1.Subscriptions.RemoveCoupons.route", expected: 3) { Benchmark.consume(ChargebeeContracts1.Subscriptions.RemoveCoupons.route) }
            Self.record("ChargebeeContracts1.Subscriptions.Resume.route", expected: 3) { Benchmark.consume(ChargebeeContracts1.Subscriptions.Resume.route) }
            Self.record("ChargebeeContracts1.Subscriptions.CancelForItems.route", expected: 3) { Benchmark.consume(ChargebeeContracts1.Subscriptions.CancelForItems.route) }
            Self.record("ChargebeeContracts1.Subscriptions.RegenerateInvoice.route", expected: 3) { Benchmark.consume(ChargebeeContracts1.Subscriptions.RegenerateInvoice.route) }
            Self.record("ChargebeeContracts1.Subscriptions.List.route", expected: 2) { Benchmark.consume(ChargebeeContracts1.Subscriptions.List.route) }
            Self.record("ChargebeeContracts1.Subscriptions.Move.route", expected: 3) { Benchmark.consume(ChargebeeContracts1.Subscriptions.Move.route) }
            Self.record("ChargebeeContracts1.Subscriptions.RemoveScheduledCancellation.route", expected: 3) { Benchmark.consume(ChargebeeContracts1.Subscriptions.RemoveScheduledCancellation.route) }
            Self.record("ChargebeeContracts1.Subscriptions.Reactivate.route", expected: 3) { Benchmark.consume(ChargebeeContracts1.Subscriptions.Reactivate.route) }
            Self.record("ChargebeeContracts1.Subscriptions.ChargeFutureRenewals.route", expected: 3) { Benchmark.consume(ChargebeeContracts1.Subscriptions.ChargeFutureRenewals.route) }
            Self.record("ChargebeeContracts1.Subscriptions.AddChargeAtTermEnd.route", expected: 3) { Benchmark.consume(ChargebeeContracts1.Subscriptions.AddChargeAtTermEnd.route) }
            Self.record("ChargebeeContracts1.Subscriptions.RemoveScheduledChanges.route", expected: 3) { Benchmark.consume(ChargebeeContracts1.Subscriptions.RemoveScheduledChanges.route) }
            Self.record("ChargebeeContracts1.Subscriptions.ChangeTermEnd.route", expected: 3) { Benchmark.consume(ChargebeeContracts1.Subscriptions.ChangeTermEnd.route) }
            Self.record("ChargebeeContracts1.Subscriptions.Delete.route", expected: 3) { Benchmark.consume(ChargebeeContracts1.Subscriptions.Delete.route) }
            Self.record("ChargebeeContracts1.Subscriptions.ImportUnbilledCharges.route", expected: 3) { Benchmark.consume(ChargebeeContracts1.Subscriptions.ImportUnbilledCharges.route) }
            Self.record("ChargebeeContracts1.Subscriptions.RemoveScheduledResumption.route", expected: 3) { Benchmark.consume(ChargebeeContracts1.Subscriptions.RemoveScheduledResumption.route) }
            Self.record("ChargebeeContracts1.Subscriptions.Get.route", expected: 2) { Benchmark.consume(ChargebeeContracts1.Subscriptions.Get.route) }
            Self.record("ChargebeeContracts1.Subscriptions.ImportContractTerm.route", expected: 3) { Benchmark.consume(ChargebeeContracts1.Subscriptions.ImportContractTerm.route) }
            Self.record("ChargebeeContracts1.Subscriptions.OverrideBillingProfile.route", expected: 3) { Benchmark.consume(ChargebeeContracts1.Subscriptions.OverrideBillingProfile.route) }
            Self.record("ChargebeeContracts1.Subscriptions.RemoveScheduledPause.route", expected: 3) { Benchmark.consume(ChargebeeContracts1.Subscriptions.RemoveScheduledPause.route) }
            Self.record("ChargebeeContracts1.Subscriptions.EditAdvanceInvoiceSchedule.route", expected: 3) { Benchmark.consume(ChargebeeContracts1.Subscriptions.EditAdvanceInvoiceSchedule.route) }
            Self.record("ChargebeeContracts1.Subscriptions.Pause.route", expected: 3) { Benchmark.consume(ChargebeeContracts1.Subscriptions.Pause.route) }
            Self.record("ChargebeeContracts1.Subscriptions.UpdateScheduledChanges.route", expected: 3) { Benchmark.consume(ChargebeeContracts1.Subscriptions.UpdateScheduledChanges.route) }
            Self.record("ChargebeeContracts1.Subscriptions.CancelSubscriptionForItemsEstimate.route", expected: 3) {
                Benchmark.consume(ChargebeeContracts1.Subscriptions.CancelSubscriptionForItemsEstimate.route)
            }
            Self.record("ChargebeeContracts1.Subscriptions.ResumeSubscriptionEstimate.route", expected: 3) { Benchmark.consume(ChargebeeContracts1.Subscriptions.ResumeSubscriptionEstimate.route) }
            Self.record("ChargebeeContracts1.Subscriptions.RegenerateInvoiceEstimate.route", expected: 3) { Benchmark.consume(ChargebeeContracts1.Subscriptions.RegenerateInvoiceEstimate.route) }
            Self.record("ChargebeeContracts1.Subscriptions.ChangeTermEndEstimate.route", expected: 3) { Benchmark.consume(ChargebeeContracts1.Subscriptions.ChangeTermEndEstimate.route) }
            Self.record("ChargebeeContracts1.Subscriptions.PauseSubscriptionEstimate.route", expected: 3) { Benchmark.consume(ChargebeeContracts1.Subscriptions.PauseSubscriptionEstimate.route) }
            Self.record("ChargebeeContracts1.Subscriptions.AdvanceInvoiceEstimate.route", expected: 3) { Benchmark.consume(ChargebeeContracts1.Subscriptions.AdvanceInvoiceEstimate.route) }
            Self.record("ChargebeeContracts1.Subscriptions.DeleteUsage.route", expected: 3) { Benchmark.consume(ChargebeeContracts1.Subscriptions.DeleteUsage.route) }
            Self.record("ChargebeeContracts1.Subscriptions.CreateRamp.route", expected: 3) { Benchmark.consume(ChargebeeContracts1.Subscriptions.CreateRamp.route) }
        }
    }
#endif
