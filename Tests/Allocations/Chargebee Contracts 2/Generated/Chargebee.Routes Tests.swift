#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Chargebee_Contracts_2
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("ChargebeeContracts2.Customers.Move.Create.route", expected: 2) { Benchmark.consume(ChargebeeContracts2.Customers.Move.Create.route) }
            Self.record("ChargebeeContracts2.Customers.Contacts.List.route", expected: 3) { Benchmark.consume(ChargebeeContracts2.Customers.Contacts.List.route) }
            Self.record("ChargebeeContracts2.Customers.Hierarchy.Get.route", expected: 3) { Benchmark.consume(ChargebeeContracts2.Customers.Hierarchy.Get.route) }
            Self.record("ChargebeeContracts2.Customers.HierarchyDetail.List.route", expected: 3) { Benchmark.consume(ChargebeeContracts2.Customers.HierarchyDetail.List.route) }
            Self.record("ChargebeeContracts2.Customers.Merge.Create.route", expected: 2) { Benchmark.consume(ChargebeeContracts2.Customers.Merge.Create.route) }
            Self.record("ChargebeeContracts2.Customers.EmailLogs.List.route", expected: 3) { Benchmark.consume(ChargebeeContracts2.Customers.EmailLogs.List.route) }
            Self.record("ChargebeeContracts2.Customers.UpcomingInvoicesEstimate.Get.route", expected: 3) { Benchmark.consume(ChargebeeContracts2.Customers.UpcomingInvoicesEstimate.Get.route) }
            Self.record("ChargebeeContracts2.Customers.CustomerEntitlements.List.route", expected: 3) { Benchmark.consume(ChargebeeContracts2.Customers.CustomerEntitlements.List.route) }
            Self.record("ChargebeeContracts2.Customers.PaymentVouchers.List.route", expected: 3) { Benchmark.consume(ChargebeeContracts2.Customers.PaymentVouchers.List.route) }
            Self.record("ChargebeeContracts2.Customers.ImportForItems.route", expected: 3) { Benchmark.consume(ChargebeeContracts2.Customers.ImportForItems.route) }
            Self.record("ChargebeeContracts2.Customers.SubscriptionForItems.route", expected: 3) { Benchmark.consume(ChargebeeContracts2.Customers.SubscriptionForItems.route) }
            Self.record("ChargebeeContracts2.Customers.Relationships.route", expected: 3) { Benchmark.consume(ChargebeeContracts2.Customers.Relationships.route) }
            Self.record("ChargebeeContracts2.Customers.DeleteRelationship.route", expected: 3) { Benchmark.consume(ChargebeeContracts2.Customers.DeleteRelationship.route) }
            Self.record("ChargebeeContracts2.Customers.DeleteContact.route", expected: 3) { Benchmark.consume(ChargebeeContracts2.Customers.DeleteContact.route) }
            Self.record("ChargebeeContracts2.Customers.AssignPaymentRole.route", expected: 3) { Benchmark.consume(ChargebeeContracts2.Customers.AssignPaymentRole.route) }
            Self.record("ChargebeeContracts2.Customers.UpdatePaymentMethod.route", expected: 3) { Benchmark.consume(ChargebeeContracts2.Customers.UpdatePaymentMethod.route) }
            Self.record("ChargebeeContracts2.Customers.List.route", expected: 2) { Benchmark.consume(ChargebeeContracts2.Customers.List.route) }
            Self.record("ChargebeeContracts2.Customers.Create.route", expected: 2) { Benchmark.consume(ChargebeeContracts2.Customers.Create.route) }
            Self.record("ChargebeeContracts2.Customers.ClearPersonalData.route", expected: 3) { Benchmark.consume(ChargebeeContracts2.Customers.ClearPersonalData.route) }
            Self.record("ChargebeeContracts2.Customers.RecordExcessPayment.route", expected: 3) { Benchmark.consume(ChargebeeContracts2.Customers.RecordExcessPayment.route) }
            Self.record("ChargebeeContracts2.Customers.SendPaymentRequest.route", expected: 3) { Benchmark.consume(ChargebeeContracts2.Customers.SendPaymentRequest.route) }
            Self.record("ChargebeeContracts2.Customers.UpdateHierarchySettings.route", expected: 3) { Benchmark.consume(ChargebeeContracts2.Customers.UpdateHierarchySettings.route) }
            Self.record("ChargebeeContracts2.Customers.UpdateBillingInfo.route", expected: 3) { Benchmark.consume(ChargebeeContracts2.Customers.UpdateBillingInfo.route) }
            Self.record("ChargebeeContracts2.Customers.Delete.route", expected: 3) { Benchmark.consume(ChargebeeContracts2.Customers.Delete.route) }
            Self.record("ChargebeeContracts2.Customers.Get.route", expected: 2) { Benchmark.consume(ChargebeeContracts2.Customers.Get.route) }
            Self.record("ChargebeeContracts2.Customers.Update.route", expected: 3) { Benchmark.consume(ChargebeeContracts2.Customers.Update.route) }
            Self.record("ChargebeeContracts2.Customers.ChangeBillingDate.route", expected: 3) { Benchmark.consume(ChargebeeContracts2.Customers.ChangeBillingDate.route) }
            Self.record("ChargebeeContracts2.Customers.AddContact.route", expected: 3) { Benchmark.consume(ChargebeeContracts2.Customers.AddContact.route) }
            Self.record("ChargebeeContracts2.Customers.CollectPayment.route", expected: 3) { Benchmark.consume(ChargebeeContracts2.Customers.CollectPayment.route) }
            Self.record("ChargebeeContracts2.Customers.UpdateContact.route", expected: 3) { Benchmark.consume(ChargebeeContracts2.Customers.UpdateContact.route) }
            Self.record("ChargebeeContracts2.Customers.CopyCard.route", expected: 3) { Benchmark.consume(ChargebeeContracts2.Customers.CopyCard.route) }
            Self.record("ChargebeeContracts2.Customers.SwitchGateway.route", expected: 3) { Benchmark.consume(ChargebeeContracts2.Customers.SwitchGateway.route) }
            Self.record("ChargebeeContracts2.Customers.DeleteCard.route", expected: 3) { Benchmark.consume(ChargebeeContracts2.Customers.DeleteCard.route) }
            Self.record("ChargebeeContracts2.Customers.CreditCard.route", expected: 3) { Benchmark.consume(ChargebeeContracts2.Customers.CreditCard.route) }
            Self.record("ChargebeeContracts2.Customers.CreateSubscriptionForItemsEstimate.route", expected: 3) {
                Benchmark.consume(ChargebeeContracts2.Customers.CreateSubscriptionForItemsEstimate.route)
            }
            Self.record("ChargebeeContracts2.Customers.CreateSubscriptionQuoteForItems.route", expected: 3) { Benchmark.consume(ChargebeeContracts2.Customers.CreateSubscriptionQuoteForItems.route) }
            Self.record("ChargebeeContracts2.Tokens.CreateUsingTempToken.Create.route", expected: 3) { Benchmark.consume(ChargebeeContracts2.Tokens.CreateUsingTempToken.Create.route) }
            Self.record("ChargebeeContracts2.Tokens.CreateForCard.Create.route", expected: 2) { Benchmark.consume(ChargebeeContracts2.Tokens.CreateForCard.Create.route) }
            Self.record("ChargebeeContracts2.Tokens.Get.route", expected: 2) { Benchmark.consume(ChargebeeContracts2.Tokens.Get.route) }
            Self.record("ChargebeeContracts2.PaymentSources.CreateUsingPermanentToken.Create.route", expected: 3) {
                Benchmark.consume(ChargebeeContracts2.PaymentSources.CreateUsingPermanentToken.Create.route)
            }
            Self.record("ChargebeeContracts2.PaymentSources.CreateCard.Create.route", expected: 2) { Benchmark.consume(ChargebeeContracts2.PaymentSources.CreateCard.Create.route) }
            Self.record("ChargebeeContracts2.PaymentSources.GatewayPaymentMethodTokens.List.route", expected: 3) {
                Benchmark.consume(ChargebeeContracts2.PaymentSources.GatewayPaymentMethodTokens.List.route)
            }
            Self.record("ChargebeeContracts2.PaymentSources.CreateUsingPaymentIntent.Create.route", expected: 3) {
                Benchmark.consume(ChargebeeContracts2.PaymentSources.CreateUsingPaymentIntent.Create.route)
            }
            Self.record("ChargebeeContracts2.PaymentSources.CreateVoucherPaymentSource.Create.route", expected: 3) {
                Benchmark.consume(ChargebeeContracts2.PaymentSources.CreateVoucherPaymentSource.Create.route)
            }
            Self.record("ChargebeeContracts2.PaymentSources.CreateUsingTempToken.Create.route", expected: 3) {
                Benchmark.consume(ChargebeeContracts2.PaymentSources.CreateUsingTempToken.Create.route)
            }
            Self.record("ChargebeeContracts2.PaymentSources.CreateUsingToken.Create.route", expected: 3) { Benchmark.consume(ChargebeeContracts2.PaymentSources.CreateUsingToken.Create.route) }
            Self.record("ChargebeeContracts2.PaymentSources.CreateBankAccount.Create.route", expected: 3) { Benchmark.consume(ChargebeeContracts2.PaymentSources.CreateBankAccount.Create.route) }
            Self.record("ChargebeeContracts2.PaymentSources.Delete.route", expected: 3) { Benchmark.consume(ChargebeeContracts2.PaymentSources.Delete.route) }
            Self.record("ChargebeeContracts2.PaymentSources.VerifyBankAccount.route", expected: 3) { Benchmark.consume(ChargebeeContracts2.PaymentSources.VerifyBankAccount.route) }
            Self.record("ChargebeeContracts2.PaymentSources.List.route", expected: 2) { Benchmark.consume(ChargebeeContracts2.PaymentSources.List.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("ChargebeeContracts2.PaymentSources.ExportPaymentSource.route", expected: 3) { Benchmark.consume(ChargebeeContracts2.PaymentSources.ExportPaymentSource.route) }
            Self.record("ChargebeeContracts2.PaymentSources.Get.route", expected: 2) { Benchmark.consume(ChargebeeContracts2.PaymentSources.Get.route) }
            Self.record("ChargebeeContracts2.PaymentSources.UpdateCard.route", expected: 3) { Benchmark.consume(ChargebeeContracts2.PaymentSources.UpdateCard.route) }
            Self.record("ChargebeeContracts2.PaymentSources.SwitchGatewayAccount.route", expected: 3) { Benchmark.consume(ChargebeeContracts2.PaymentSources.SwitchGatewayAccount.route) }
            Self.record("ChargebeeContracts2.PaymentSources.DeleteLocal.route", expected: 3) { Benchmark.consume(ChargebeeContracts2.PaymentSources.DeleteLocal.route) }
            Self.record("ChargebeeContracts2.PaymentSources.UpdateBankAccount.route", expected: 3) { Benchmark.consume(ChargebeeContracts2.PaymentSources.UpdateBankAccount.route) }
            Self.record("ChargebeeContracts2.VaultedPaymentMethods.Get.route", expected: 3) { Benchmark.consume(ChargebeeContracts2.VaultedPaymentMethods.Get.route) }
            Self.record("ChargebeeContracts2.VirtualBankAccounts.CreateUsingPermanentToken.Create.route", expected: 4) {
                Benchmark.consume(ChargebeeContracts2.VirtualBankAccounts.CreateUsingPermanentToken.Create.route)
            }
            Self.record("ChargebeeContracts2.VirtualBankAccounts.DeleteLocal.route", expected: 4) { Benchmark.consume(ChargebeeContracts2.VirtualBankAccounts.DeleteLocal.route) }
            Self.record("ChargebeeContracts2.VirtualBankAccounts.Delete.route", expected: 4) { Benchmark.consume(ChargebeeContracts2.VirtualBankAccounts.Delete.route) }
            Self.record("ChargebeeContracts2.VirtualBankAccounts.List.route", expected: 3) { Benchmark.consume(ChargebeeContracts2.VirtualBankAccounts.List.route) }
            Self.record("ChargebeeContracts2.VirtualBankAccounts.Create.route", expected: 3) { Benchmark.consume(ChargebeeContracts2.VirtualBankAccounts.Create.route) }
            Self.record("ChargebeeContracts2.VirtualBankAccounts.Get.route", expected: 3) { Benchmark.consume(ChargebeeContracts2.VirtualBankAccounts.Get.route) }
            Self.record("ChargebeeContracts2.Cards.Get.route", expected: 2) { Benchmark.consume(ChargebeeContracts2.Cards.Get.route) }
        }
    }
#endif
