// using { API_BUSINESS_PARTNER as abp } from './external/API_BUSINESS_PARTNER.csn';

// service BusinessService {

//     entity A_BusinessPartner as projection on abp.A_BusinessPartner {
//         key BusinessPartner,
//         Customer,
//         BusinessPartnerFullName,
//         BusinessPartnerGrouping,
//         BusinessPartnerUUID,
//         OrganizationBPName1,
//         NameCountry,
        
//     }
// }

using { sap.ui.riskmanagement as db } from '../db/schema';

@path: 'service/risk'
service RiskService {

   entity Risks as projection on db.Risks;
    entity Mitigations as projection on db.Mitigations;
    entity Suppliers as projection on db.Suppliers;
}

