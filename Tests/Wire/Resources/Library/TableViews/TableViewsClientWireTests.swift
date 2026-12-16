import Foundation
import Testing
import Chrt

@Suite("TableViewsClient Wire Tests") struct TableViewsClientWireTests {
    @Test func createV11() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "_id": "_id",
                  "ag_grid_column_state": [
                    {
                      "aggFunc": "aggFunc",
                      "colId": "colId",
                      "flex": 1.1,
                      "hide": true,
                      "pinned": "left",
                      "pivot": true,
                      "pivotIndex": 1,
                      "rowGroup": true,
                      "rowGroupIndex": 1,
                      "sort": "asc",
                      "sortIndex": 1,
                      "width": 1.1
                    }
                  ],
                  "created_at_timestamp": "2024-01-15T09:30:00Z",
                  "created_by_user_id": "created_by_user_id",
                  "description": "description",
                  "last_edited_at_timestamp": "2024-01-15T09:30:00Z",
                  "last_edited_by_user_id": "last_edited_by_user_id",
                  "name": "name",
                  "org_id": "org_id",
                  "query_params": [
                    {
                      "key": "key",
                      "value": "value"
                    }
                  ],
                  "schema_version": 1,
                  "table": "orders_for_shipper_operators"
                }
                """#.utf8
            )
        )
        let client = ChrtClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = TableView1(
            id: "_id",
            agGridColumnState: Optional([
                TableViewAgGridColumnState1(
                    aggFunc: Optional("aggFunc"),
                    colId: "colId",
                    flex: Optional(1.1),
                    hide: Optional(true),
                    pinned: Optional(Pinned.left),
                    pivot: Optional(true),
                    pivotIndex: Optional(1),
                    rowGroup: Optional(true),
                    rowGroupIndex: Optional(1),
                    sort: Optional(Sort.asc),
                    sortIndex: Optional(1),
                    width: Optional(1.1)
                )
            ]),
            createdAtTimestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            createdByUserId: "created_by_user_id",
            description: Optional("description"),
            lastEditedAtTimestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            lastEditedByUserId: "last_edited_by_user_id",
            name: "name",
            orgId: "org_id",
            queryParams: Optional([
                TableViewQueryParam1(
                    key: "key",
                    value: "value"
                )
            ]),
            schemaVersion: 1,
            table: TableViewTableEnum1.ordersForShipperOperators
        )
        let response = try await client.library.tableViews.createV1(
            request: .init(
                name: "name",
                schemaVersion: 1,
                table: .ordersForShipperOperators
            ),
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
        let response = try await client.library.tableViews.deleteV1(
            tableViewId: "table_view_id",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func listV11() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "items": [
                    {
                      "_id": "_id",
                      "ag_grid_column_state": [
                        {
                          "colId": "colId"
                        }
                      ],
                      "created_at_timestamp": "2024-01-15T09:30:00Z",
                      "created_by_user_id": "created_by_user_id",
                      "description": "description",
                      "last_edited_at_timestamp": "2024-01-15T09:30:00Z",
                      "last_edited_by_user_id": "last_edited_by_user_id",
                      "name": "name",
                      "org_id": "org_id",
                      "query_params": [
                        {
                          "key": "key",
                          "value": "value"
                        }
                      ],
                      "schema_version": 1,
                      "table": "orders_for_shipper_operators"
                    }
                  ],
                  "total_count": 1
                }
                """#.utf8
            )
        )
        let client = ChrtClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = TableViewListRes(
            items: [
                TableView1(
                    id: "_id",
                    agGridColumnState: Optional([
                        TableViewAgGridColumnState1(
                            colId: "colId"
                        )
                    ]),
                    createdAtTimestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                    createdByUserId: "created_by_user_id",
                    description: Optional("description"),
                    lastEditedAtTimestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                    lastEditedByUserId: "last_edited_by_user_id",
                    name: "name",
                    orgId: "org_id",
                    queryParams: Optional([
                        TableViewQueryParam1(
                            key: "key",
                            value: "value"
                        )
                    ]),
                    schemaVersion: 1,
                    table: TableViewTableEnum1.ordersForShipperOperators
                )
            ],
            totalCount: 1
        )
        let response = try await client.library.tableViews.listV1(
            sortBy: .name,
            sortOrder: .asc,
            page: 1,
            pageSize: 1,
            filterTable: [
                .ordersForShipperOperators
            ],
            filterCreatedByUserId: "filter_created_by_user_id",
            filterLastEditedByUserId: "filter_last_edited_by_user_id",
            filterCreatedAtTimestampGte: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            filterCreatedAtTimestampLte: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            filterLastEditedAtTimestampGte: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            filterLastEditedAtTimestampLte: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func updateV11() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "_id": "_id",
                  "ag_grid_column_state": [
                    {
                      "aggFunc": "aggFunc",
                      "colId": "colId",
                      "flex": 1.1,
                      "hide": true,
                      "pinned": "left",
                      "pivot": true,
                      "pivotIndex": 1,
                      "rowGroup": true,
                      "rowGroupIndex": 1,
                      "sort": "asc",
                      "sortIndex": 1,
                      "width": 1.1
                    }
                  ],
                  "created_at_timestamp": "2024-01-15T09:30:00Z",
                  "created_by_user_id": "created_by_user_id",
                  "description": "description",
                  "last_edited_at_timestamp": "2024-01-15T09:30:00Z",
                  "last_edited_by_user_id": "last_edited_by_user_id",
                  "name": "name",
                  "org_id": "org_id",
                  "query_params": [
                    {
                      "key": "key",
                      "value": "value"
                    }
                  ],
                  "schema_version": 1,
                  "table": "orders_for_shipper_operators"
                }
                """#.utf8
            )
        )
        let client = ChrtClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = TableView1(
            id: "_id",
            agGridColumnState: Optional([
                TableViewAgGridColumnState1(
                    aggFunc: Optional("aggFunc"),
                    colId: "colId",
                    flex: Optional(1.1),
                    hide: Optional(true),
                    pinned: Optional(Pinned.left),
                    pivot: Optional(true),
                    pivotIndex: Optional(1),
                    rowGroup: Optional(true),
                    rowGroupIndex: Optional(1),
                    sort: Optional(Sort.asc),
                    sortIndex: Optional(1),
                    width: Optional(1.1)
                )
            ]),
            createdAtTimestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            createdByUserId: "created_by_user_id",
            description: Optional("description"),
            lastEditedAtTimestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            lastEditedByUserId: "last_edited_by_user_id",
            name: "name",
            orgId: "org_id",
            queryParams: Optional([
                TableViewQueryParam1(
                    key: "key",
                    value: "value"
                )
            ]),
            schemaVersion: 1,
            table: TableViewTableEnum1.ordersForShipperOperators
        )
        let response = try await client.library.tableViews.updateV1(
            tableViewId: "table_view_id",
            request: .init(),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func getV11() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "_id": "_id",
                  "ag_grid_column_state": [
                    {
                      "aggFunc": "aggFunc",
                      "colId": "colId",
                      "flex": 1.1,
                      "hide": true,
                      "pinned": "left",
                      "pivot": true,
                      "pivotIndex": 1,
                      "rowGroup": true,
                      "rowGroupIndex": 1,
                      "sort": "asc",
                      "sortIndex": 1,
                      "width": 1.1
                    }
                  ],
                  "created_at_timestamp": "2024-01-15T09:30:00Z",
                  "created_by_user_id": "created_by_user_id",
                  "description": "description",
                  "last_edited_at_timestamp": "2024-01-15T09:30:00Z",
                  "last_edited_by_user_id": "last_edited_by_user_id",
                  "name": "name",
                  "org_id": "org_id",
                  "query_params": [
                    {
                      "key": "key",
                      "value": "value"
                    }
                  ],
                  "schema_version": 1,
                  "table": "orders_for_shipper_operators"
                }
                """#.utf8
            )
        )
        let client = ChrtClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = TableView1(
            id: "_id",
            agGridColumnState: Optional([
                TableViewAgGridColumnState1(
                    aggFunc: Optional("aggFunc"),
                    colId: "colId",
                    flex: Optional(1.1),
                    hide: Optional(true),
                    pinned: Optional(Pinned.left),
                    pivot: Optional(true),
                    pivotIndex: Optional(1),
                    rowGroup: Optional(true),
                    rowGroupIndex: Optional(1),
                    sort: Optional(Sort.asc),
                    sortIndex: Optional(1),
                    width: Optional(1.1)
                )
            ]),
            createdAtTimestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            createdByUserId: "created_by_user_id",
            description: Optional("description"),
            lastEditedAtTimestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            lastEditedByUserId: "last_edited_by_user_id",
            name: "name",
            orgId: "org_id",
            queryParams: Optional([
                TableViewQueryParam1(
                    key: "key",
                    value: "value"
                )
            ]),
            schemaVersion: 1,
            table: TableViewTableEnum1.ordersForShipperOperators
        )
        let response = try await client.library.tableViews.getV1(
            tableViewId: "table_view_id",
            table: .ordersForShipperOperators,
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }
}