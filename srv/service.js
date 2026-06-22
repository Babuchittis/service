// const cds = require('@sap/cds');

// module.exports = cds.service.impl(async function() {
//     // Connect to the external service defined in your package.json
//     const bp = await cds.connect.to('API_BUSINESS_PARTNER');

//     // Delegate the READ request to the external service
//     this.on('READ', 'A_BusinessPartner', async req => {
//         return bp.run(req.query);
//     });
// });

const cds = require('@sap/cds');
module.exports = async function(srv) {
    const remoteservice = await cds.connect.to('API_BUSINESS_PARTNER');

    srv.on('READ', 'Suppliers', async req => {
        return remoteservice.run(req.query);
    });
};