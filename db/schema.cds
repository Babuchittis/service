namespace sap.ui.riskmanagement;
using { managed } from '@sap/cds/common';

// define local entity
entity Risks : managed {
    key ID : UUID @(Core.Computed : true);
    title  : localized String(111);
    prio: String;
    descr : localized String(1111);
    miti: Association to Mitigations;
    impact : Integer;
    criticality : Integer;
    supplierID : String;
}

entity Mitigations : managed {
    key ID : UUID @(Core.Computed : true);
    description  : localized String(111);
    owner : String;
    timeLine : String;
    risk: Association to many Risks on risk.miti = $self;
    
}

using { API_BUSINESS_PARTNER as s4 } from '../srv/external/API_BUSINESS_PARTNER';

entity Suppliers as projection on s4.A_BusinessPartner{
    key BusinessPartner as ID,    
    BusinessPartnerFullName as fullName,
    BusinessPartnerIsBlocked as isBlocked    
}
