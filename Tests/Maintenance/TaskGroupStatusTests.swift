import Chrt
import Foundation
import Testing

struct TaskGroupStatusTests {
    // The generator preview supplies the enum from its input OpenAPI document.
    @Test(.enabled(if: ProcessInfo.processInfo.environment["TASK_GROUP_STATUS_SCHEMA"] != nil))
    func knownStatusesMatchGeneratorSchema() throws {
        let schema = try #require(ProcessInfo.processInfo.environment["TASK_GROUP_STATUS_SCHEMA"])
        let expected = try JSONDecoder().decode([String].self, from: Data(schema.utf8))
        #expect(Set(TaskGroupStatusEnum1.allCases.map(\.rawValue)) == Set(expected))
    }

    @Test func orderDetailsRetainUnrecognizedStatus() throws {
        let wire = Data(#"{"task_group_id":"tg_123","task_group_type":"cargo_on_flight","status":"awaiting_transfer"}"#.utf8)
        let order = try JSONDecoder().decode(OrderTaskGroupSharedDetails1.self, from: wire)
        #expect(order.status == .unknown("awaiting_transfer"))
        let encoded = try JSONEncoder().encode(order)
        let fields = try JSONDecoder().decode([String: String].self, from: encoded)
        #expect(fields["status"] == "awaiting_transfer")
    }

    @Test func knownAndFutureStatusesRoundTripAsStrings() throws {
        let wire = Data(#"["draft","staged","in_progress","completed","skipped","cancelled","exception","awaiting_雪",""]"#.utf8)
        let known: [TaskGroupStatusEnum1] = [
            .draft, .staged, .inProgress, .completed, .skipped, .cancelled, .exception,
        ]
        let decoded = try JSONDecoder().decode([TaskGroupStatusEnum1].self, from: wire)
        #expect(decoded == known + [.unknown("awaiting_雪"), .unknown("")])
        let encoded = try JSONEncoder().encode(decoded)
        #expect(try JSONDecoder().decode([String].self, from: encoded) == JSONDecoder().decode([String].self, from: wire))
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(TaskGroupStatusEnum1.self, from: Data("42".utf8))
        }
    }
}
