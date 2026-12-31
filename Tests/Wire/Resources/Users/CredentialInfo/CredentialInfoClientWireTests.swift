import Foundation
import Testing
import Chrt

@Suite("CredentialInfoClient Wire Tests") struct CredentialInfoClientWireTests {
    @Test func getV11() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "caller": {
                    "credential": "credential",
                    "credential_type": "session_jwt",
                    "internal_delegation_origin": "temporal_worker",
                    "internal_delegation_system": "shipping_integrations_sync",
                    "org_id": "org_id",
                    "org_role": "owner",
                    "org_subscription": true,
                    "org_type": "provider",
                    "user_email": "user_email",
                    "user_id": "user_id"
                  },
                  "credential_type": "session_jwt",
                  "raw_claims": {
                    "key": "value"
                  }
                }
                """#.utf8
            )
        )
        let client = ChrtClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = CredentialInfoRes(
            caller: Caller(
                credential: Optional("credential"),
                credentialType: CallerCredentialTypeEnum.sessionJwt,
                internalDelegationOrigin: Optional(InternalDelegationOriginEnum.temporalWorker),
                internalDelegationSystem: Optional(.shippingIntegrationsSync),
                orgId: "org_id",
                orgRole: Optional(OrgRoleEnum.owner),
                orgSubscription: Optional(true),
                orgType: Optional(OrgTypeEnum.provider),
                userEmail: Optional("user_email"),
                userId: "user_id"
            ),
            credentialType: CallerCredentialTypeEnum.sessionJwt,
            rawClaims: [
                "key": JSONValue.string("value")
            ]
        )
        let response = try await client.users.credentialInfo.getV1(requestOptions: RequestOptions(additionalHeaders: stub.headers))
        try #require(response == expectedResponse)
    }
}