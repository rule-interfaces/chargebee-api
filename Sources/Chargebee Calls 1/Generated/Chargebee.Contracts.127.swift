public import Chargebee_Contracts_7
public import Coder
public import Email

extension Chargebee.Path {
    public struct CsvTaxRules: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var csvTaxRules: Chargebee.Path.CsvTaxRules { .init(contract: contract) }
}

extension Chargebee.Path.CsvTaxRules {
    public func create(
        taxProfileName: String? = nil,
        country: String? = nil,
        state: String? = nil,
        zipCode: String? = nil,
        zipCodeStart: Int32? = nil,
        zipCodeEnd: Int32? = nil,
        tax1Name: String? = nil,
        tax1Rate: Double? = nil,
        tax1JurisType: ChargebeeContracts7.CsvTaxRules.Request.Create.Tax1JurisType? = nil,
        tax1JurisName: String? = nil,
        tax1JurisCode: String? = nil,
        tax2Name: String? = nil,
        tax2Rate: Double? = nil,
        tax2JurisType: ChargebeeContracts7.CsvTaxRules.Request.Create.Tax2JurisType? = nil,
        tax2JurisName: String? = nil,
        tax2JurisCode: String? = nil,
        tax3Name: String? = nil,
        tax3Rate: Double? = nil,
        tax3JurisType: ChargebeeContracts7.CsvTaxRules.Request.Create.Tax3JurisType? = nil,
        tax3JurisName: String? = nil,
        tax3JurisCode: String? = nil,
        tax4Name: String? = nil,
        tax4Rate: Double? = nil,
        tax4JurisType: ChargebeeContracts7.CsvTaxRules.Request.Create.Tax4JurisType? = nil,
        tax4JurisName: String? = nil,
        tax4JurisCode: String? = nil,
        serviceType: ChargebeeContracts7.CsvTaxRules.Request.Create.ServiceType? = nil,
        timeZone: String? = nil,
        validFrom: Int64? = nil,
        validTill: Int64? = nil,
        overwrite: Bool? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts7.CsvTaxRules.Reply.Create {
        try await self.contract.csvTaxRules.create(
            ChargebeeContracts7.CsvTaxRules.Request.CreateHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts7.CsvTaxRules.Request.Create(
                taxProfileName: taxProfileName,
                country: country,
                state: state,
                zipCode: zipCode,
                zipCodeStart: zipCodeStart,
                zipCodeEnd: zipCodeEnd,
                tax1Name: tax1Name,
                tax1Rate: tax1Rate,
                tax1JurisType: tax1JurisType,
                tax1JurisName: tax1JurisName,
                tax1JurisCode: tax1JurisCode,
                tax2Name: tax2Name,
                tax2Rate: tax2Rate,
                tax2JurisType: tax2JurisType,
                tax2JurisName: tax2JurisName,
                tax2JurisCode: tax2JurisCode,
                tax3Name: tax3Name,
                tax3Rate: tax3Rate,
                tax3JurisType: tax3JurisType,
                tax3JurisName: tax3JurisName,
                tax3JurisCode: tax3JurisCode,
                tax4Name: tax4Name,
                tax4Rate: tax4Rate,
                tax4JurisType: tax4JurisType,
                tax4JurisName: tax4JurisName,
                tax4JurisCode: tax4JurisCode,
                serviceType: serviceType,
                timeZone: timeZone,
                validFrom: validFrom,
                validTill: validTill,
                overwrite: overwrite
            )
        )
    }
}
