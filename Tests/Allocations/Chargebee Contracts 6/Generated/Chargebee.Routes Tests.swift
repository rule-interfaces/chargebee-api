#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Chargebee_Contracts_6
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("ChargebeeContracts6.FullExports.Status.Get.route", expected: 2) { Benchmark.consume(ChargebeeContracts6.FullExports.Status.Get.route) }
            Self.record("ChargebeeContracts6.PaymentIntents.Get.route", expected: 2) { Benchmark.consume(ChargebeeContracts6.PaymentIntents.Get.route) }
            Self.record("ChargebeeContracts6.PaymentIntents.Update.route", expected: 2) { Benchmark.consume(ChargebeeContracts6.PaymentIntents.Update.route) }
            Self.record("ChargebeeContracts6.PaymentIntents.Create.route", expected: 2) { Benchmark.consume(ChargebeeContracts6.PaymentIntents.Create.route) }
            Self.record("ChargebeeContracts6.CustomFieldConfigs.Retrieve.Get.route", expected: 3) { Benchmark.consume(ChargebeeContracts6.CustomFieldConfigs.Retrieve.Get.route) }
            Self.record("ChargebeeContracts6.CustomFieldConfigs.List.route", expected: 3) { Benchmark.consume(ChargebeeContracts6.CustomFieldConfigs.List.route) }
            Self.record("ChargebeeContracts6.ItemFamilies.Delete.route", expected: 3) { Benchmark.consume(ChargebeeContracts6.ItemFamilies.Delete.route) }
            Self.record("ChargebeeContracts6.ItemFamilies.List.route", expected: 2) { Benchmark.consume(ChargebeeContracts6.ItemFamilies.List.route) }
            Self.record("ChargebeeContracts6.ItemFamilies.Create.route", expected: 2) { Benchmark.consume(ChargebeeContracts6.ItemFamilies.Create.route) }
            Self.record("ChargebeeContracts6.ItemFamilies.Get.route", expected: 2) { Benchmark.consume(ChargebeeContracts6.ItemFamilies.Get.route) }
            Self.record("ChargebeeContracts6.ItemFamilies.Update.route", expected: 2) { Benchmark.consume(ChargebeeContracts6.ItemFamilies.Update.route) }
            Self.record("ChargebeeContracts6.Products.Variants.List.route", expected: 3) { Benchmark.consume(ChargebeeContracts6.Products.Variants.List.route) }
            Self.record("ChargebeeContracts6.Products.Variants.Create.route", expected: 3) { Benchmark.consume(ChargebeeContracts6.Products.Variants.Create.route) }
            Self.record("ChargebeeContracts6.Products.Get.route", expected: 2) { Benchmark.consume(ChargebeeContracts6.Products.Get.route) }
            Self.record("ChargebeeContracts6.Products.Update.route", expected: 2) { Benchmark.consume(ChargebeeContracts6.Products.Update.route) }
            Self.record("ChargebeeContracts6.Products.Delete.route", expected: 3) { Benchmark.consume(ChargebeeContracts6.Products.Delete.route) }
            Self.record("ChargebeeContracts6.Products.UpdateOptions.route", expected: 3) { Benchmark.consume(ChargebeeContracts6.Products.UpdateOptions.route) }
            Self.record("ChargebeeContracts6.Products.List.route", expected: 2) { Benchmark.consume(ChargebeeContracts6.Products.List.route) }
            Self.record("ChargebeeContracts6.Products.Create.route", expected: 2) { Benchmark.consume(ChargebeeContracts6.Products.Create.route) }
            Self.record("ChargebeeContracts6.Variants.Get.route", expected: 2) { Benchmark.consume(ChargebeeContracts6.Variants.Get.route) }
            Self.record("ChargebeeContracts6.Variants.Update.route", expected: 2) { Benchmark.consume(ChargebeeContracts6.Variants.Update.route) }
            Self.record("ChargebeeContracts6.Variants.Delete.route", expected: 3) { Benchmark.consume(ChargebeeContracts6.Variants.Delete.route) }
            Self.record("ChargebeeContracts6.Items.AttachedItems.List.route", expected: 3) { Benchmark.consume(ChargebeeContracts6.Items.AttachedItems.List.route) }
            Self.record("ChargebeeContracts6.Items.AttachedItems.Create.route", expected: 3) { Benchmark.consume(ChargebeeContracts6.Items.AttachedItems.Create.route) }
            Self.record("ChargebeeContracts6.Items.ItemEntitlements.List.route", expected: 3) { Benchmark.consume(ChargebeeContracts6.Items.ItemEntitlements.List.route) }
            Self.record("ChargebeeContracts6.Items.ItemEntitlements.Create.route", expected: 3) { Benchmark.consume(ChargebeeContracts6.Items.ItemEntitlements.Create.route) }
            Self.record("ChargebeeContracts6.Items.List.route", expected: 2) { Benchmark.consume(ChargebeeContracts6.Items.List.route) }
            Self.record("ChargebeeContracts6.Items.Create.route", expected: 2) { Benchmark.consume(ChargebeeContracts6.Items.Create.route) }
            Self.record("ChargebeeContracts6.Items.Delete.route", expected: 3) { Benchmark.consume(ChargebeeContracts6.Items.Delete.route) }
            Self.record("ChargebeeContracts6.Items.Get.route", expected: 2) { Benchmark.consume(ChargebeeContracts6.Items.Get.route) }
            Self.record("ChargebeeContracts6.Items.Update.route", expected: 2) { Benchmark.consume(ChargebeeContracts6.Items.Update.route) }
            Self.record("ChargebeeContracts6.PriceVariants.Delete.route", expected: 3) { Benchmark.consume(ChargebeeContracts6.PriceVariants.Delete.route) }
            Self.record("ChargebeeContracts6.PriceVariants.List.route", expected: 2) { Benchmark.consume(ChargebeeContracts6.PriceVariants.List.route) }
            Self.record("ChargebeeContracts6.PriceVariants.Create.route", expected: 2) { Benchmark.consume(ChargebeeContracts6.PriceVariants.Create.route) }
            Self.record("ChargebeeContracts6.PriceVariants.Get.route", expected: 2) { Benchmark.consume(ChargebeeContracts6.PriceVariants.Get.route) }
            Self.record("ChargebeeContracts6.PriceVariants.Update.route", expected: 2) { Benchmark.consume(ChargebeeContracts6.PriceVariants.Update.route) }
            Self.record("ChargebeeContracts6.ItemPrices.ApplicableItemPrices.List.route", expected: 3) { Benchmark.consume(ChargebeeContracts6.ItemPrices.ApplicableItemPrices.List.route) }
            Self.record("ChargebeeContracts6.ItemPrices.ApplicableItems.List.route", expected: 3) { Benchmark.consume(ChargebeeContracts6.ItemPrices.ApplicableItems.List.route) }
            Self.record("ChargebeeContracts6.ItemPrices.Get.route", expected: 2) { Benchmark.consume(ChargebeeContracts6.ItemPrices.Get.route) }
            Self.record("ChargebeeContracts6.ItemPrices.Update.route", expected: 2) { Benchmark.consume(ChargebeeContracts6.ItemPrices.Update.route) }
            Self.record("ChargebeeContracts6.ItemPrices.Delete.route", expected: 3) { Benchmark.consume(ChargebeeContracts6.ItemPrices.Delete.route) }
            Self.record("ChargebeeContracts6.ItemPrices.List.route", expected: 2) { Benchmark.consume(ChargebeeContracts6.ItemPrices.List.route) }
            Self.record("ChargebeeContracts6.ItemPrices.Create.route", expected: 2) { Benchmark.consume(ChargebeeContracts6.ItemPrices.Create.route) }
            Self.record("ChargebeeContracts6.ItemPrices.DifferentialPrices.route", expected: 3) { Benchmark.consume(ChargebeeContracts6.ItemPrices.DifferentialPrices.route) }
            Self.record("ChargebeeContracts6.AttachedItems.Get.route", expected: 2) { Benchmark.consume(ChargebeeContracts6.AttachedItems.Get.route) }
            Self.record("ChargebeeContracts6.AttachedItems.Update.route", expected: 2) { Benchmark.consume(ChargebeeContracts6.AttachedItems.Update.route) }
            Self.record("ChargebeeContracts6.AttachedItems.Delete.route", expected: 3) { Benchmark.consume(ChargebeeContracts6.AttachedItems.Delete.route) }
            Self.record("ChargebeeContracts6.DifferentialPrices.Delete.route", expected: 4) { Benchmark.consume(ChargebeeContracts6.DifferentialPrices.Delete.route) }
            Self.record("ChargebeeContracts6.DifferentialPrices.List.route", expected: 3) { Benchmark.consume(ChargebeeContracts6.DifferentialPrices.List.route) }
            Self.record("ChargebeeContracts6.DifferentialPrices.Get.route", expected: 3) { Benchmark.consume(ChargebeeContracts6.DifferentialPrices.Get.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("ChargebeeContracts6.DifferentialPrices.Update.route", expected: 3) { Benchmark.consume(ChargebeeContracts6.DifferentialPrices.Update.route) }
            Self.record("ChargebeeContracts6.PriceRamps.List.route", expected: 2) { Benchmark.consume(ChargebeeContracts6.PriceRamps.List.route) }
            Self.record("ChargebeeContracts6.PriceRamps.Create.route", expected: 2) { Benchmark.consume(ChargebeeContracts6.PriceRamps.Create.route) }
            Self.record("ChargebeeContracts6.PriceRamps.Delete.route", expected: 3) { Benchmark.consume(ChargebeeContracts6.PriceRamps.Delete.route) }
            Self.record("ChargebeeContracts6.PriceRamps.Get.route", expected: 2) { Benchmark.consume(ChargebeeContracts6.PriceRamps.Get.route) }
            Self.record("ChargebeeContracts6.PriceRamps.Update.route", expected: 2) { Benchmark.consume(ChargebeeContracts6.PriceRamps.Update.route) }
            Self.record("ChargebeeContracts6.Configurations.Get.route", expected: 2) { Benchmark.consume(ChargebeeContracts6.Configurations.Get.route) }
            Self.record("ChargebeeContracts6.Features.ItemEntitlements.List.route", expected: 3) { Benchmark.consume(ChargebeeContracts6.Features.ItemEntitlements.List.route) }
            Self.record("ChargebeeContracts6.Features.ItemEntitlements.Create.route", expected: 3) { Benchmark.consume(ChargebeeContracts6.Features.ItemEntitlements.Create.route) }
            Self.record("ChargebeeContracts6.Features.List.route", expected: 2) { Benchmark.consume(ChargebeeContracts6.Features.List.route) }
            Self.record("ChargebeeContracts6.Features.Create.route", expected: 2) { Benchmark.consume(ChargebeeContracts6.Features.Create.route) }
            Self.record("ChargebeeContracts6.Features.Delete.route", expected: 3) { Benchmark.consume(ChargebeeContracts6.Features.Delete.route) }
            Self.record("ChargebeeContracts6.Features.Get.route", expected: 2) { Benchmark.consume(ChargebeeContracts6.Features.Get.route) }
            Self.record("ChargebeeContracts6.Features.Update.route", expected: 2) { Benchmark.consume(ChargebeeContracts6.Features.Update.route) }
            Self.record("ChargebeeContracts6.Features.ArchiveCommand.route", expected: 3) { Benchmark.consume(ChargebeeContracts6.Features.ArchiveCommand.route) }
            Self.record("ChargebeeContracts6.Features.ActivateCommand.route", expected: 3) { Benchmark.consume(ChargebeeContracts6.Features.ActivateCommand.route) }
            Self.record("ChargebeeContracts6.Features.ReactivateCommand.route", expected: 3) { Benchmark.consume(ChargebeeContracts6.Features.ReactivateCommand.route) }
            Self.record("ChargebeeContracts6.CreditUnits.List.route", expected: 2) { Benchmark.consume(ChargebeeContracts6.CreditUnits.List.route) }
            Self.record("ChargebeeContracts6.CreditUnits.Create.route", expected: 2) { Benchmark.consume(ChargebeeContracts6.CreditUnits.Create.route) }
            Self.record("ChargebeeContracts6.CreditUnits.ArchiveCommand.route", expected: 3) { Benchmark.consume(ChargebeeContracts6.CreditUnits.ArchiveCommand.route) }
            Self.record("ChargebeeContracts6.CreditUnits.Update.route", expected: 2) { Benchmark.consume(ChargebeeContracts6.CreditUnits.Update.route) }
            Self.record("ChargebeeContracts6.CreditUnits.ReactivateCommand.route", expected: 3) { Benchmark.consume(ChargebeeContracts6.CreditUnits.ReactivateCommand.route) }
        }
    }
#endif
