public import Chargebee_Contracts_1
public import Chargebee_Contracts_2
public import Chargebee_Contracts_3
public import Chargebee_Contracts_4
public import Chargebee_Contracts_5
public import Chargebee_Contracts_6
public import Chargebee_Contracts_7
public import Chargebee_Contracts_8
public import HTTP
public import HTTP_Router_Interface
public import Interface

extension ChargebeeContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var subscriptions: ChargebeeContracts1.Subscriptions { get }
            var customers: ChargebeeContracts2.Customers { get }
            var tokens: ChargebeeContracts2.Tokens { get }
            var paymentSources: ChargebeeContracts2.PaymentSources { get }
            var vaultedPaymentMethods: ChargebeeContracts2.VaultedPaymentMethods { get }
            var virtualBankAccounts: ChargebeeContracts2.VirtualBankAccounts { get }
            var cards: ChargebeeContracts2.Cards { get }
            var promotionalCredits: ChargebeeContracts3.PromotionalCredits { get }
            var gatewayRequestLogs: ChargebeeContracts3.GatewayRequestLogs { get }
            var gatewayWebhookLogs: ChargebeeContracts3.GatewayWebhookLogs { get }
            var invoices: ChargebeeContracts3.Invoices { get }
            var paymentSchedules: ChargebeeContracts3.PaymentSchedules { get }
            var creditNotes: ChargebeeContracts3.CreditNotes { get }
            var unbilledCharges: ChargebeeContracts3.UnbilledCharges { get }
            var orders: ChargebeeContracts4.Orders { get }
            var gifts: ChargebeeContracts4.Gifts { get }
            var transactions: ChargebeeContracts4.Transactions { get }
            var disputes: ChargebeeContracts4.Disputes { get }
            var hostedPages: ChargebeeContracts4.HostedPages { get }
            var estimates: ChargebeeContracts4.Estimates { get }
            var quotes: ChargebeeContracts4.Quotes { get }
            var coupons: ChargebeeContracts5.Coupons { get }
            var couponSets: ChargebeeContracts5.CouponSets { get }
            var couponCodes: ChargebeeContracts5.CouponCodes { get }
            var addresses: ChargebeeContracts5.Addresses { get }
            var usages: ChargebeeContracts5.Usages { get }
            var events: ChargebeeContracts5.Events { get }
            var comments: ChargebeeContracts5.Comments { get }
            var portalSessions: ChargebeeContracts5.PortalSessions { get }
            var siteMigrationDetails: ChargebeeContracts5.SiteMigrationDetails { get }
            var resourceMigrations: ChargebeeContracts5.ResourceMigrations { get }
            var timeMachines: ChargebeeContracts5.TimeMachines { get }
            var exports: ChargebeeContracts5.Exports { get }
            var fullExports: ChargebeeContracts6.FullExports { get }
            var paymentIntents: ChargebeeContracts6.PaymentIntents { get }
            var customFieldConfigs: ChargebeeContracts6.CustomFieldConfigs { get }
            var itemFamilies: ChargebeeContracts6.ItemFamilies { get }
            var products: ChargebeeContracts6.Products { get }
            var variants: ChargebeeContracts6.Variants { get }
            var items: ChargebeeContracts6.Items { get }
            var priceVariants: ChargebeeContracts6.PriceVariants { get }
            var itemPrices: ChargebeeContracts6.ItemPrices { get }
            var attachedItems: ChargebeeContracts6.AttachedItems { get }
            var differentialPrices: ChargebeeContracts6.DifferentialPrices { get }
            var priceRamps: ChargebeeContracts6.PriceRamps { get }
            var configurations: ChargebeeContracts6.Configurations { get }
            var features: ChargebeeContracts6.Features { get }
            var creditUnits: ChargebeeContracts6.CreditUnits { get }
            var entitlements: ChargebeeContracts7.Entitlements { get }
            var inAppSubscriptions: ChargebeeContracts7.InAppSubscriptions { get }
            var nonSubscriptions: ChargebeeContracts7.NonSubscriptions { get }
            var businessEntities: ChargebeeContracts7.BusinessEntities { get }
            var purchases: ChargebeeContracts7.Purchases { get }
            var paymentVouchers: ChargebeeContracts7.PaymentVouchers { get }
            var csvTaxRules: ChargebeeContracts7.CsvTaxRules { get }
            var organizationDetails: ChargebeeContracts7.OrganizationDetails { get }
            var preferences: ChargebeeContracts7.Preferences { get }
            var currencies: ChargebeeContracts7.Currencies { get }
            var ramps: ChargebeeContracts7.Ramps { get }
            var paymentScheduleSchemes: ChargebeeContracts7.PaymentScheduleSchemes { get }
            var pc2Migrations: ChargebeeContracts7.Pc2Migrations { get }
            var pc2MigrationItemFamilies: ChargebeeContracts7.Pc2MigrationItemFamilies { get }
            var pc2MigrationItems: ChargebeeContracts7.Pc2MigrationItems { get }
            var pc2MigrationItemPrices: ChargebeeContracts7.Pc2MigrationItemPrices { get }
            var pricingPageSessions: ChargebeeContracts7.PricingPageSessions { get }
            var sitePcMetaRecords: ChargebeeContracts7.SitePcMetaRecords { get }
            var omnichannelSubscriptions: ChargebeeContracts7.OmnichannelSubscriptions { get }
            var omnichannelSubscriptionItems: ChargebeeContracts7.OmnichannelSubscriptionItems { get }
            var recordedPurchases: ChargebeeContracts7.RecordedPurchases { get }
            var omnichannelOneTimeOrders: ChargebeeContracts7.OmnichannelOneTimeOrders { get }
            var rules: ChargebeeContracts7.Rules { get }
            var retrySegments: ChargebeeContracts7.RetrySegments { get }
            var invoiceRetryContexts: ChargebeeContracts7.InvoiceRetryContexts { get }
            var meters: ChargebeeContracts7.Meters { get }
            var usageEvents: ChargebeeContracts7.UsageEvents { get }
            var batch: ChargebeeContracts8.Batch { get }
            var meteredFeatures: ChargebeeContracts8.MeteredFeatures { get }
            var usageFiles: ChargebeeContracts8.UsageFiles { get }
            var einvoices: ChargebeeContracts8.Einvoices { get }
            var personalizedOffers: ChargebeeContracts8.PersonalizedOffers { get }
            var offerFulfillments: ChargebeeContracts8.OfferFulfillments { get }
            var offerEvents: ChargebeeContracts8.OfferEvents { get }
            var webhookEndpoints: ChargebeeContracts8.WebhookEndpoints { get }
            var businessRules: ChargebeeContracts8.BusinessRules { get }
            var businessRulesets: ChargebeeContracts8.BusinessRulesets { get }
            var alerts: ChargebeeContracts8.Alerts { get }
            var collectionsPaymentPromises: ChargebeeContracts8.CollectionsPaymentPromises { get }
            var ledgerAccountBalances: ChargebeeContracts8.LedgerAccountBalances { get }
            var ledgerOperations: ChargebeeContracts8.LedgerOperations { get }
            var grantBlocks: ChargebeeContracts8.GrantBlocks { get }
            var ledgerEntries: ChargebeeContracts8.LedgerEntries { get }
            var promotionalGrants: ChargebeeContracts8.PromotionalGrants { get }
        }
    }
}

extension ChargebeeContracts.API: HTTP.Interface {}

extension ChargebeeContracts.API {
    public typealias Subscriptions = ChargebeeContracts1.Subscriptions
}

extension ChargebeeContracts.API {
    public typealias Customers = ChargebeeContracts2.Customers
}

extension ChargebeeContracts.API {
    public typealias Tokens = ChargebeeContracts2.Tokens
}

extension ChargebeeContracts.API {
    public typealias PaymentSources = ChargebeeContracts2.PaymentSources
}

extension ChargebeeContracts.API {
    public typealias VaultedPaymentMethods = ChargebeeContracts2.VaultedPaymentMethods
}

extension ChargebeeContracts.API {
    public typealias VirtualBankAccounts = ChargebeeContracts2.VirtualBankAccounts
}

extension ChargebeeContracts.API {
    public typealias Cards = ChargebeeContracts2.Cards
}

extension ChargebeeContracts.API {
    public typealias PromotionalCredits = ChargebeeContracts3.PromotionalCredits
}

extension ChargebeeContracts.API {
    public typealias GatewayRequestLogs = ChargebeeContracts3.GatewayRequestLogs
}

extension ChargebeeContracts.API {
    public typealias GatewayWebhookLogs = ChargebeeContracts3.GatewayWebhookLogs
}

extension ChargebeeContracts.API {
    public typealias Invoices = ChargebeeContracts3.Invoices
}

extension ChargebeeContracts.API {
    public typealias PaymentSchedules = ChargebeeContracts3.PaymentSchedules
}

extension ChargebeeContracts.API {
    public typealias CreditNotes = ChargebeeContracts3.CreditNotes
}

extension ChargebeeContracts.API {
    public typealias UnbilledCharges = ChargebeeContracts3.UnbilledCharges
}

extension ChargebeeContracts.API {
    public typealias Orders = ChargebeeContracts4.Orders
}

extension ChargebeeContracts.API {
    public typealias Gifts = ChargebeeContracts4.Gifts
}

extension ChargebeeContracts.API {
    public typealias Transactions = ChargebeeContracts4.Transactions
}

extension ChargebeeContracts.API {
    public typealias Disputes = ChargebeeContracts4.Disputes
}

extension ChargebeeContracts.API {
    public typealias HostedPages = ChargebeeContracts4.HostedPages
}

extension ChargebeeContracts.API {
    public typealias Estimates = ChargebeeContracts4.Estimates
}

extension ChargebeeContracts.API {
    public typealias Quotes = ChargebeeContracts4.Quotes
}

extension ChargebeeContracts.API {
    public typealias Coupons = ChargebeeContracts5.Coupons
}

extension ChargebeeContracts.API {
    public typealias CouponSets = ChargebeeContracts5.CouponSets
}

extension ChargebeeContracts.API {
    public typealias CouponCodes = ChargebeeContracts5.CouponCodes
}

extension ChargebeeContracts.API {
    public typealias Addresses = ChargebeeContracts5.Addresses
}

extension ChargebeeContracts.API {
    public typealias Usages = ChargebeeContracts5.Usages
}

extension ChargebeeContracts.API {
    public typealias Events = ChargebeeContracts5.Events
}

extension ChargebeeContracts.API {
    public typealias Comments = ChargebeeContracts5.Comments
}

extension ChargebeeContracts.API {
    public typealias PortalSessions = ChargebeeContracts5.PortalSessions
}

extension ChargebeeContracts.API {
    public typealias SiteMigrationDetails = ChargebeeContracts5.SiteMigrationDetails
}

extension ChargebeeContracts.API {
    public typealias ResourceMigrations = ChargebeeContracts5.ResourceMigrations
}

extension ChargebeeContracts.API {
    public typealias TimeMachines = ChargebeeContracts5.TimeMachines
}

extension ChargebeeContracts.API {
    public typealias Exports = ChargebeeContracts5.Exports
}

extension ChargebeeContracts.API {
    public typealias FullExports = ChargebeeContracts6.FullExports
}

extension ChargebeeContracts.API {
    public typealias PaymentIntents = ChargebeeContracts6.PaymentIntents
}

extension ChargebeeContracts.API {
    public typealias CustomFieldConfigs = ChargebeeContracts6.CustomFieldConfigs
}

extension ChargebeeContracts.API {
    public typealias ItemFamilies = ChargebeeContracts6.ItemFamilies
}

extension ChargebeeContracts.API {
    public typealias Products = ChargebeeContracts6.Products
}

extension ChargebeeContracts.API {
    public typealias Variants = ChargebeeContracts6.Variants
}

extension ChargebeeContracts.API {
    public typealias Items = ChargebeeContracts6.Items
}

extension ChargebeeContracts.API {
    public typealias PriceVariants = ChargebeeContracts6.PriceVariants
}

extension ChargebeeContracts.API {
    public typealias ItemPrices = ChargebeeContracts6.ItemPrices
}

extension ChargebeeContracts.API {
    public typealias AttachedItems = ChargebeeContracts6.AttachedItems
}

extension ChargebeeContracts.API {
    public typealias DifferentialPrices = ChargebeeContracts6.DifferentialPrices
}

extension ChargebeeContracts.API {
    public typealias PriceRamps = ChargebeeContracts6.PriceRamps
}

extension ChargebeeContracts.API {
    public typealias Configurations = ChargebeeContracts6.Configurations
}

extension ChargebeeContracts.API {
    public typealias Features = ChargebeeContracts6.Features
}

extension ChargebeeContracts.API {
    public typealias CreditUnits = ChargebeeContracts6.CreditUnits
}

extension ChargebeeContracts.API {
    public typealias Entitlements = ChargebeeContracts7.Entitlements
}

extension ChargebeeContracts.API {
    public typealias InAppSubscriptions = ChargebeeContracts7.InAppSubscriptions
}

extension ChargebeeContracts.API {
    public typealias NonSubscriptions = ChargebeeContracts7.NonSubscriptions
}

extension ChargebeeContracts.API {
    public typealias BusinessEntities = ChargebeeContracts7.BusinessEntities
}

extension ChargebeeContracts.API {
    public typealias Purchases = ChargebeeContracts7.Purchases
}

extension ChargebeeContracts.API {
    public typealias PaymentVouchers = ChargebeeContracts7.PaymentVouchers
}

extension ChargebeeContracts.API {
    public typealias CsvTaxRules = ChargebeeContracts7.CsvTaxRules
}

extension ChargebeeContracts.API {
    public typealias OrganizationDetails = ChargebeeContracts7.OrganizationDetails
}

extension ChargebeeContracts.API {
    public typealias Preferences = ChargebeeContracts7.Preferences
}

extension ChargebeeContracts.API {
    public typealias Currencies = ChargebeeContracts7.Currencies
}

extension ChargebeeContracts.API {
    public typealias Ramps = ChargebeeContracts7.Ramps
}

extension ChargebeeContracts.API {
    public typealias PaymentScheduleSchemes = ChargebeeContracts7.PaymentScheduleSchemes
}

extension ChargebeeContracts.API {
    public typealias Pc2Migrations = ChargebeeContracts7.Pc2Migrations
}

extension ChargebeeContracts.API {
    public typealias Pc2MigrationItemFamilies = ChargebeeContracts7.Pc2MigrationItemFamilies
}

extension ChargebeeContracts.API {
    public typealias Pc2MigrationItems = ChargebeeContracts7.Pc2MigrationItems
}

extension ChargebeeContracts.API {
    public typealias Pc2MigrationItemPrices = ChargebeeContracts7.Pc2MigrationItemPrices
}

extension ChargebeeContracts.API {
    public typealias PricingPageSessions = ChargebeeContracts7.PricingPageSessions
}

extension ChargebeeContracts.API {
    public typealias SitePcMetaRecords = ChargebeeContracts7.SitePcMetaRecords
}

extension ChargebeeContracts.API {
    public typealias OmnichannelSubscriptions = ChargebeeContracts7.OmnichannelSubscriptions
}

extension ChargebeeContracts.API {
    public typealias OmnichannelSubscriptionItems = ChargebeeContracts7.OmnichannelSubscriptionItems
}

extension ChargebeeContracts.API {
    public typealias RecordedPurchases = ChargebeeContracts7.RecordedPurchases
}

extension ChargebeeContracts.API {
    public typealias OmnichannelOneTimeOrders = ChargebeeContracts7.OmnichannelOneTimeOrders
}

extension ChargebeeContracts.API {
    public typealias Rules = ChargebeeContracts7.Rules
}

extension ChargebeeContracts.API {
    public typealias RetrySegments = ChargebeeContracts7.RetrySegments
}

extension ChargebeeContracts.API {
    public typealias InvoiceRetryContexts = ChargebeeContracts7.InvoiceRetryContexts
}

extension ChargebeeContracts.API {
    public typealias Meters = ChargebeeContracts7.Meters
}

extension ChargebeeContracts.API {
    public typealias UsageEvents = ChargebeeContracts7.UsageEvents
}

extension ChargebeeContracts.API {
    public typealias Batch = ChargebeeContracts8.Batch
}

extension ChargebeeContracts.API {
    public typealias MeteredFeatures = ChargebeeContracts8.MeteredFeatures
}

extension ChargebeeContracts.API {
    public typealias UsageFiles = ChargebeeContracts8.UsageFiles
}

extension ChargebeeContracts.API {
    public typealias Einvoices = ChargebeeContracts8.Einvoices
}

extension ChargebeeContracts.API {
    public typealias PersonalizedOffers = ChargebeeContracts8.PersonalizedOffers
}

extension ChargebeeContracts.API {
    public typealias OfferFulfillments = ChargebeeContracts8.OfferFulfillments
}

extension ChargebeeContracts.API {
    public typealias OfferEvents = ChargebeeContracts8.OfferEvents
}

extension ChargebeeContracts.API {
    public typealias WebhookEndpoints = ChargebeeContracts8.WebhookEndpoints
}

extension ChargebeeContracts.API {
    public typealias BusinessRules = ChargebeeContracts8.BusinessRules
}

extension ChargebeeContracts.API {
    public typealias BusinessRulesets = ChargebeeContracts8.BusinessRulesets
}

extension ChargebeeContracts.API {
    public typealias Alerts = ChargebeeContracts8.Alerts
}

extension ChargebeeContracts.API {
    public typealias CollectionsPaymentPromises = ChargebeeContracts8.CollectionsPaymentPromises
}

extension ChargebeeContracts.API {
    public typealias LedgerAccountBalances = ChargebeeContracts8.LedgerAccountBalances
}

extension ChargebeeContracts.API {
    public typealias LedgerOperations = ChargebeeContracts8.LedgerOperations
}

extension ChargebeeContracts.API {
    public typealias GrantBlocks = ChargebeeContracts8.GrantBlocks
}

extension ChargebeeContracts.API {
    public typealias LedgerEntries = ChargebeeContracts8.LedgerEntries
}

extension ChargebeeContracts.API {
    public typealias PromotionalGrants = ChargebeeContracts8.PromotionalGrants
}
