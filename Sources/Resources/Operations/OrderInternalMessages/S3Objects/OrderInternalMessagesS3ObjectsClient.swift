import Foundation

public final class OrderInternalMessagesS3ObjectsClient: Sendable {
    private let httpClient: HTTPClient

    init(config: ClientConfig) {
        self.httpClient = HTTPClient(config: config)
    }

    /// Uploads a file to the caller's OrderInternalMessages for this order (lazy-creates the messages doc). Retains uploaded files; previews require a clean malware scan. | (UploadFile) -> (OrderInternalMessageS3ObjectMetadata1)
    ///
    /// ```swift
    /// import Foundation
    /// import Chrt
    ///
    /// private func main() async throws {
    ///     let client = ChrtClient(token: "<token>")
    ///
    ///     _ = try await client.operations.orderInternalMessages.s3Objects.addV1(
    ///         orderId: "order_id",
    ///         request: .init(file: .init(data: Data("".utf8)))
    ///     )
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func addV1(orderId: String, request: Requests.BodyPostOrderInternalMessagesS3ObjectsAddV1, requestOptions: RequestOptions? = nil) async throws -> OrderInternalMessageS3ObjectMetadata1 {
        return try await httpClient.performRequest(
            method: .post,
            path: "/operations/order_internal_messages/s3_objects/add/v1/\(orderId)",
            contentType: .multipartFormData,
            body: request.asMultipartFormData(),
            requestOptions: requestOptions,
            responseType: OrderInternalMessageS3ObjectMetadata1.self
        )
    }

    /// Transcribes an audio or video file again after its transcript failed. Returns the metadata with the new transcript, still failed if this attempt failed too. | () -> (OrderInternalMessageS3ObjectMetadata1)
    ///
    /// ```swift
    /// import Foundation
    /// import Chrt
    ///
    /// private func main() async throws {
    ///     let client = ChrtClient(token: "<token>")
    ///
    ///     _ = try await client.operations.orderInternalMessages.s3Objects.retryAudioTranscriptV1(orderInternalMessageS3ObjectMetadataId: "order_internal_message_s3_object_metadata_id")
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func retryAudioTranscriptV1(orderInternalMessageS3ObjectMetadataId: String, requestOptions: RequestOptions? = nil) async throws -> OrderInternalMessageS3ObjectMetadata1 {
        return try await httpClient.performRequest(
            method: .post,
            path: "/operations/order_internal_messages/s3_objects/audio_transcript/retry/v1/\(orderInternalMessageS3ObjectMetadataId)",
            requestOptions: requestOptions,
            responseType: OrderInternalMessageS3ObjectMetadata1.self
        )
    }

    /// Deletes an S3 object metadata and the associated S3 object from order internal messages. Only the uploader or an operator from the uploading org can delete. | () -> (bool)
    ///
    /// ```swift
    /// import Foundation
    /// import Chrt
    ///
    /// private func main() async throws {
    ///     let client = ChrtClient(token: "<token>")
    ///
    ///     _ = try await client.operations.orderInternalMessages.s3Objects.deleteV1(orderInternalMessageS3ObjectMetadataId: "order_internal_message_s3_object_metadata_id")
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func deleteV1(orderInternalMessageS3ObjectMetadataId: String, requestOptions: RequestOptions? = nil) async throws -> Bool {
        return try await httpClient.performRequest(
            method: .delete,
            path: "/operations/order_internal_messages/s3_objects/delete/v1/\(orderInternalMessageS3ObjectMetadataId)",
            requestOptions: requestOptions,
            responseType: Bool.self
        )
    }

    /// Retrieves metadata for an order internal messages S3 object. | () -> (OrderInternalMessageS3ObjectMetadata1)
    ///
    /// ```swift
    /// import Foundation
    /// import Chrt
    ///
    /// private func main() async throws {
    ///     let client = ChrtClient(token: "<token>")
    ///
    ///     _ = try await client.operations.orderInternalMessages.s3Objects.getS3ObjectMetadataV1(orderInternalMessageS3ObjectMetadataId: "order_internal_message_s3_object_metadata_id")
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func getS3ObjectMetadataV1(orderInternalMessageS3ObjectMetadataId: String, requestOptions: RequestOptions? = nil) async throws -> OrderInternalMessageS3ObjectMetadata1 {
        return try await httpClient.performRequest(
            method: .get,
            path: "/operations/order_internal_messages/s3_objects/s3_object_metadata/v1/\(orderInternalMessageS3ObjectMetadataId)",
            requestOptions: requestOptions,
            responseType: OrderInternalMessageS3ObjectMetadata1.self
        )
    }

    /// Streams an order internal messages S3 object file from storage. | () -> (binary)
    ///
    /// ```swift
    /// import Foundation
    /// import Chrt
    ///
    /// private func main() async throws {
    ///     let client = ChrtClient(token: "<token>")
    ///
    ///     _ = try await client.operations.orderInternalMessages.s3Objects.getV1(orderInternalMessageS3ObjectMetadataId: "order_internal_message_s3_object_metadata_id")
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func getV1(orderInternalMessageS3ObjectMetadataId: String, requestOptions: RequestOptions? = nil) async throws -> Data {
        return try await httpClient.performRequest(
            method: .get,
            path: "/operations/order_internal_messages/s3_objects/v1/\(orderInternalMessageS3ObjectMetadataId)",
            requestOptions: requestOptions,
            responseType: Data.self
        )
    }
}