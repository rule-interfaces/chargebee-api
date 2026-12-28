#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Chargebee_Contracts_3
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("ChargebeeContracts3.PromotionalCredits.Deduct.Create.route", expected: 3) { Benchmark.consume(ChargebeeContracts3.PromotionalCredits.Deduct.Create.route) }
            Self.record("ChargebeeContracts3.PromotionalCredits.Set.Create.route", expected: 3) { Benchmark.consume(ChargebeeContracts3.PromotionalCredits.Set.Create.route) }
            Self.record("ChargebeeContracts3.PromotionalCredits.Add.Create.route", expected: 3) { Benchmark.consume(ChargebeeContracts3.PromotionalCredits.Add.Create.route) }
            Self.record("ChargebeeContracts3.PromotionalCredits.Get.route", expected: 3) { Benchmark.consume(ChargebeeContracts3.PromotionalCredits.Get.route) }
            Self.record("ChargebeeContracts3.PromotionalCredits.List.route", expected: 3) { Benchmark.consume(ChargebeeContracts3.PromotionalCredits.List.route) }
            Self.record("ChargebeeContracts3.GatewayRequestLogs.Get.route", expected: 3) { Benchmark.consume(ChargebeeContracts3.GatewayRequestLogs.Get.route) }
            Self.record("ChargebeeContracts3.GatewayRequestLogs.List.route", expected: 3) { Benchmark.consume(ChargebeeContracts3.GatewayRequestLogs.List.route) }
            Self.record("ChargebeeContracts3.GatewayWebhookLogs.Get.route", expected: 3) { Benchmark.consume(ChargebeeContracts3.GatewayWebhookLogs.Get.route) }
            Self.record("ChargebeeContracts3.GatewayWebhookLogs.List.route", expected: 3) { Benchmark.consume(ChargebeeContracts3.GatewayWebhookLogs.List.route) }
            Self.record("ChargebeeContracts3.Invoices.PaymentSchedules.Get.route", expected: 3) { Benchmark.consume(ChargebeeContracts3.Invoices.PaymentSchedules.Get.route) }
            Self.record("ChargebeeContracts3.Invoices.CreateForChargeItemsAndCharges.Create.route", expected: 3) {
                Benchmark.consume(ChargebeeContracts3.Invoices.CreateForChargeItemsAndCharges.Create.route)
            }
            Self.record("ChargebeeContracts3.Invoices.ImportInvoice.Create.route", expected: 2) { Benchmark.consume(ChargebeeContracts3.Invoices.ImportInvoice.Create.route) }
            Self.record("ChargebeeContracts3.Invoices.PaymentReferenceNumbers.List.route", expected: 3) { Benchmark.consume(ChargebeeContracts3.Invoices.PaymentReferenceNumbers.List.route) }
            Self.record("ChargebeeContracts3.Invoices.DownloadEinvoice.Get.route", expected: 3) { Benchmark.consume(ChargebeeContracts3.Invoices.DownloadEinvoice.Get.route) }
            Self.record("ChargebeeContracts3.Invoices.Payments.List.route", expected: 3) { Benchmark.consume(ChargebeeContracts3.Invoices.Payments.List.route) }
            Self.record("ChargebeeContracts3.Invoices.PaymentVouchers.List.route", expected: 3) { Benchmark.consume(ChargebeeContracts3.Invoices.PaymentVouchers.List.route) }
            Self.record("ChargebeeContracts3.Invoices.DeleteLineItems.route", expected: 3) { Benchmark.consume(ChargebeeContracts3.Invoices.DeleteLineItems.route) }
            Self.record("ChargebeeContracts3.Invoices.RemoveCreditNote.route", expected: 3) { Benchmark.consume(ChargebeeContracts3.Invoices.RemoveCreditNote.route) }
            Self.record("ChargebeeContracts3.Invoices.RemovePayment.route", expected: 3) { Benchmark.consume(ChargebeeContracts3.Invoices.RemovePayment.route) }
            Self.record("ChargebeeContracts3.Invoices.StopDunning.route", expected: 3) { Benchmark.consume(ChargebeeContracts3.Invoices.StopDunning.route) }
            Self.record("ChargebeeContracts3.Invoices.ApplyPayments.route", expected: 3) { Benchmark.consume(ChargebeeContracts3.Invoices.ApplyPayments.route) }
            Self.record("ChargebeeContracts3.Invoices.ApplyPaymentScheduleScheme.route", expected: 3) { Benchmark.consume(ChargebeeContracts3.Invoices.ApplyPaymentScheduleScheme.route) }
            Self.record("ChargebeeContracts3.Invoices.Void.route", expected: 3) { Benchmark.consume(ChargebeeContracts3.Invoices.Void.route) }
            Self.record("ChargebeeContracts3.Invoices.AddCharge.route", expected: 3) { Benchmark.consume(ChargebeeContracts3.Invoices.AddCharge.route) }
            Self.record("ChargebeeContracts3.Invoices.SendEinvoice.route", expected: 3) { Benchmark.consume(ChargebeeContracts3.Invoices.SendEinvoice.route) }
            Self.record("ChargebeeContracts3.Invoices.WriteOff.route", expected: 3) { Benchmark.consume(ChargebeeContracts3.Invoices.WriteOff.route) }
            Self.record("ChargebeeContracts3.Invoices.AddChargeItem.route", expected: 3) { Benchmark.consume(ChargebeeContracts3.Invoices.AddChargeItem.route) }
            Self.record("ChargebeeContracts3.Invoices.PauseDunning.route", expected: 3) { Benchmark.consume(ChargebeeContracts3.Invoices.PauseDunning.route) }
            Self.record("ChargebeeContracts3.Invoices.List.route", expected: 2) { Benchmark.consume(ChargebeeContracts3.Invoices.List.route) }
            Self.record("ChargebeeContracts3.Invoices.VoidBeforeCapture.route", expected: 3) { Benchmark.consume(ChargebeeContracts3.Invoices.VoidBeforeCapture.route) }
            Self.record("ChargebeeContracts3.Invoices.Close.route", expected: 3) { Benchmark.consume(ChargebeeContracts3.Invoices.Close.route) }
            Self.record("ChargebeeContracts3.Invoices.ApplyCredits.route", expected: 3) { Benchmark.consume(ChargebeeContracts3.Invoices.ApplyCredits.route) }
            Self.record("ChargebeeContracts3.Invoices.SendEmail.route", expected: 3) { Benchmark.consume(ChargebeeContracts3.Invoices.SendEmail.route) }
            Self.record("ChargebeeContracts3.Invoices.Get.route", expected: 3) { Benchmark.consume(ChargebeeContracts3.Invoices.Get.route) }
            Self.record("ChargebeeContracts3.Invoices.UpdateDetails.route", expected: 3) { Benchmark.consume(ChargebeeContracts3.Invoices.UpdateDetails.route) }
            Self.record("ChargebeeContracts3.Invoices.RecordPayment.route", expected: 3) { Benchmark.consume(ChargebeeContracts3.Invoices.RecordPayment.route) }
            Self.record("ChargebeeContracts3.Invoices.Delete.route", expected: 3) { Benchmark.consume(ChargebeeContracts3.Invoices.Delete.route) }
            Self.record("ChargebeeContracts3.Invoices.ResumeDunning.route", expected: 3) { Benchmark.consume(ChargebeeContracts3.Invoices.ResumeDunning.route) }
            Self.record("ChargebeeContracts3.Invoices.RecordTaxWithheld.route", expected: 3) { Benchmark.consume(ChargebeeContracts3.Invoices.RecordTaxWithheld.route) }
            Self.record("ChargebeeContracts3.Invoices.ResendEinvoice.route", expected: 3) { Benchmark.consume(ChargebeeContracts3.Invoices.ResendEinvoice.route) }
            Self.record("ChargebeeContracts3.Invoices.RemoveTaxWithheld.route", expected: 3) { Benchmark.consume(ChargebeeContracts3.Invoices.RemoveTaxWithheld.route) }
            Self.record("ChargebeeContracts3.Invoices.RemovePaymentScheduleScheme.route", expected: 3) { Benchmark.consume(ChargebeeContracts3.Invoices.RemovePaymentScheduleScheme.route) }
            Self.record("ChargebeeContracts3.Invoices.CollectPayment.route", expected: 3) { Benchmark.consume(ChargebeeContracts3.Invoices.CollectPayment.route) }
            Self.record("ChargebeeContracts3.Invoices.SyncUsages.route", expected: 3) { Benchmark.consume(ChargebeeContracts3.Invoices.SyncUsages.route) }
            Self.record("ChargebeeContracts3.Invoices.Refund.route", expected: 3) { Benchmark.consume(ChargebeeContracts3.Invoices.Refund.route) }
            Self.record("ChargebeeContracts3.Invoices.RecordRefund.route", expected: 3) { Benchmark.consume(ChargebeeContracts3.Invoices.RecordRefund.route) }
            Self.record("ChargebeeContracts3.Invoices.Pdf.route", expected: 3) { Benchmark.consume(ChargebeeContracts3.Invoices.Pdf.route) }
            Self.record("ChargebeeContracts3.PaymentSchedules.List.route", expected: 3) { Benchmark.consume(ChargebeeContracts3.PaymentSchedules.List.route) }
            Self.record("ChargebeeContracts3.CreditNotes.ImportCreditNote.Create.route", expected: 3) { Benchmark.consume(ChargebeeContracts3.CreditNotes.ImportCreditNote.Create.route) }
            Self.record("ChargebeeContracts3.CreditNotes.DownloadEinvoice.Get.route", expected: 3) { Benchmark.consume(ChargebeeContracts3.CreditNotes.DownloadEinvoice.Get.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("ChargebeeContracts3.CreditNotes.RecordRefund.route", expected: 3) { Benchmark.consume(ChargebeeContracts3.CreditNotes.RecordRefund.route) }
            Self.record("ChargebeeContracts3.CreditNotes.Delete.route", expected: 3) { Benchmark.consume(ChargebeeContracts3.CreditNotes.Delete.route) }
            Self.record("ChargebeeContracts3.CreditNotes.Pdf.route", expected: 3) { Benchmark.consume(ChargebeeContracts3.CreditNotes.Pdf.route) }
            Self.record("ChargebeeContracts3.CreditNotes.SendEinvoice.route", expected: 3) { Benchmark.consume(ChargebeeContracts3.CreditNotes.SendEinvoice.route) }
            Self.record("ChargebeeContracts3.CreditNotes.Void.route", expected: 3) { Benchmark.consume(ChargebeeContracts3.CreditNotes.Void.route) }
            Self.record("ChargebeeContracts3.CreditNotes.Refund.route", expected: 3) { Benchmark.consume(ChargebeeContracts3.CreditNotes.Refund.route) }
            Self.record("ChargebeeContracts3.CreditNotes.List.route", expected: 2) { Benchmark.consume(ChargebeeContracts3.CreditNotes.List.route) }
            Self.record("ChargebeeContracts3.CreditNotes.Create.route", expected: 2) { Benchmark.consume(ChargebeeContracts3.CreditNotes.Create.route) }
            Self.record("ChargebeeContracts3.CreditNotes.Update.route", expected: 3) { Benchmark.consume(ChargebeeContracts3.CreditNotes.Update.route) }
            Self.record("ChargebeeContracts3.CreditNotes.ResendEinvoice.route", expected: 3) { Benchmark.consume(ChargebeeContracts3.CreditNotes.ResendEinvoice.route) }
            Self.record("ChargebeeContracts3.CreditNotes.RemoveTaxWithheldRefund.route", expected: 3) { Benchmark.consume(ChargebeeContracts3.CreditNotes.RemoveTaxWithheldRefund.route) }
            Self.record("ChargebeeContracts3.CreditNotes.Get.route", expected: 2) { Benchmark.consume(ChargebeeContracts3.CreditNotes.Get.route) }
            Self.record("ChargebeeContracts3.CreditNotes.SendEmail.route", expected: 3) { Benchmark.consume(ChargebeeContracts3.CreditNotes.SendEmail.route) }
            Self.record("ChargebeeContracts3.UnbilledCharges.InvoiceNowEstimate.Create.route", expected: 4) { Benchmark.consume(ChargebeeContracts3.UnbilledCharges.InvoiceNowEstimate.Create.route) }
            Self.record("ChargebeeContracts3.UnbilledCharges.InvoiceUnbilledCharges.Create.route", expected: 4) {
                Benchmark.consume(ChargebeeContracts3.UnbilledCharges.InvoiceUnbilledCharges.Create.route)
            }
            Self.record("ChargebeeContracts3.UnbilledCharges.Delete.route", expected: 4) { Benchmark.consume(ChargebeeContracts3.UnbilledCharges.Delete.route) }
            Self.record("ChargebeeContracts3.UnbilledCharges.List.route", expected: 3) { Benchmark.consume(ChargebeeContracts3.UnbilledCharges.List.route) }
            Self.record("ChargebeeContracts3.UnbilledCharges.Create.route", expected: 3) { Benchmark.consume(ChargebeeContracts3.UnbilledCharges.Create.route) }
        }
    }
#endif
