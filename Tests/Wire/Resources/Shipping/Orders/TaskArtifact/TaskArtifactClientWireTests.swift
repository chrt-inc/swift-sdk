import Foundation
import Testing
import Chrt

@Suite("TaskArtifactClient Wire Tests") struct TaskArtifactClientWireTests {
    @Test func proofCreationKeyIsTopLevelAndOptional() throws {
        let artifact = TaskArtifactClientCreate1(schemaVersion: 1, type: .image)
        let key = UUID().uuidString
        for value in [key, nil] {
            let data = try JSONEncoder().encode(Requests.OrdersAddTaskArtifactReq(taskArtifact: artifact, idempotencyKey: value))
            let object = try #require(JSONSerialization.jsonObject(with: data) as? [String: Any])
            #expect(object["idempotency_key"] as? String == value)
        }
    }

    @Test func addV11() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                string
                """#.utf8
            )
        )
        let client = ChrtClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = "string"
        let response = try await client.shipping.orders.taskArtifact.addV1(
            taskId: "task_id",
            request: .init(taskArtifact: TaskArtifactClientCreate1(
                schemaVersion: 1,
                type: .image
            )),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func deleteV11() async throws -> Void {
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
        let response = try await client.shipping.orders.taskArtifact.deleteV1(
            taskArtifactId: "task_artifact_id",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }
}