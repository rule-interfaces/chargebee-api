public import Chargebee_Types_1
public import JSON
public import JSON_Macros

extension Chargebee {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Pc2Migration: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var status: Chargebee.Pc2Migration.Status
        public var startedAt: Int64
        public var currentAction: Chargebee.Pc2Migration.CurrentAction?
        public var statusDetails: String?
        public var errorDetails: String?
        public var apiHitCount: Int32?
        public var isInternalMigration: Bool?
        public var isIdProcessorApplicable: Bool?
        public var isAttachedItemProcessorApplicable: Bool?
        public var startedBy: String?
        public var dataTransferStartedBy: String?
        public var migrationCompletedBy: String?
        public var dataTransferCompletedAt: Int64?
        public var migrationCompletedAt: Int64?

        public init(
            id: String,
            status: Chargebee.Pc2Migration.Status,
            startedAt: Int64,
            currentAction: Chargebee.Pc2Migration.CurrentAction? = nil,
            statusDetails: String? = nil,
            errorDetails: String? = nil,
            apiHitCount: Int32? = nil,
            isInternalMigration: Bool? = nil,
            isIdProcessorApplicable: Bool? = nil,
            isAttachedItemProcessorApplicable: Bool? = nil,
            startedBy: String? = nil,
            dataTransferStartedBy: String? = nil,
            migrationCompletedBy: String? = nil,
            dataTransferCompletedAt: Int64? = nil,
            migrationCompletedAt: Int64? = nil
        ) {
            self.id = id
            self.status = status
            self.startedAt = startedAt
            self.currentAction = currentAction
            self.statusDetails = statusDetails
            self.errorDetails = errorDetails
            self.apiHitCount = apiHitCount
            self.isInternalMigration = isInternalMigration
            self.isIdProcessorApplicable = isIdProcessorApplicable
            self.isAttachedItemProcessorApplicable = isAttachedItemProcessorApplicable
            self.startedBy = startedBy
            self.dataTransferStartedBy = dataTransferStartedBy
            self.migrationCompletedBy = migrationCompletedBy
            self.dataTransferCompletedAt = dataTransferCompletedAt
            self.migrationCompletedAt = migrationCompletedAt
        }
    }
}

extension Chargebee.Pc2Migration.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "initiated": .initiated
            case "data_transfer_started": .dataTransferStarted
            case "data_transfer_completed": .dataTransferCompleted
            case "migration_completed": .migrationCompleted
            case "failed": .failed
            case "draft_items_step_1_started": .draftItemsStep1Started
            case "draft_items_step_1_completed": .draftItemsStep1Completed
            case "draft_item_families_step_2_completed": .draftItemFamiliesStep2Completed
            case "id_correction_step_3_completed": .idCorrectionStep3Completed
            case "pc1_to_draft_model_started": .pc1ToDraftModelStarted
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .initiated: "initiated"
        case .dataTransferStarted: "data_transfer_started"
        case .dataTransferCompleted: "data_transfer_completed"
        case .migrationCompleted: "migration_completed"
        case .failed: "failed"
        case .draftItemsStep1Started: "draft_items_step_1_started"
        case .draftItemsStep1Completed: "draft_items_step_1_completed"
        case .draftItemFamiliesStep2Completed: "draft_item_families_step_2_completed"
        case .idCorrectionStep3Completed: "id_correction_step_3_completed"
        case .pc1ToDraftModelStarted: "pc1_to_draft_model_started"
        case .other(let value): value
        }
    }
}

extension Chargebee.Pc2Migration.CurrentAction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "prepare_draft_data": .prepareDraftData
            case "autocorrect_invalid_and_duplicate_ids": .autocorrectInvalidAndDuplicateIds
            case "enable_site_settings": .enableSiteSettings
            case "transfer_custom_field": .transferCustomField
            case "transfer_item_family": .transferItemFamily
            case "transfer_item": .transferItem
            case "migrate_subscription_item_tiers": .migrateSubscriptionItemTiers
            case "migrate_coupon_non_specific": .migrateCouponNonSpecific
            case "transfer_coupon": .transferCoupon
            case "enable_pc2_site_setting": .enablePc2SiteSetting
            case "no_pending_action": .noPendingAction
            case "contact_support": .contactSupport
            case "clear_sandbox_stale_ms_data": .clearSandboxStaleMsData
            case "transfer_attached_item": .transferAttachedItem
            case "map_pc1_data_to_draft_items": .mapPc1DataToDraftItems
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .prepareDraftData: "prepare_draft_data"
        case .autocorrectInvalidAndDuplicateIds: "autocorrect_invalid_and_duplicate_ids"
        case .enableSiteSettings: "enable_site_settings"
        case .transferCustomField: "transfer_custom_field"
        case .transferItemFamily: "transfer_item_family"
        case .transferItem: "transfer_item"
        case .migrateSubscriptionItemTiers: "migrate_subscription_item_tiers"
        case .migrateCouponNonSpecific: "migrate_coupon_non_specific"
        case .transferCoupon: "transfer_coupon"
        case .enablePc2SiteSetting: "enable_pc2_site_setting"
        case .noPendingAction: "no_pending_action"
        case .contactSupport: "contact_support"
        case .clearSandboxStaleMsData: "clear_sandbox_stale_ms_data"
        case .transferAttachedItem: "transfer_attached_item"
        case .mapPc1DataToDraftItems: "map_pc1_data_to_draft_items"
        case .other(let value): value
        }
    }
}

extension Chargebee.Pc2Migration {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case initiated
        case dataTransferStarted
        case dataTransferCompleted
        case migrationCompleted
        case failed
        case draftItemsStep1Started
        case draftItemsStep1Completed
        case draftItemFamiliesStep2Completed
        case idCorrectionStep3Completed
        case pc1ToDraftModelStarted
        case other(String)
    }
}

extension Chargebee.Pc2Migration {
    public enum CurrentAction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case prepareDraftData
        case autocorrectInvalidAndDuplicateIds
        case enableSiteSettings
        case transferCustomField
        case transferItemFamily
        case transferItem
        case migrateSubscriptionItemTiers
        case migrateCouponNonSpecific
        case transferCoupon
        case enablePc2SiteSetting
        case noPendingAction
        case contactSupport
        case clearSandboxStaleMsData
        case transferAttachedItem
        case mapPc1DataToDraftItems
        case other(String)
    }
}
