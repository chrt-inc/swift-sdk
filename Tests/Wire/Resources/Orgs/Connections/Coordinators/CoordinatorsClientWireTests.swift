import Foundation
import Testing
import Chrt

@Suite("CoordinatorsClient Wire Tests") struct CoordinatorsClientWireTests {
    @Test func typeaheadV11() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                [
                  {
                    "type": "name",
                    "values": [
                      {
                        "connection_ids": [
                          "connection_ids"
                        ],
                        "off_chrt_org_data_ids": [
                          "off_chrt_org_data_ids"
                        ],
                        "org_ids": [
                          "org_ids"
                        ],
                        "value": "value"
                      }
                    ]
                  }
                ]
                """#.utf8
            )
        )
        let client = ChrtClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = [
            ConnectionTypeaheadResult(
                type: .name,
                values: [
                    ConnectionTypeaheadValue(
                        connectionIds: [
                            "connection_ids"
                        ],
                        offChrtOrgDataIds: [
                            "off_chrt_org_data_ids"
                        ],
                        orgIds: [
                            "org_ids"
                        ],
                        value: "value"
                    )
                ]
            )
        ]
        let response = try await client.orgs.connections.coordinators.typeaheadV1(
            query: "query",
            limit: 1,
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }
}