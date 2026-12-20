import Foundation
import Testing
import Chrt

@Suite("OrdersClient Wire Tests") struct OrdersClientWireTests {
    @Test func listAwbBillingForCoordinatorOperatorsV11() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "items": [
                    {
                      "awb_number": "awb_number",
                      "completed_at_timestamp": "2024-01-15T09:30:00Z",
                      "last_delivery_task_completed_at_timestamp": "2024-01-15T09:30:00Z",
                      "order_id": "order_id",
                      "order_short_id": "1234-5678",
                      "order_status": "draft",
                      "task_group_id": "task_group_id",
                      "task_group_short_id": "123-456-789",
                      "task_group_type": "chrt_ground_provider"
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
        let expectedResponse = OrderAwbBillingListRes(
            items: Optional([
                OrderAwbBillingListItem1(
                    awbNumber: "awb_number",
                    completedAtTimestamp: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    lastDeliveryTaskCompletedAtTimestamp: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    orderId: "order_id",
                    orderShortId: "1234-5678",
                    orderStatus: OrderStatusEnum1.draft,
                    taskGroupId: "task_group_id",
                    taskGroupShortId: "123-456-789",
                    taskGroupType: TaskGroupTypeEnum1.chrtGroundProvider
                )
            ]),
            totalCount: 1
        )
        let response = try await client.billingNew.orders.listAwbBillingForCoordinatorOperatorsV1(
            page: 1,
            pageSize: 1,
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func getEstimateV11() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "_id": "_id",
                  "created_at_timestamp": "2024-01-15T09:30:00Z",
                  "created_by_user_id": "created_by_user_id",
                  "line_items": [
                    {
                      "billing_line_key": "billing_line_key",
                      "counterparty_driver_id": "counterparty_driver_id",
                      "counterparty_off_chrt_org_data_id": "counterparty_off_chrt_org_data_id",
                      "counterparty_org_id": "counterparty_org_id",
                      "currency_code": "USD",
                      "description": "description",
                      "invoice_type": "accounts_receivable",
                      "line_item_type": "base_rate",
                      "quantity": 1.1,
                      "rate_sheet_id": "rate_sheet_id",
                      "task_group_id": "task_group_id",
                      "unit": "each",
                      "unit_price": 1.1
                    }
                  ],
                  "order_id": "order_id",
                  "owned_by_org_id": "owned_by_org_id",
                  "schema_version": 1
                }
                """#.utf8
            )
        )
        let client = ChrtClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = OrderBillingEstimate1(
            id: "_id",
            createdAtTimestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            createdByUserId: Optional("created_by_user_id"),
            lineItems: Optional([
                OrderBillingEstimateLineItem1(
                    billingLineKey: "billing_line_key",
                    counterpartyDriverId: Optional("counterparty_driver_id"),
                    counterpartyOffChrtOrgDataId: Optional("counterparty_off_chrt_org_data_id"),
                    counterpartyOrgId: Optional("counterparty_org_id"),
                    currencyCode: BillingCurrencyCodeEnum1.usd,
                    description: "description",
                    invoiceType: InvoiceTypeEnum1.accountsReceivable,
                    lineItemType: InvoiceLineItemTypeEnum1.baseRate,
                    quantity: 1.1,
                    rateSheetId: Optional("rate_sheet_id"),
                    taskGroupId: Optional("task_group_id"),
                    unit: Optional(InvoiceLineItemUnitEnum1.each),
                    unitPrice: 1.1
                )
            ]),
            orderId: "order_id",
            ownedByOrgId: "owned_by_org_id",
            schemaVersion: 1
        )
        let response = try await client.billingNew.orders.getEstimateV1(
            orderId: "order_id",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func listExpandedForCoordinatorOperatorsV11() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "items": [
                    {
                      "account": {
                        "account_id": "account_id"
                      },
                      "awb_numbers": [
                        "awb_numbers"
                      ],
                      "billing_periods": [
                        {
                          "billing_period": {
                            "_id": "_id",
                            "amount": 1.1,
                            "created_at_timestamp": "2024-01-15T09:30:00Z",
                            "created_by_user_id": "created_by_user_id",
                            "currency_code": "USD",
                            "cycle": "daily",
                            "description": "description",
                            "invoice_type": "accounts_receivable",
                            "last_edited_at_timestamp": "2024-01-15T09:30:00Z",
                            "last_edited_by_user_id": "last_edited_by_user_id",
                            "owned_by_org_id": "owned_by_org_id",
                            "period_end_at_timestamp": "2024-01-15T09:30:00Z",
                            "period_start_at_timestamp": "2024-01-15T09:30:00Z",
                            "schema_version": 1
                          }
                        }
                      ],
                      "cancelled_at_timestamp": "2024-01-15T09:30:00Z",
                      "completed_at_timestamp": "2024-01-15T09:30:00Z",
                      "coordinator_labels": [
                        "coordinator_labels"
                      ],
                      "draft_started_at_timestamp": "2024-01-15T09:30:00Z",
                      "exception_at_timestamp": "2024-01-15T09:30:00Z",
                      "executors": [
                        {
                          "task_group_id": "task_group_id"
                        }
                      ],
                      "in_progress_at_timestamp": "2024-01-15T09:30:00Z",
                      "includes_air_waybill_invoice_line_item": true,
                      "invoice_count": 1,
                      "invoice_line_item_count": 1,
                      "invoice_statuses": [
                        "draft"
                      ],
                      "last_delivery_task_completed_at_timestamp": "2024-01-15T09:30:00Z",
                      "order_id": "order_id",
                      "order_short_id": "1234-5678",
                      "order_status": "draft",
                      "staged_at_timestamp": "2024-01-15T09:30:00Z",
                      "totals_by_currency": [
                        {
                          "accounts_payable_total_amount": 1.1,
                          "accounts_receivable_total_amount": 1.1,
                          "currency_code": "USD"
                        }
                      ],
                      "uninvoiced_payable_line_item_count": 1,
                      "uninvoiced_receivable_line_item_count": 1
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
        let expectedResponse = OrderBillingExpandedListRes(
            items: [
                OrderBillingExpandedListItem1(
                    account: Optional(OrderBillingAccount1(
                        accountId: "account_id"
                    )),
                    awbNumbers: Optional([
                        "awb_numbers"
                    ]),
                    billingPeriods: Optional([
                        OrderBillingPeriod1(
                            billingPeriod: BillingPeriod1(
                                id: "_id",
                                amount: 1.1,
                                createdAtTimestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                                createdByUserId: "created_by_user_id",
                                currencyCode: BillingCurrencyCodeEnum1.usd,
                                cycle: BillingPeriodCycleEnum1.daily,
                                description: "description",
                                invoiceType: InvoiceTypeEnum1.accountsReceivable,
                                lastEditedAtTimestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                                lastEditedByUserId: "last_edited_by_user_id",
                                ownedByOrgId: "owned_by_org_id",
                                periodEndAtTimestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                                periodStartAtTimestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                                schemaVersion: 1
                            )
                        )
                    ]),
                    cancelledAtTimestamp: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    completedAtTimestamp: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    coordinatorLabels: Optional([
                        "coordinator_labels"
                    ]),
                    draftStartedAtTimestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                    exceptionAtTimestamp: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    executors: Optional([
                        OrderBillingExecutor1(
                            taskGroupId: "task_group_id"
                        )
                    ]),
                    inProgressAtTimestamp: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    includesAirWaybillInvoiceLineItem: true,
                    invoiceCount: 1,
                    invoiceLineItemCount: 1,
                    invoiceStatuses: Optional([
                        InvoiceStatusEnum1.draft
                    ]),
                    lastDeliveryTaskCompletedAtTimestamp: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    orderId: "order_id",
                    orderShortId: "1234-5678",
                    orderStatus: OrderStatusEnum1.draft,
                    stagedAtTimestamp: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    totalsByCurrency: Optional([
                        OrderBillingCurrencyTotals1(
                            accountsPayableTotalAmount: 1.1,
                            accountsReceivableTotalAmount: 1.1,
                            currencyCode: BillingCurrencyCodeEnum1.usd
                        )
                    ]),
                    uninvoicedPayableLineItemCount: 1,
                    uninvoicedReceivableLineItemCount: 1
                )
            ],
            totalCount: 1
        )
        let response = try await client.billingNew.orders.listExpandedForCoordinatorOperatorsV1(
            sortBy: .draftStartedAtTimestamp,
            sortOrder: .asc,
            page: 1,
            pageSize: 1,
            search: "search",
            filterOrderIds: [
                "filter_order_ids"
            ],
            filterStatus: [
                .draft
            ],
            filterAwbNumber: "filter_awb_number",
            filterShipperOrgId: "filter_shipper_org_id",
            filterOffChrtShipperOrgDataId: "filter_off_chrt_shipper_org_data_id",
            filterCoordinatorShipperAccountIds: [
                "filter_coordinator_shipper_account_ids"
            ],
            filterExecutorOrgId: "filter_executor_org_id",
            filterOffChrtExecutorOrgDataId: "filter_off_chrt_executor_org_data_id",
            filterCoordinatorLabels: [
                "filter_coordinator_labels"
            ],
            filterDraftStartedAtTimestampGte: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            filterDraftStartedAtTimestampLte: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            filterStagedAtTimestampGte: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            filterStagedAtTimestampLte: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            filterInProgressAtTimestampGte: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            filterInProgressAtTimestampLte: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            filterCompletedAtTimestampGte: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            filterCompletedAtTimestampLte: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            filterLastDeliveryTaskCompletedAtTimestampGte: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            filterLastDeliveryTaskCompletedAtTimestampLte: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            filterCancelledAtTimestampGte: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            filterCancelledAtTimestampLte: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            filterExceptionAtTimestampGte: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            filterExceptionAtTimestampLte: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            filterHasUninvoicedReceivables: true,
            filterHasUninvoicedPayables: true,
            request: .init(),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func updateAirWaybillBillingSelectionV11() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "agreed_prices": [
                    {
                      "bid_thread_id": "bid_thread_id",
                      "counterparty_driver_id": "counterparty_driver_id",
                      "counterparty_off_chrt_org_data_id": "counterparty_off_chrt_org_data_id",
                      "counterparty_org_id": "counterparty_org_id",
                      "order_billing_quote_id": "order_billing_quote_id",
                      "relationship_type": "receivable",
                      "task_group_id": "task_group_id"
                    }
                  ],
                  "invoice_line_items": [
                    {
                      "_id": "_id",
                      "awb_number": "awb_number",
                      "billing_line_key": "billing_line_key",
                      "billing_period_id": "billing_period_id",
                      "counterparty_driver_id": "counterparty_driver_id",
                      "counterparty_off_chrt_org_data_id": "counterparty_off_chrt_org_data_id",
                      "counterparty_org_id": "counterparty_org_id",
                      "created_at_timestamp": "2024-01-15T09:30:00Z",
                      "created_by_user_id": "created_by_user_id",
                      "currency_code": "USD",
                      "currency_conversion": {
                        "conversion_rate": 1.1,
                        "source_currency_code": "USD",
                        "source_unit_price": 1.1
                      },
                      "description": "description",
                      "edited_by_user": true,
                      "export_ref__sage__item_id": "export_ref__sage__item_id",
                      "generated_by_pricing": true,
                      "invoice_id": "invoice_id",
                      "invoice_type": "accounts_receivable",
                      "last_edited_at_timestamp": "2024-01-15T09:30:00Z",
                      "last_edited_by_user_id": "last_edited_by_user_id",
                      "line_item_type": "base_rate",
                      "needs_review": true,
                      "order_id": "order_id",
                      "owned_by_org_id": "owned_by_org_id",
                      "quantity": 1.1,
                      "rate_sheet_id": "rate_sheet_id",
                      "rate_sheet_revision": 1,
                      "schema_version": 1,
                      "shipper_account_id": "shipper_account_id",
                      "source_order_billing_quote_id": "source_order_billing_quote_id",
                      "status": "draft",
                      "task_group_id": "task_group_id",
                      "task_ids": [
                        "task_ids"
                      ],
                      "task_short_ids": [
                        "12345-67890"
                      ],
                      "tax_percentage": 1.1,
                      "total_amount": 1.1,
                      "unit": "each",
                      "unit_price": 1.1
                    }
                  ],
                  "order_billing_state": {
                    "_id": "_id",
                    "air_waybill_billing_selections": [
                      {
                        "awb_number": "awb_number",
                        "billing_type": "billed",
                        "last_edited_at_timestamp": "2024-01-15T09:30:00Z",
                        "last_edited_by_user_id": "last_edited_by_user_id"
                      }
                    ],
                    "created_at_timestamp": "2024-01-15T09:30:00Z",
                    "created_by_user_id": "created_by_user_id",
                    "enabled_surcharge_types": [
                      "equipment"
                    ],
                    "last_edited_at_timestamp": "2024-01-15T09:30:00Z",
                    "last_edited_by_user_id": "last_edited_by_user_id",
                    "onboard_courier_service_durations": [
                      {
                        "days": 1,
                        "last_edited_at_timestamp": "2024-01-15T09:30:00Z",
                        "last_edited_by_user_id": "last_edited_by_user_id",
                        "nights": 1,
                        "task_group_id": "task_group_id"
                      }
                    ],
                    "order_id": "order_id",
                    "owned_by_org_id": "owned_by_org_id",
                    "rate_sheet_selections": [
                      {
                        "billing_type": "billed",
                        "relationship_type": "receivable",
                        "selection_source": "default",
                        "task_group_id": "task_group_id"
                      }
                    ],
                    "schema_version": 1,
                    "unpriced_reasons": [
                      {
                        "code": "no_rate_sheet"
                      }
                    ]
                  },
                  "task_group_ids": [
                    "task_group_ids"
                  ],
                  "unpriced_reasons": [
                    {
                      "code": "no_rate_sheet",
                      "rate_sheet_id": "rate_sheet_id",
                      "relationship_type": "receivable",
                      "rule_key": "rule_key",
                      "task_group_id": "task_group_id",
                      "task_id": "task_id"
                    }
                  ]
                }
                """#.utf8
            )
        )
        let client = ChrtClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = OrderPricingRes(
            agreedPrices: Optional([
                OrderAgreedPrice1(
                    bidThreadId: Optional("bid_thread_id"),
                    counterpartyDriverId: Optional("counterparty_driver_id"),
                    counterpartyOffChrtOrgDataId: Optional("counterparty_off_chrt_org_data_id"),
                    counterpartyOrgId: Optional("counterparty_org_id"),
                    orderBillingQuoteId: Optional("order_billing_quote_id"),
                    relationshipType: BillingRelationshipTypeEnum1.receivable,
                    taskGroupId: "task_group_id"
                )
            ]),
            invoiceLineItems: Optional([
                InvoiceLineItem1(
                    id: "_id",
                    awbNumber: Optional("awb_number"),
                    billingLineKey: Optional("billing_line_key"),
                    billingPeriodId: Optional("billing_period_id"),
                    counterpartyDriverId: Optional("counterparty_driver_id"),
                    counterpartyOffChrtOrgDataId: Optional("counterparty_off_chrt_org_data_id"),
                    counterpartyOrgId: Optional("counterparty_org_id"),
                    createdAtTimestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                    createdByUserId: Optional("created_by_user_id"),
                    currencyCode: BillingCurrencyCodeEnum1.usd,
                    currencyConversion: Optional(InvoiceLineItemCurrencyConversion1(
                        conversionRate: 1.1,
                        sourceCurrencyCode: BillingCurrencyCodeEnum1.usd,
                        sourceUnitPrice: 1.1
                    )),
                    description: "description",
                    editedByUser: Optional(true),
                    exportRefSageItemId: Optional("export_ref__sage__item_id"),
                    generatedByPricing: Optional(true),
                    invoiceId: Optional("invoice_id"),
                    invoiceType: InvoiceTypeEnum1.accountsReceivable,
                    lastEditedAtTimestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                    lastEditedByUserId: Optional("last_edited_by_user_id"),
                    lineItemType: InvoiceLineItemTypeEnum1.baseRate,
                    needsReview: Optional(true),
                    orderId: Optional("order_id"),
                    ownedByOrgId: "owned_by_org_id",
                    quantity: 1.1,
                    rateSheetId: Optional("rate_sheet_id"),
                    rateSheetRevision: Optional(1),
                    schemaVersion: 1,
                    shipperAccountId: Optional("shipper_account_id"),
                    sourceOrderBillingQuoteId: Optional("source_order_billing_quote_id"),
                    status: Optional(InvoiceLineItemStatusEnum1.draft),
                    taskGroupId: Optional("task_group_id"),
                    taskIds: Optional([
                        "task_ids"
                    ]),
                    taskShortIds: Optional([
                        "12345-67890"
                    ]),
                    taxPercentage: Optional(1.1),
                    totalAmount: Optional(1.1),
                    unit: Optional(InvoiceLineItemUnitEnum1.each),
                    unitPrice: 1.1
                )
            ]),
            orderBillingState: Optional(OrderBillingState1(
                id: "_id",
                airWaybillBillingSelections: Optional([
                    AirWaybillBillingSelection1(
                        awbNumber: "awb_number",
                        billingType: AirWaybillBillingTypeEnum1.billed,
                        lastEditedAtTimestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                        lastEditedByUserId: "last_edited_by_user_id"
                    )
                ]),
                createdAtTimestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                createdByUserId: Optional("created_by_user_id"),
                enabledSurchargeTypes: Optional([
                    OrderBillingSurchargeTypeEnum1.equipment
                ]),
                lastEditedAtTimestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                lastEditedByUserId: Optional("last_edited_by_user_id"),
                onboardCourierServiceDurations: Optional([
                    OnboardCourierServiceDuration1(
                        days: 1,
                        lastEditedAtTimestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                        lastEditedByUserId: "last_edited_by_user_id",
                        nights: 1,
                        taskGroupId: "task_group_id"
                    )
                ]),
                orderId: "order_id",
                ownedByOrgId: "owned_by_org_id",
                rateSheetSelections: Optional([
                    RateSheetSelection1(
                        billingType: RateSheetBillingTypeEnum1.billed,
                        relationshipType: BillingRelationshipTypeEnum1.receivable,
                        selectionSource: RateSheetSelectionSourceEnum1.default,
                        taskGroupId: "task_group_id"
                    )
                ]),
                schemaVersion: 1,
                unpricedReasons: Optional([
                    UnpricedReason1(
                        code: UnpricedReasonCodeEnum1.noRateSheet
                    )
                ])
            )),
            taskGroupIds: Optional([
                "task_group_ids"
            ]),
            unpricedReasons: Optional([
                UnpricedReason1(
                    code: UnpricedReasonCodeEnum1.noRateSheet,
                    rateSheetId: Optional("rate_sheet_id"),
                    relationshipType: Optional(BillingRelationshipTypeEnum1.receivable),
                    ruleKey: Optional("rule_key"),
                    taskGroupId: Optional("task_group_id"),
                    taskId: Optional("task_id")
                )
            ])
        )
        let response = try await client.billingNew.orders.updateAirWaybillBillingSelectionV1(
            orderId: "order_id",
            request: .init(
                awbNumber: "awb_number",
                billingType: .billed
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func updateOnboardCourierServiceDurationV11() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "agreed_prices": [
                    {
                      "bid_thread_id": "bid_thread_id",
                      "counterparty_driver_id": "counterparty_driver_id",
                      "counterparty_off_chrt_org_data_id": "counterparty_off_chrt_org_data_id",
                      "counterparty_org_id": "counterparty_org_id",
                      "order_billing_quote_id": "order_billing_quote_id",
                      "relationship_type": "receivable",
                      "task_group_id": "task_group_id"
                    }
                  ],
                  "invoice_line_items": [
                    {
                      "_id": "_id",
                      "awb_number": "awb_number",
                      "billing_line_key": "billing_line_key",
                      "billing_period_id": "billing_period_id",
                      "counterparty_driver_id": "counterparty_driver_id",
                      "counterparty_off_chrt_org_data_id": "counterparty_off_chrt_org_data_id",
                      "counterparty_org_id": "counterparty_org_id",
                      "created_at_timestamp": "2024-01-15T09:30:00Z",
                      "created_by_user_id": "created_by_user_id",
                      "currency_code": "USD",
                      "currency_conversion": {
                        "conversion_rate": 1.1,
                        "source_currency_code": "USD",
                        "source_unit_price": 1.1
                      },
                      "description": "description",
                      "edited_by_user": true,
                      "export_ref__sage__item_id": "export_ref__sage__item_id",
                      "generated_by_pricing": true,
                      "invoice_id": "invoice_id",
                      "invoice_type": "accounts_receivable",
                      "last_edited_at_timestamp": "2024-01-15T09:30:00Z",
                      "last_edited_by_user_id": "last_edited_by_user_id",
                      "line_item_type": "base_rate",
                      "needs_review": true,
                      "order_id": "order_id",
                      "owned_by_org_id": "owned_by_org_id",
                      "quantity": 1.1,
                      "rate_sheet_id": "rate_sheet_id",
                      "rate_sheet_revision": 1,
                      "schema_version": 1,
                      "shipper_account_id": "shipper_account_id",
                      "source_order_billing_quote_id": "source_order_billing_quote_id",
                      "status": "draft",
                      "task_group_id": "task_group_id",
                      "task_ids": [
                        "task_ids"
                      ],
                      "task_short_ids": [
                        "12345-67890"
                      ],
                      "tax_percentage": 1.1,
                      "total_amount": 1.1,
                      "unit": "each",
                      "unit_price": 1.1
                    }
                  ],
                  "order_billing_state": {
                    "_id": "_id",
                    "air_waybill_billing_selections": [
                      {
                        "awb_number": "awb_number",
                        "billing_type": "billed",
                        "last_edited_at_timestamp": "2024-01-15T09:30:00Z",
                        "last_edited_by_user_id": "last_edited_by_user_id"
                      }
                    ],
                    "created_at_timestamp": "2024-01-15T09:30:00Z",
                    "created_by_user_id": "created_by_user_id",
                    "enabled_surcharge_types": [
                      "equipment"
                    ],
                    "last_edited_at_timestamp": "2024-01-15T09:30:00Z",
                    "last_edited_by_user_id": "last_edited_by_user_id",
                    "onboard_courier_service_durations": [
                      {
                        "days": 1,
                        "last_edited_at_timestamp": "2024-01-15T09:30:00Z",
                        "last_edited_by_user_id": "last_edited_by_user_id",
                        "nights": 1,
                        "task_group_id": "task_group_id"
                      }
                    ],
                    "order_id": "order_id",
                    "owned_by_org_id": "owned_by_org_id",
                    "rate_sheet_selections": [
                      {
                        "billing_type": "billed",
                        "relationship_type": "receivable",
                        "selection_source": "default",
                        "task_group_id": "task_group_id"
                      }
                    ],
                    "schema_version": 1,
                    "unpriced_reasons": [
                      {
                        "code": "no_rate_sheet"
                      }
                    ]
                  },
                  "task_group_ids": [
                    "task_group_ids"
                  ],
                  "unpriced_reasons": [
                    {
                      "code": "no_rate_sheet",
                      "rate_sheet_id": "rate_sheet_id",
                      "relationship_type": "receivable",
                      "rule_key": "rule_key",
                      "task_group_id": "task_group_id",
                      "task_id": "task_id"
                    }
                  ]
                }
                """#.utf8
            )
        )
        let client = ChrtClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = OrderPricingRes(
            agreedPrices: Optional([
                OrderAgreedPrice1(
                    bidThreadId: Optional("bid_thread_id"),
                    counterpartyDriverId: Optional("counterparty_driver_id"),
                    counterpartyOffChrtOrgDataId: Optional("counterparty_off_chrt_org_data_id"),
                    counterpartyOrgId: Optional("counterparty_org_id"),
                    orderBillingQuoteId: Optional("order_billing_quote_id"),
                    relationshipType: BillingRelationshipTypeEnum1.receivable,
                    taskGroupId: "task_group_id"
                )
            ]),
            invoiceLineItems: Optional([
                InvoiceLineItem1(
                    id: "_id",
                    awbNumber: Optional("awb_number"),
                    billingLineKey: Optional("billing_line_key"),
                    billingPeriodId: Optional("billing_period_id"),
                    counterpartyDriverId: Optional("counterparty_driver_id"),
                    counterpartyOffChrtOrgDataId: Optional("counterparty_off_chrt_org_data_id"),
                    counterpartyOrgId: Optional("counterparty_org_id"),
                    createdAtTimestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                    createdByUserId: Optional("created_by_user_id"),
                    currencyCode: BillingCurrencyCodeEnum1.usd,
                    currencyConversion: Optional(InvoiceLineItemCurrencyConversion1(
                        conversionRate: 1.1,
                        sourceCurrencyCode: BillingCurrencyCodeEnum1.usd,
                        sourceUnitPrice: 1.1
                    )),
                    description: "description",
                    editedByUser: Optional(true),
                    exportRefSageItemId: Optional("export_ref__sage__item_id"),
                    generatedByPricing: Optional(true),
                    invoiceId: Optional("invoice_id"),
                    invoiceType: InvoiceTypeEnum1.accountsReceivable,
                    lastEditedAtTimestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                    lastEditedByUserId: Optional("last_edited_by_user_id"),
                    lineItemType: InvoiceLineItemTypeEnum1.baseRate,
                    needsReview: Optional(true),
                    orderId: Optional("order_id"),
                    ownedByOrgId: "owned_by_org_id",
                    quantity: 1.1,
                    rateSheetId: Optional("rate_sheet_id"),
                    rateSheetRevision: Optional(1),
                    schemaVersion: 1,
                    shipperAccountId: Optional("shipper_account_id"),
                    sourceOrderBillingQuoteId: Optional("source_order_billing_quote_id"),
                    status: Optional(InvoiceLineItemStatusEnum1.draft),
                    taskGroupId: Optional("task_group_id"),
                    taskIds: Optional([
                        "task_ids"
                    ]),
                    taskShortIds: Optional([
                        "12345-67890"
                    ]),
                    taxPercentage: Optional(1.1),
                    totalAmount: Optional(1.1),
                    unit: Optional(InvoiceLineItemUnitEnum1.each),
                    unitPrice: 1.1
                )
            ]),
            orderBillingState: Optional(OrderBillingState1(
                id: "_id",
                airWaybillBillingSelections: Optional([
                    AirWaybillBillingSelection1(
                        awbNumber: "awb_number",
                        billingType: AirWaybillBillingTypeEnum1.billed,
                        lastEditedAtTimestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                        lastEditedByUserId: "last_edited_by_user_id"
                    )
                ]),
                createdAtTimestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                createdByUserId: Optional("created_by_user_id"),
                enabledSurchargeTypes: Optional([
                    OrderBillingSurchargeTypeEnum1.equipment
                ]),
                lastEditedAtTimestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                lastEditedByUserId: Optional("last_edited_by_user_id"),
                onboardCourierServiceDurations: Optional([
                    OnboardCourierServiceDuration1(
                        days: 1,
                        lastEditedAtTimestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                        lastEditedByUserId: "last_edited_by_user_id",
                        nights: 1,
                        taskGroupId: "task_group_id"
                    )
                ]),
                orderId: "order_id",
                ownedByOrgId: "owned_by_org_id",
                rateSheetSelections: Optional([
                    RateSheetSelection1(
                        billingType: RateSheetBillingTypeEnum1.billed,
                        relationshipType: BillingRelationshipTypeEnum1.receivable,
                        selectionSource: RateSheetSelectionSourceEnum1.default,
                        taskGroupId: "task_group_id"
                    )
                ]),
                schemaVersion: 1,
                unpricedReasons: Optional([
                    UnpricedReason1(
                        code: UnpricedReasonCodeEnum1.noRateSheet
                    )
                ])
            )),
            taskGroupIds: Optional([
                "task_group_ids"
            ]),
            unpricedReasons: Optional([
                UnpricedReason1(
                    code: UnpricedReasonCodeEnum1.noRateSheet,
                    rateSheetId: Optional("rate_sheet_id"),
                    relationshipType: Optional(BillingRelationshipTypeEnum1.receivable),
                    ruleKey: Optional("rule_key"),
                    taskGroupId: Optional("task_group_id"),
                    taskId: Optional("task_id")
                )
            ])
        )
        let response = try await client.billingNew.orders.updateOnboardCourierServiceDurationV1(
            orderId: "order_id",
            request: .init(
                days: 1,
                nights: 1,
                taskGroupId: "task_group_id"
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func updateRateSheetSelectionV11() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "agreed_prices": [
                    {
                      "bid_thread_id": "bid_thread_id",
                      "counterparty_driver_id": "counterparty_driver_id",
                      "counterparty_off_chrt_org_data_id": "counterparty_off_chrt_org_data_id",
                      "counterparty_org_id": "counterparty_org_id",
                      "order_billing_quote_id": "order_billing_quote_id",
                      "relationship_type": "receivable",
                      "task_group_id": "task_group_id"
                    }
                  ],
                  "invoice_line_items": [
                    {
                      "_id": "_id",
                      "awb_number": "awb_number",
                      "billing_line_key": "billing_line_key",
                      "billing_period_id": "billing_period_id",
                      "counterparty_driver_id": "counterparty_driver_id",
                      "counterparty_off_chrt_org_data_id": "counterparty_off_chrt_org_data_id",
                      "counterparty_org_id": "counterparty_org_id",
                      "created_at_timestamp": "2024-01-15T09:30:00Z",
                      "created_by_user_id": "created_by_user_id",
                      "currency_code": "USD",
                      "currency_conversion": {
                        "conversion_rate": 1.1,
                        "source_currency_code": "USD",
                        "source_unit_price": 1.1
                      },
                      "description": "description",
                      "edited_by_user": true,
                      "export_ref__sage__item_id": "export_ref__sage__item_id",
                      "generated_by_pricing": true,
                      "invoice_id": "invoice_id",
                      "invoice_type": "accounts_receivable",
                      "last_edited_at_timestamp": "2024-01-15T09:30:00Z",
                      "last_edited_by_user_id": "last_edited_by_user_id",
                      "line_item_type": "base_rate",
                      "needs_review": true,
                      "order_id": "order_id",
                      "owned_by_org_id": "owned_by_org_id",
                      "quantity": 1.1,
                      "rate_sheet_id": "rate_sheet_id",
                      "rate_sheet_revision": 1,
                      "schema_version": 1,
                      "shipper_account_id": "shipper_account_id",
                      "source_order_billing_quote_id": "source_order_billing_quote_id",
                      "status": "draft",
                      "task_group_id": "task_group_id",
                      "task_ids": [
                        "task_ids"
                      ],
                      "task_short_ids": [
                        "12345-67890"
                      ],
                      "tax_percentage": 1.1,
                      "total_amount": 1.1,
                      "unit": "each",
                      "unit_price": 1.1
                    }
                  ],
                  "order_billing_state": {
                    "_id": "_id",
                    "air_waybill_billing_selections": [
                      {
                        "awb_number": "awb_number",
                        "billing_type": "billed",
                        "last_edited_at_timestamp": "2024-01-15T09:30:00Z",
                        "last_edited_by_user_id": "last_edited_by_user_id"
                      }
                    ],
                    "created_at_timestamp": "2024-01-15T09:30:00Z",
                    "created_by_user_id": "created_by_user_id",
                    "enabled_surcharge_types": [
                      "equipment"
                    ],
                    "last_edited_at_timestamp": "2024-01-15T09:30:00Z",
                    "last_edited_by_user_id": "last_edited_by_user_id",
                    "onboard_courier_service_durations": [
                      {
                        "days": 1,
                        "last_edited_at_timestamp": "2024-01-15T09:30:00Z",
                        "last_edited_by_user_id": "last_edited_by_user_id",
                        "nights": 1,
                        "task_group_id": "task_group_id"
                      }
                    ],
                    "order_id": "order_id",
                    "owned_by_org_id": "owned_by_org_id",
                    "rate_sheet_selections": [
                      {
                        "billing_type": "billed",
                        "relationship_type": "receivable",
                        "selection_source": "default",
                        "task_group_id": "task_group_id"
                      }
                    ],
                    "schema_version": 1,
                    "unpriced_reasons": [
                      {
                        "code": "no_rate_sheet"
                      }
                    ]
                  },
                  "task_group_ids": [
                    "task_group_ids"
                  ],
                  "unpriced_reasons": [
                    {
                      "code": "no_rate_sheet",
                      "rate_sheet_id": "rate_sheet_id",
                      "relationship_type": "receivable",
                      "rule_key": "rule_key",
                      "task_group_id": "task_group_id",
                      "task_id": "task_id"
                    }
                  ]
                }
                """#.utf8
            )
        )
        let client = ChrtClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = OrderPricingRes(
            agreedPrices: Optional([
                OrderAgreedPrice1(
                    bidThreadId: Optional("bid_thread_id"),
                    counterpartyDriverId: Optional("counterparty_driver_id"),
                    counterpartyOffChrtOrgDataId: Optional("counterparty_off_chrt_org_data_id"),
                    counterpartyOrgId: Optional("counterparty_org_id"),
                    orderBillingQuoteId: Optional("order_billing_quote_id"),
                    relationshipType: BillingRelationshipTypeEnum1.receivable,
                    taskGroupId: "task_group_id"
                )
            ]),
            invoiceLineItems: Optional([
                InvoiceLineItem1(
                    id: "_id",
                    awbNumber: Optional("awb_number"),
                    billingLineKey: Optional("billing_line_key"),
                    billingPeriodId: Optional("billing_period_id"),
                    counterpartyDriverId: Optional("counterparty_driver_id"),
                    counterpartyOffChrtOrgDataId: Optional("counterparty_off_chrt_org_data_id"),
                    counterpartyOrgId: Optional("counterparty_org_id"),
                    createdAtTimestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                    createdByUserId: Optional("created_by_user_id"),
                    currencyCode: BillingCurrencyCodeEnum1.usd,
                    currencyConversion: Optional(InvoiceLineItemCurrencyConversion1(
                        conversionRate: 1.1,
                        sourceCurrencyCode: BillingCurrencyCodeEnum1.usd,
                        sourceUnitPrice: 1.1
                    )),
                    description: "description",
                    editedByUser: Optional(true),
                    exportRefSageItemId: Optional("export_ref__sage__item_id"),
                    generatedByPricing: Optional(true),
                    invoiceId: Optional("invoice_id"),
                    invoiceType: InvoiceTypeEnum1.accountsReceivable,
                    lastEditedAtTimestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                    lastEditedByUserId: Optional("last_edited_by_user_id"),
                    lineItemType: InvoiceLineItemTypeEnum1.baseRate,
                    needsReview: Optional(true),
                    orderId: Optional("order_id"),
                    ownedByOrgId: "owned_by_org_id",
                    quantity: 1.1,
                    rateSheetId: Optional("rate_sheet_id"),
                    rateSheetRevision: Optional(1),
                    schemaVersion: 1,
                    shipperAccountId: Optional("shipper_account_id"),
                    sourceOrderBillingQuoteId: Optional("source_order_billing_quote_id"),
                    status: Optional(InvoiceLineItemStatusEnum1.draft),
                    taskGroupId: Optional("task_group_id"),
                    taskIds: Optional([
                        "task_ids"
                    ]),
                    taskShortIds: Optional([
                        "12345-67890"
                    ]),
                    taxPercentage: Optional(1.1),
                    totalAmount: Optional(1.1),
                    unit: Optional(InvoiceLineItemUnitEnum1.each),
                    unitPrice: 1.1
                )
            ]),
            orderBillingState: Optional(OrderBillingState1(
                id: "_id",
                airWaybillBillingSelections: Optional([
                    AirWaybillBillingSelection1(
                        awbNumber: "awb_number",
                        billingType: AirWaybillBillingTypeEnum1.billed,
                        lastEditedAtTimestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                        lastEditedByUserId: "last_edited_by_user_id"
                    )
                ]),
                createdAtTimestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                createdByUserId: Optional("created_by_user_id"),
                enabledSurchargeTypes: Optional([
                    OrderBillingSurchargeTypeEnum1.equipment
                ]),
                lastEditedAtTimestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                lastEditedByUserId: Optional("last_edited_by_user_id"),
                onboardCourierServiceDurations: Optional([
                    OnboardCourierServiceDuration1(
                        days: 1,
                        lastEditedAtTimestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                        lastEditedByUserId: "last_edited_by_user_id",
                        nights: 1,
                        taskGroupId: "task_group_id"
                    )
                ]),
                orderId: "order_id",
                ownedByOrgId: "owned_by_org_id",
                rateSheetSelections: Optional([
                    RateSheetSelection1(
                        billingType: RateSheetBillingTypeEnum1.billed,
                        relationshipType: BillingRelationshipTypeEnum1.receivable,
                        selectionSource: RateSheetSelectionSourceEnum1.default,
                        taskGroupId: "task_group_id"
                    )
                ]),
                schemaVersion: 1,
                unpricedReasons: Optional([
                    UnpricedReason1(
                        code: UnpricedReasonCodeEnum1.noRateSheet
                    )
                ])
            )),
            taskGroupIds: Optional([
                "task_group_ids"
            ]),
            unpricedReasons: Optional([
                UnpricedReason1(
                    code: UnpricedReasonCodeEnum1.noRateSheet,
                    rateSheetId: Optional("rate_sheet_id"),
                    relationshipType: Optional(BillingRelationshipTypeEnum1.receivable),
                    ruleKey: Optional("rule_key"),
                    taskGroupId: Optional("task_group_id"),
                    taskId: Optional("task_id")
                )
            ])
        )
        let response = try await client.billingNew.orders.updateRateSheetSelectionV1(
            orderId: "order_id",
            request: .init(
                billingType: .billed,
                relationshipType: .receivable,
                taskGroupId: "task_group_id"
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func refreshPricingV11() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "agreed_prices": [
                    {
                      "bid_thread_id": "bid_thread_id",
                      "counterparty_driver_id": "counterparty_driver_id",
                      "counterparty_off_chrt_org_data_id": "counterparty_off_chrt_org_data_id",
                      "counterparty_org_id": "counterparty_org_id",
                      "order_billing_quote_id": "order_billing_quote_id",
                      "relationship_type": "receivable",
                      "task_group_id": "task_group_id"
                    }
                  ],
                  "invoice_line_items": [
                    {
                      "_id": "_id",
                      "awb_number": "awb_number",
                      "billing_line_key": "billing_line_key",
                      "billing_period_id": "billing_period_id",
                      "counterparty_driver_id": "counterparty_driver_id",
                      "counterparty_off_chrt_org_data_id": "counterparty_off_chrt_org_data_id",
                      "counterparty_org_id": "counterparty_org_id",
                      "created_at_timestamp": "2024-01-15T09:30:00Z",
                      "created_by_user_id": "created_by_user_id",
                      "currency_code": "USD",
                      "currency_conversion": {
                        "conversion_rate": 1.1,
                        "source_currency_code": "USD",
                        "source_unit_price": 1.1
                      },
                      "description": "description",
                      "edited_by_user": true,
                      "export_ref__sage__item_id": "export_ref__sage__item_id",
                      "generated_by_pricing": true,
                      "invoice_id": "invoice_id",
                      "invoice_type": "accounts_receivable",
                      "last_edited_at_timestamp": "2024-01-15T09:30:00Z",
                      "last_edited_by_user_id": "last_edited_by_user_id",
                      "line_item_type": "base_rate",
                      "needs_review": true,
                      "order_id": "order_id",
                      "owned_by_org_id": "owned_by_org_id",
                      "quantity": 1.1,
                      "rate_sheet_id": "rate_sheet_id",
                      "rate_sheet_revision": 1,
                      "schema_version": 1,
                      "shipper_account_id": "shipper_account_id",
                      "source_order_billing_quote_id": "source_order_billing_quote_id",
                      "status": "draft",
                      "task_group_id": "task_group_id",
                      "task_ids": [
                        "task_ids"
                      ],
                      "task_short_ids": [
                        "12345-67890"
                      ],
                      "tax_percentage": 1.1,
                      "total_amount": 1.1,
                      "unit": "each",
                      "unit_price": 1.1
                    }
                  ],
                  "order_billing_state": {
                    "_id": "_id",
                    "air_waybill_billing_selections": [
                      {
                        "awb_number": "awb_number",
                        "billing_type": "billed",
                        "last_edited_at_timestamp": "2024-01-15T09:30:00Z",
                        "last_edited_by_user_id": "last_edited_by_user_id"
                      }
                    ],
                    "created_at_timestamp": "2024-01-15T09:30:00Z",
                    "created_by_user_id": "created_by_user_id",
                    "enabled_surcharge_types": [
                      "equipment"
                    ],
                    "last_edited_at_timestamp": "2024-01-15T09:30:00Z",
                    "last_edited_by_user_id": "last_edited_by_user_id",
                    "onboard_courier_service_durations": [
                      {
                        "days": 1,
                        "last_edited_at_timestamp": "2024-01-15T09:30:00Z",
                        "last_edited_by_user_id": "last_edited_by_user_id",
                        "nights": 1,
                        "task_group_id": "task_group_id"
                      }
                    ],
                    "order_id": "order_id",
                    "owned_by_org_id": "owned_by_org_id",
                    "rate_sheet_selections": [
                      {
                        "billing_type": "billed",
                        "relationship_type": "receivable",
                        "selection_source": "default",
                        "task_group_id": "task_group_id"
                      }
                    ],
                    "schema_version": 1,
                    "unpriced_reasons": [
                      {
                        "code": "no_rate_sheet"
                      }
                    ]
                  },
                  "task_group_ids": [
                    "task_group_ids"
                  ],
                  "unpriced_reasons": [
                    {
                      "code": "no_rate_sheet",
                      "rate_sheet_id": "rate_sheet_id",
                      "relationship_type": "receivable",
                      "rule_key": "rule_key",
                      "task_group_id": "task_group_id",
                      "task_id": "task_id"
                    }
                  ]
                }
                """#.utf8
            )
        )
        let client = ChrtClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = OrderPricingRes(
            agreedPrices: Optional([
                OrderAgreedPrice1(
                    bidThreadId: Optional("bid_thread_id"),
                    counterpartyDriverId: Optional("counterparty_driver_id"),
                    counterpartyOffChrtOrgDataId: Optional("counterparty_off_chrt_org_data_id"),
                    counterpartyOrgId: Optional("counterparty_org_id"),
                    orderBillingQuoteId: Optional("order_billing_quote_id"),
                    relationshipType: BillingRelationshipTypeEnum1.receivable,
                    taskGroupId: "task_group_id"
                )
            ]),
            invoiceLineItems: Optional([
                InvoiceLineItem1(
                    id: "_id",
                    awbNumber: Optional("awb_number"),
                    billingLineKey: Optional("billing_line_key"),
                    billingPeriodId: Optional("billing_period_id"),
                    counterpartyDriverId: Optional("counterparty_driver_id"),
                    counterpartyOffChrtOrgDataId: Optional("counterparty_off_chrt_org_data_id"),
                    counterpartyOrgId: Optional("counterparty_org_id"),
                    createdAtTimestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                    createdByUserId: Optional("created_by_user_id"),
                    currencyCode: BillingCurrencyCodeEnum1.usd,
                    currencyConversion: Optional(InvoiceLineItemCurrencyConversion1(
                        conversionRate: 1.1,
                        sourceCurrencyCode: BillingCurrencyCodeEnum1.usd,
                        sourceUnitPrice: 1.1
                    )),
                    description: "description",
                    editedByUser: Optional(true),
                    exportRefSageItemId: Optional("export_ref__sage__item_id"),
                    generatedByPricing: Optional(true),
                    invoiceId: Optional("invoice_id"),
                    invoiceType: InvoiceTypeEnum1.accountsReceivable,
                    lastEditedAtTimestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                    lastEditedByUserId: Optional("last_edited_by_user_id"),
                    lineItemType: InvoiceLineItemTypeEnum1.baseRate,
                    needsReview: Optional(true),
                    orderId: Optional("order_id"),
                    ownedByOrgId: "owned_by_org_id",
                    quantity: 1.1,
                    rateSheetId: Optional("rate_sheet_id"),
                    rateSheetRevision: Optional(1),
                    schemaVersion: 1,
                    shipperAccountId: Optional("shipper_account_id"),
                    sourceOrderBillingQuoteId: Optional("source_order_billing_quote_id"),
                    status: Optional(InvoiceLineItemStatusEnum1.draft),
                    taskGroupId: Optional("task_group_id"),
                    taskIds: Optional([
                        "task_ids"
                    ]),
                    taskShortIds: Optional([
                        "12345-67890"
                    ]),
                    taxPercentage: Optional(1.1),
                    totalAmount: Optional(1.1),
                    unit: Optional(InvoiceLineItemUnitEnum1.each),
                    unitPrice: 1.1
                )
            ]),
            orderBillingState: Optional(OrderBillingState1(
                id: "_id",
                airWaybillBillingSelections: Optional([
                    AirWaybillBillingSelection1(
                        awbNumber: "awb_number",
                        billingType: AirWaybillBillingTypeEnum1.billed,
                        lastEditedAtTimestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                        lastEditedByUserId: "last_edited_by_user_id"
                    )
                ]),
                createdAtTimestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                createdByUserId: Optional("created_by_user_id"),
                enabledSurchargeTypes: Optional([
                    OrderBillingSurchargeTypeEnum1.equipment
                ]),
                lastEditedAtTimestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                lastEditedByUserId: Optional("last_edited_by_user_id"),
                onboardCourierServiceDurations: Optional([
                    OnboardCourierServiceDuration1(
                        days: 1,
                        lastEditedAtTimestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                        lastEditedByUserId: "last_edited_by_user_id",
                        nights: 1,
                        taskGroupId: "task_group_id"
                    )
                ]),
                orderId: "order_id",
                ownedByOrgId: "owned_by_org_id",
                rateSheetSelections: Optional([
                    RateSheetSelection1(
                        billingType: RateSheetBillingTypeEnum1.billed,
                        relationshipType: BillingRelationshipTypeEnum1.receivable,
                        selectionSource: RateSheetSelectionSourceEnum1.default,
                        taskGroupId: "task_group_id"
                    )
                ]),
                schemaVersion: 1,
                unpricedReasons: Optional([
                    UnpricedReason1(
                        code: UnpricedReasonCodeEnum1.noRateSheet
                    )
                ])
            )),
            taskGroupIds: Optional([
                "task_group_ids"
            ]),
            unpricedReasons: Optional([
                UnpricedReason1(
                    code: UnpricedReasonCodeEnum1.noRateSheet,
                    rateSheetId: Optional("rate_sheet_id"),
                    relationshipType: Optional(BillingRelationshipTypeEnum1.receivable),
                    ruleKey: Optional("rule_key"),
                    taskGroupId: Optional("task_group_id"),
                    taskId: Optional("task_id")
                )
            ])
        )
        let response = try await client.billingNew.orders.refreshPricingV1(
            orderId: "order_id",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func updateSurchargesV11() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "agreed_prices": [
                    {
                      "bid_thread_id": "bid_thread_id",
                      "counterparty_driver_id": "counterparty_driver_id",
                      "counterparty_off_chrt_org_data_id": "counterparty_off_chrt_org_data_id",
                      "counterparty_org_id": "counterparty_org_id",
                      "order_billing_quote_id": "order_billing_quote_id",
                      "relationship_type": "receivable",
                      "task_group_id": "task_group_id"
                    }
                  ],
                  "invoice_line_items": [
                    {
                      "_id": "_id",
                      "awb_number": "awb_number",
                      "billing_line_key": "billing_line_key",
                      "billing_period_id": "billing_period_id",
                      "counterparty_driver_id": "counterparty_driver_id",
                      "counterparty_off_chrt_org_data_id": "counterparty_off_chrt_org_data_id",
                      "counterparty_org_id": "counterparty_org_id",
                      "created_at_timestamp": "2024-01-15T09:30:00Z",
                      "created_by_user_id": "created_by_user_id",
                      "currency_code": "USD",
                      "currency_conversion": {
                        "conversion_rate": 1.1,
                        "source_currency_code": "USD",
                        "source_unit_price": 1.1
                      },
                      "description": "description",
                      "edited_by_user": true,
                      "export_ref__sage__item_id": "export_ref__sage__item_id",
                      "generated_by_pricing": true,
                      "invoice_id": "invoice_id",
                      "invoice_type": "accounts_receivable",
                      "last_edited_at_timestamp": "2024-01-15T09:30:00Z",
                      "last_edited_by_user_id": "last_edited_by_user_id",
                      "line_item_type": "base_rate",
                      "needs_review": true,
                      "order_id": "order_id",
                      "owned_by_org_id": "owned_by_org_id",
                      "quantity": 1.1,
                      "rate_sheet_id": "rate_sheet_id",
                      "rate_sheet_revision": 1,
                      "schema_version": 1,
                      "shipper_account_id": "shipper_account_id",
                      "source_order_billing_quote_id": "source_order_billing_quote_id",
                      "status": "draft",
                      "task_group_id": "task_group_id",
                      "task_ids": [
                        "task_ids"
                      ],
                      "task_short_ids": [
                        "12345-67890"
                      ],
                      "tax_percentage": 1.1,
                      "total_amount": 1.1,
                      "unit": "each",
                      "unit_price": 1.1
                    }
                  ],
                  "order_billing_state": {
                    "_id": "_id",
                    "air_waybill_billing_selections": [
                      {
                        "awb_number": "awb_number",
                        "billing_type": "billed",
                        "last_edited_at_timestamp": "2024-01-15T09:30:00Z",
                        "last_edited_by_user_id": "last_edited_by_user_id"
                      }
                    ],
                    "created_at_timestamp": "2024-01-15T09:30:00Z",
                    "created_by_user_id": "created_by_user_id",
                    "enabled_surcharge_types": [
                      "equipment"
                    ],
                    "last_edited_at_timestamp": "2024-01-15T09:30:00Z",
                    "last_edited_by_user_id": "last_edited_by_user_id",
                    "onboard_courier_service_durations": [
                      {
                        "days": 1,
                        "last_edited_at_timestamp": "2024-01-15T09:30:00Z",
                        "last_edited_by_user_id": "last_edited_by_user_id",
                        "nights": 1,
                        "task_group_id": "task_group_id"
                      }
                    ],
                    "order_id": "order_id",
                    "owned_by_org_id": "owned_by_org_id",
                    "rate_sheet_selections": [
                      {
                        "billing_type": "billed",
                        "relationship_type": "receivable",
                        "selection_source": "default",
                        "task_group_id": "task_group_id"
                      }
                    ],
                    "schema_version": 1,
                    "unpriced_reasons": [
                      {
                        "code": "no_rate_sheet"
                      }
                    ]
                  },
                  "task_group_ids": [
                    "task_group_ids"
                  ],
                  "unpriced_reasons": [
                    {
                      "code": "no_rate_sheet",
                      "rate_sheet_id": "rate_sheet_id",
                      "relationship_type": "receivable",
                      "rule_key": "rule_key",
                      "task_group_id": "task_group_id",
                      "task_id": "task_id"
                    }
                  ]
                }
                """#.utf8
            )
        )
        let client = ChrtClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = OrderPricingRes(
            agreedPrices: Optional([
                OrderAgreedPrice1(
                    bidThreadId: Optional("bid_thread_id"),
                    counterpartyDriverId: Optional("counterparty_driver_id"),
                    counterpartyOffChrtOrgDataId: Optional("counterparty_off_chrt_org_data_id"),
                    counterpartyOrgId: Optional("counterparty_org_id"),
                    orderBillingQuoteId: Optional("order_billing_quote_id"),
                    relationshipType: BillingRelationshipTypeEnum1.receivable,
                    taskGroupId: "task_group_id"
                )
            ]),
            invoiceLineItems: Optional([
                InvoiceLineItem1(
                    id: "_id",
                    awbNumber: Optional("awb_number"),
                    billingLineKey: Optional("billing_line_key"),
                    billingPeriodId: Optional("billing_period_id"),
                    counterpartyDriverId: Optional("counterparty_driver_id"),
                    counterpartyOffChrtOrgDataId: Optional("counterparty_off_chrt_org_data_id"),
                    counterpartyOrgId: Optional("counterparty_org_id"),
                    createdAtTimestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                    createdByUserId: Optional("created_by_user_id"),
                    currencyCode: BillingCurrencyCodeEnum1.usd,
                    currencyConversion: Optional(InvoiceLineItemCurrencyConversion1(
                        conversionRate: 1.1,
                        sourceCurrencyCode: BillingCurrencyCodeEnum1.usd,
                        sourceUnitPrice: 1.1
                    )),
                    description: "description",
                    editedByUser: Optional(true),
                    exportRefSageItemId: Optional("export_ref__sage__item_id"),
                    generatedByPricing: Optional(true),
                    invoiceId: Optional("invoice_id"),
                    invoiceType: InvoiceTypeEnum1.accountsReceivable,
                    lastEditedAtTimestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                    lastEditedByUserId: Optional("last_edited_by_user_id"),
                    lineItemType: InvoiceLineItemTypeEnum1.baseRate,
                    needsReview: Optional(true),
                    orderId: Optional("order_id"),
                    ownedByOrgId: "owned_by_org_id",
                    quantity: 1.1,
                    rateSheetId: Optional("rate_sheet_id"),
                    rateSheetRevision: Optional(1),
                    schemaVersion: 1,
                    shipperAccountId: Optional("shipper_account_id"),
                    sourceOrderBillingQuoteId: Optional("source_order_billing_quote_id"),
                    status: Optional(InvoiceLineItemStatusEnum1.draft),
                    taskGroupId: Optional("task_group_id"),
                    taskIds: Optional([
                        "task_ids"
                    ]),
                    taskShortIds: Optional([
                        "12345-67890"
                    ]),
                    taxPercentage: Optional(1.1),
                    totalAmount: Optional(1.1),
                    unit: Optional(InvoiceLineItemUnitEnum1.each),
                    unitPrice: 1.1
                )
            ]),
            orderBillingState: Optional(OrderBillingState1(
                id: "_id",
                airWaybillBillingSelections: Optional([
                    AirWaybillBillingSelection1(
                        awbNumber: "awb_number",
                        billingType: AirWaybillBillingTypeEnum1.billed,
                        lastEditedAtTimestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                        lastEditedByUserId: "last_edited_by_user_id"
                    )
                ]),
                createdAtTimestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                createdByUserId: Optional("created_by_user_id"),
                enabledSurchargeTypes: Optional([
                    OrderBillingSurchargeTypeEnum1.equipment
                ]),
                lastEditedAtTimestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                lastEditedByUserId: Optional("last_edited_by_user_id"),
                onboardCourierServiceDurations: Optional([
                    OnboardCourierServiceDuration1(
                        days: 1,
                        lastEditedAtTimestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                        lastEditedByUserId: "last_edited_by_user_id",
                        nights: 1,
                        taskGroupId: "task_group_id"
                    )
                ]),
                orderId: "order_id",
                ownedByOrgId: "owned_by_org_id",
                rateSheetSelections: Optional([
                    RateSheetSelection1(
                        billingType: RateSheetBillingTypeEnum1.billed,
                        relationshipType: BillingRelationshipTypeEnum1.receivable,
                        selectionSource: RateSheetSelectionSourceEnum1.default,
                        taskGroupId: "task_group_id"
                    )
                ]),
                schemaVersion: 1,
                unpricedReasons: Optional([
                    UnpricedReason1(
                        code: UnpricedReasonCodeEnum1.noRateSheet
                    )
                ])
            )),
            taskGroupIds: Optional([
                "task_group_ids"
            ]),
            unpricedReasons: Optional([
                UnpricedReason1(
                    code: UnpricedReasonCodeEnum1.noRateSheet,
                    rateSheetId: Optional("rate_sheet_id"),
                    relationshipType: Optional(BillingRelationshipTypeEnum1.receivable),
                    ruleKey: Optional("rule_key"),
                    taskGroupId: Optional("task_group_id"),
                    taskId: Optional("task_id")
                )
            ])
        )
        let response = try await client.billingNew.orders.updateSurchargesV1(
            orderId: "order_id",
            request: .init(enabledSurchargeTypes: [
                .equipment
            ]),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func getPricingV11() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "agreed_prices": [
                    {
                      "bid_thread_id": "bid_thread_id",
                      "counterparty_driver_id": "counterparty_driver_id",
                      "counterparty_off_chrt_org_data_id": "counterparty_off_chrt_org_data_id",
                      "counterparty_org_id": "counterparty_org_id",
                      "order_billing_quote_id": "order_billing_quote_id",
                      "relationship_type": "receivable",
                      "task_group_id": "task_group_id"
                    }
                  ],
                  "invoice_line_items": [
                    {
                      "_id": "_id",
                      "awb_number": "awb_number",
                      "billing_line_key": "billing_line_key",
                      "billing_period_id": "billing_period_id",
                      "counterparty_driver_id": "counterparty_driver_id",
                      "counterparty_off_chrt_org_data_id": "counterparty_off_chrt_org_data_id",
                      "counterparty_org_id": "counterparty_org_id",
                      "created_at_timestamp": "2024-01-15T09:30:00Z",
                      "created_by_user_id": "created_by_user_id",
                      "currency_code": "USD",
                      "currency_conversion": {
                        "conversion_rate": 1.1,
                        "source_currency_code": "USD",
                        "source_unit_price": 1.1
                      },
                      "description": "description",
                      "edited_by_user": true,
                      "export_ref__sage__item_id": "export_ref__sage__item_id",
                      "generated_by_pricing": true,
                      "invoice_id": "invoice_id",
                      "invoice_type": "accounts_receivable",
                      "last_edited_at_timestamp": "2024-01-15T09:30:00Z",
                      "last_edited_by_user_id": "last_edited_by_user_id",
                      "line_item_type": "base_rate",
                      "needs_review": true,
                      "order_id": "order_id",
                      "owned_by_org_id": "owned_by_org_id",
                      "quantity": 1.1,
                      "rate_sheet_id": "rate_sheet_id",
                      "rate_sheet_revision": 1,
                      "schema_version": 1,
                      "shipper_account_id": "shipper_account_id",
                      "source_order_billing_quote_id": "source_order_billing_quote_id",
                      "status": "draft",
                      "task_group_id": "task_group_id",
                      "task_ids": [
                        "task_ids"
                      ],
                      "task_short_ids": [
                        "12345-67890"
                      ],
                      "tax_percentage": 1.1,
                      "total_amount": 1.1,
                      "unit": "each",
                      "unit_price": 1.1
                    }
                  ],
                  "order_billing_state": {
                    "_id": "_id",
                    "air_waybill_billing_selections": [
                      {
                        "awb_number": "awb_number",
                        "billing_type": "billed",
                        "last_edited_at_timestamp": "2024-01-15T09:30:00Z",
                        "last_edited_by_user_id": "last_edited_by_user_id"
                      }
                    ],
                    "created_at_timestamp": "2024-01-15T09:30:00Z",
                    "created_by_user_id": "created_by_user_id",
                    "enabled_surcharge_types": [
                      "equipment"
                    ],
                    "last_edited_at_timestamp": "2024-01-15T09:30:00Z",
                    "last_edited_by_user_id": "last_edited_by_user_id",
                    "onboard_courier_service_durations": [
                      {
                        "days": 1,
                        "last_edited_at_timestamp": "2024-01-15T09:30:00Z",
                        "last_edited_by_user_id": "last_edited_by_user_id",
                        "nights": 1,
                        "task_group_id": "task_group_id"
                      }
                    ],
                    "order_id": "order_id",
                    "owned_by_org_id": "owned_by_org_id",
                    "rate_sheet_selections": [
                      {
                        "billing_type": "billed",
                        "relationship_type": "receivable",
                        "selection_source": "default",
                        "task_group_id": "task_group_id"
                      }
                    ],
                    "schema_version": 1,
                    "unpriced_reasons": [
                      {
                        "code": "no_rate_sheet"
                      }
                    ]
                  },
                  "task_group_ids": [
                    "task_group_ids"
                  ],
                  "unpriced_reasons": [
                    {
                      "code": "no_rate_sheet",
                      "rate_sheet_id": "rate_sheet_id",
                      "relationship_type": "receivable",
                      "rule_key": "rule_key",
                      "task_group_id": "task_group_id",
                      "task_id": "task_id"
                    }
                  ]
                }
                """#.utf8
            )
        )
        let client = ChrtClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = OrderPricingRes(
            agreedPrices: Optional([
                OrderAgreedPrice1(
                    bidThreadId: Optional("bid_thread_id"),
                    counterpartyDriverId: Optional("counterparty_driver_id"),
                    counterpartyOffChrtOrgDataId: Optional("counterparty_off_chrt_org_data_id"),
                    counterpartyOrgId: Optional("counterparty_org_id"),
                    orderBillingQuoteId: Optional("order_billing_quote_id"),
                    relationshipType: BillingRelationshipTypeEnum1.receivable,
                    taskGroupId: "task_group_id"
                )
            ]),
            invoiceLineItems: Optional([
                InvoiceLineItem1(
                    id: "_id",
                    awbNumber: Optional("awb_number"),
                    billingLineKey: Optional("billing_line_key"),
                    billingPeriodId: Optional("billing_period_id"),
                    counterpartyDriverId: Optional("counterparty_driver_id"),
                    counterpartyOffChrtOrgDataId: Optional("counterparty_off_chrt_org_data_id"),
                    counterpartyOrgId: Optional("counterparty_org_id"),
                    createdAtTimestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                    createdByUserId: Optional("created_by_user_id"),
                    currencyCode: BillingCurrencyCodeEnum1.usd,
                    currencyConversion: Optional(InvoiceLineItemCurrencyConversion1(
                        conversionRate: 1.1,
                        sourceCurrencyCode: BillingCurrencyCodeEnum1.usd,
                        sourceUnitPrice: 1.1
                    )),
                    description: "description",
                    editedByUser: Optional(true),
                    exportRefSageItemId: Optional("export_ref__sage__item_id"),
                    generatedByPricing: Optional(true),
                    invoiceId: Optional("invoice_id"),
                    invoiceType: InvoiceTypeEnum1.accountsReceivable,
                    lastEditedAtTimestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                    lastEditedByUserId: Optional("last_edited_by_user_id"),
                    lineItemType: InvoiceLineItemTypeEnum1.baseRate,
                    needsReview: Optional(true),
                    orderId: Optional("order_id"),
                    ownedByOrgId: "owned_by_org_id",
                    quantity: 1.1,
                    rateSheetId: Optional("rate_sheet_id"),
                    rateSheetRevision: Optional(1),
                    schemaVersion: 1,
                    shipperAccountId: Optional("shipper_account_id"),
                    sourceOrderBillingQuoteId: Optional("source_order_billing_quote_id"),
                    status: Optional(InvoiceLineItemStatusEnum1.draft),
                    taskGroupId: Optional("task_group_id"),
                    taskIds: Optional([
                        "task_ids"
                    ]),
                    taskShortIds: Optional([
                        "12345-67890"
                    ]),
                    taxPercentage: Optional(1.1),
                    totalAmount: Optional(1.1),
                    unit: Optional(InvoiceLineItemUnitEnum1.each),
                    unitPrice: 1.1
                )
            ]),
            orderBillingState: Optional(OrderBillingState1(
                id: "_id",
                airWaybillBillingSelections: Optional([
                    AirWaybillBillingSelection1(
                        awbNumber: "awb_number",
                        billingType: AirWaybillBillingTypeEnum1.billed,
                        lastEditedAtTimestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                        lastEditedByUserId: "last_edited_by_user_id"
                    )
                ]),
                createdAtTimestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                createdByUserId: Optional("created_by_user_id"),
                enabledSurchargeTypes: Optional([
                    OrderBillingSurchargeTypeEnum1.equipment
                ]),
                lastEditedAtTimestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                lastEditedByUserId: Optional("last_edited_by_user_id"),
                onboardCourierServiceDurations: Optional([
                    OnboardCourierServiceDuration1(
                        days: 1,
                        lastEditedAtTimestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                        lastEditedByUserId: "last_edited_by_user_id",
                        nights: 1,
                        taskGroupId: "task_group_id"
                    )
                ]),
                orderId: "order_id",
                ownedByOrgId: "owned_by_org_id",
                rateSheetSelections: Optional([
                    RateSheetSelection1(
                        billingType: RateSheetBillingTypeEnum1.billed,
                        relationshipType: BillingRelationshipTypeEnum1.receivable,
                        selectionSource: RateSheetSelectionSourceEnum1.default,
                        taskGroupId: "task_group_id"
                    )
                ]),
                schemaVersion: 1,
                unpricedReasons: Optional([
                    UnpricedReason1(
                        code: UnpricedReasonCodeEnum1.noRateSheet
                    )
                ])
            )),
            taskGroupIds: Optional([
                "task_group_ids"
            ]),
            unpricedReasons: Optional([
                UnpricedReason1(
                    code: UnpricedReasonCodeEnum1.noRateSheet,
                    rateSheetId: Optional("rate_sheet_id"),
                    relationshipType: Optional(BillingRelationshipTypeEnum1.receivable),
                    ruleKey: Optional("rule_key"),
                    taskGroupId: Optional("task_group_id"),
                    taskId: Optional("task_id")
                )
            ])
        )
        let response = try await client.billingNew.orders.getPricingV1(
            orderId: "order_id",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func taxEstimatesV11() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                [
                  {
                    "calculation": {
                      "currency_code": "USD",
                      "net_amounts": {
                        "key": 1.1
                      },
                      "subtotal": 1.1,
                      "tax_breakdown": [
                        {
                          "applies_to_line_item_types": [
                            "base_rate"
                          ],
                          "name": "name",
                          "percentage": 1.1,
                          "tax_amount": 1.1,
                          "tax_configuration_id": "tax_configuration_id",
                          "taxable_amount": 1.1
                        }
                      ],
                      "tax_total": 1.1,
                      "total_amount": 1.1
                    },
                    "invoice": {
                      "counterparty_driver_id": "counterparty_driver_id",
                      "counterparty_off_chrt_org_data_id": "counterparty_off_chrt_org_data_id",
                      "counterparty_org_id": "counterparty_org_id",
                      "currency_code": "USD",
                      "description": "description",
                      "export_ref__sage__customer_id": "export_ref__sage__customer_id",
                      "export_ref__sage__department_id": "export_ref__sage__department_id",
                      "invoice_type": "accounts_receivable",
                      "name": "name",
                      "period_end_at_timestamp": "2024-01-15T09:30:00Z",
                      "period_start_at_timestamp": "2024-01-15T09:30:00Z",
                      "schema_version": 1
                    },
                    "invoice_line_items": [
                      {
                        "_id": "_id",
                        "created_at_timestamp": "2024-01-15T09:30:00Z",
                        "currency_code": "USD",
                        "description": "description",
                        "invoice_type": "accounts_receivable",
                        "last_edited_at_timestamp": "2024-01-15T09:30:00Z",
                        "line_item_type": "base_rate",
                        "owned_by_org_id": "owned_by_org_id",
                        "quantity": 1.1,
                        "schema_version": 1,
                        "task_short_ids": [
                          "12345-67890"
                        ],
                        "unit_price": 1.1
                      }
                    ],
                    "tax_configurations_by_line_item_id": {
                      "key": {
                        "_id": "_id",
                        "created_at_timestamp": "2024-01-15T09:30:00Z",
                        "created_by_user_id": "created_by_user_id",
                        "last_edited_at_timestamp": "2024-01-15T09:30:00Z",
                        "last_edited_by_user_id": "last_edited_by_user_id",
                        "name": "name",
                        "owned_by_org_id": "owned_by_org_id",
                        "schema_version": 1
                      }
                    },
                    "unresolved_tax_charges": [
                      {
                        "invoice_line_item_id": "invoice_line_item_id"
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
            InvoicePreviewRes(
                calculation: InvoiceTaxCalculation1(
                    currencyCode: BillingCurrencyCodeEnum1.usd,
                    netAmounts: Optional([
                        "key": 1.1
                    ]),
                    subtotal: 1.1,
                    taxBreakdown: Optional([
                        CalculatedInvoiceTax1(
                            appliesToLineItemTypes: [
                                InvoiceLineItemTypeEnum1.baseRate
                            ],
                            name: "name",
                            percentage: 1.1,
                            taxAmount: 1.1,
                            taxConfigurationId: "tax_configuration_id",
                            taxableAmount: 1.1
                        )
                    ]),
                    taxTotal: 1.1,
                    totalAmount: 1.1
                ),
                invoice: InvoiceClientCreate1(
                    counterpartyDriverId: Optional("counterparty_driver_id"),
                    counterpartyOffChrtOrgDataId: Optional("counterparty_off_chrt_org_data_id"),
                    counterpartyOrgId: Optional("counterparty_org_id"),
                    currencyCode: BillingCurrencyCodeEnum1.usd,
                    description: Optional("description"),
                    exportRefSageCustomerId: Optional("export_ref__sage__customer_id"),
                    exportRefSageDepartmentId: Optional("export_ref__sage__department_id"),
                    invoiceType: InvoiceTypeEnum1.accountsReceivable,
                    name: Optional("name"),
                    periodEndAtTimestamp: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    periodStartAtTimestamp: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    schemaVersion: 1
                ),
                invoiceLineItems: Optional([
                    InvoiceLineItem1(
                        id: "_id",
                        createdAtTimestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                        currencyCode: BillingCurrencyCodeEnum1.usd,
                        description: "description",
                        invoiceType: InvoiceTypeEnum1.accountsReceivable,
                        lastEditedAtTimestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                        lineItemType: InvoiceLineItemTypeEnum1.baseRate,
                        ownedByOrgId: "owned_by_org_id",
                        quantity: 1.1,
                        schemaVersion: 1,
                        taskShortIds: Optional([
                            "12345-67890"
                        ]),
                        unitPrice: 1.1
                    )
                ]),
                taxConfigurationsByLineItemId: Optional([
                    "key": Optional(TaxConfiguration1(
                        id: "_id",
                        createdAtTimestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                        createdByUserId: "created_by_user_id",
                        lastEditedAtTimestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                        lastEditedByUserId: "last_edited_by_user_id",
                        name: "name",
                        ownedByOrgId: "owned_by_org_id",
                        schemaVersion: 1
                    ))
                ]),
                unresolvedTaxCharges: Optional([
                    UnresolvedTaxCharge1(
                        invoiceLineItemId: "invoice_line_item_id"
                    )
                ])
            )
        ]
        let response = try await client.billingNew.orders.taxEstimatesV1(
            orderId: "order_id",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }
}