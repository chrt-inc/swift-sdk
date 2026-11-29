import Foundation
import Testing
import Chrt

@Suite("TaskGroupsClient Wire Tests") struct TaskGroupsClientWireTests {
    @Test func addMessageV2Receipt() async throws {
        let stub = HTTPStub()
        let key = UUID().uuidString
        let responseJSON = #"{"message":"Received","message_id":"server-id","org_id":"org_1","timestamp":"2026-01-15T10:15:00Z","user_id":"user_1"}"#
        stub.setResponse(body: Data(responseJSON.utf8))
        let client = ChrtClient(baseURL: "https://api.fern.com", token: "token", urlSession: stub.urlSession)
        let body = Requests.AddMessageV2Req(message: "Received", idempotencyKey: key)
        let response = try await client.shipping.taskGroups.addMessageV2(
            taskGroupId: "group", request: body, requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        #expect(response.messageId == "server-id")
        #expect(stub.takeLastRequest()?.url?.path == "/shipping/task_groups/add_message/v2/group")
        let json = try JSONDecoder().decode([String: String].self, from: JSONEncoder().encode(body))
        #expect(json == ["message": "Received", "idempotency_key": key])
    }

    @Test func addMessageV11() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                true
                """#.utf8
            )
        )
        let client = ChrtClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = true
        let response = try await client.shipping.taskGroups.addMessageV1(
            taskGroupId: "task_group_id",
            request: .init(message: "message"),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func startV11() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                true
                """#.utf8
            )
        )
        let client = ChrtClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = true
        let response = try await client.shipping.taskGroups.startV1(
            taskGroupId: "task_group_id",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func typeaheadV11() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                [
                  {
                    "type": "order_short_id",
                    "values": [
                      {
                        "order_ids": [
                          "order_ids"
                        ],
                        "task_group_ids": [
                          "task_group_ids"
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
            TaskGroupTypeaheadResult(
                type: TaskGroupTypeaheadFieldEnum.orderShortId,
                values: [
                    TaskGroupTypeaheadValue(
                        orderIds: [
                            "order_ids"
                        ],
                        taskGroupIds: [
                            "task_group_ids"
                        ],
                        value: "value"
                    )
                ]
            )
        ]
        let response = try await client.shipping.taskGroups.typeaheadV1(
            query: "query",
            limit: 1,
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }
}