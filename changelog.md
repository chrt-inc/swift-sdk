## 2.0.0 - 2026-12-18
### Breaking Changes
* **`OrdersForProvidersQuery`** — changed from a plain struct to a discriminated enum; replace direct initializer calls (e.g. `OrdersForProvidersQuery(expand:filters:page:search:sort:)`) with the appropriate enum case such as `.shippingOrdersExpandedListForProviderOperatorsV2(...)`.
* **`ExpandedClient.listForProviderOperatorsV2`** — request parameter type changed from `OrdersForProvidersQuery` to `Requests.OrdersForProvidersListExecutionReq` and return type changed from `OrdersExpandedListForProviderRes` to `OrdersForProvidersExecutionRes`; update all call sites accordingly.
* **`OrdersForProvidersFilters` timestamp properties** — all timestamp filter fields (e.g. `cancelledAtTimestampGte`, `completedAtTimestampLte`) changed from `Date?` to `OrdersForProvidersFilterTime?`; update all construction and decoding sites to use the new type.
* **Wire serialization of `OrdersForProvidersQuery`** — JSON shape changed from flat `expand`/`filters`/`page`/`sort` keys to `{ "request": {...}, "method": "..." }`; any code that manually constructs or parses this JSON must be updated.
### Added
* **`ExpandedClient.listByTaskForProviderOperatorsV1`**, **`searchByTaskForProviderOperatorsV1`**, and **`searchForProviderOperatorsV1`** — three new provider-operator endpoints for task-based listing and full-text order search.
* **`OrdersForProvidersExecutionRes`** — new response type returned by execution-mode endpoints, including `appliedTimeBounds` (`OrdersForProvidersExecutionTimes`), a paginated `items` array of `OrderExpandedForProvider`, and `totalCount`.
* **New execution-mode request types** — `Requests.OrdersForProvidersListExecutionReq`, `OrdersForProvidersListByTaskExecutionReq`, `OrdersForProvidersSearchExecutionReq`, and `OrdersForProvidersSearchByTaskExecutionReq` added for listing and searching orders with optional time overrides and task filters.
* **New task-filter and time-bound schema types** — `OrdersForProvidersTaskFilter`, `OrdersForProvidersFilterTime`, `OrdersForProvidersFixedTime`, `OrdersForProvidersExecutionTimes`, `OrdersForProvidersOrderTimeOverrides`, `OrdersForProvidersOrderTimes`, and several supporting filter types (`OrdersForProvidersPlannedWindowFilter`, `OrdersForProvidersTaskEventFilter`, `OrdersForProvidersTaskRadius`, `OrdersForProvidersTaskSelector`, etc.) added.
* **`OrderExpandedForProvider`** — new optional fields `coordinatorDepartments`, `coordinatorTaskListsToApplyAtOrderStagingExpanded`, and `providerRoles` added.

## 1.1149.0 - 2026-12-14
### Added
* **`OrderTemplateNewNotificationIntentAdHoc1`** — new schema type representing an ad-hoc notification intent with a `contactId` and optional per-channel event arrays (`emailEvents`, `pushEvents`, `smsEvents`).
* **`notificationIntentsAdHoc`** — new optional `[OrderTemplateNewNotificationIntentAdHoc1]?` field added to `OrderTemplateNew1`, `OrderTemplateNewCore1`, and `OrderTemplateNewExpanded1` response schemas.
* **`Requests.OrderTemplateNewClientCreate1.notificationIntentsAdHoc`** and **`Requests.OrderTemplateNewClientUpdate1.notificationIntentsAdHoc`** — new optional parameter for specifying ad-hoc notification intents when creating or updating order templates.

## 9.0.0 - 2026-12-01
### Breaking Changes
* **`Requests.AnalyticsTimePeriodReq`** — struct renamed to `Requests.AnalyticsOrdersCountReq`; update all references to use the new name.
* **`ShippingClient.retrieveOrdersCountV1`** — the `request` parameter type changed from `Requests.AnalyticsTimePeriodReq` to `Requests.AnalyticsOrdersCountReq`; update all call sites accordingly.
### Added
* **`AnalyticsOrdersCountReq.orderStatuses`** — new optional `[OrderStatusEnum1]?` field that filters the order-count analytics response to only the specified order statuses.

## 8.0.0 - 2026-12-01
### Breaking Changes
* **`Requests.CargoClientUpdate1`** and **`Requests.TaskClientUpdate1`** — structs removed; migrate to the purpose-specific granular request types (`CargoClientUpdateAwbNumber1`, `update_operations`, `update_comments`, etc.) and their corresponding client methods.
* **`CargoClient.updateV1`** and **`TaskClient.updateV1`** — methods removed; replace call sites with the corresponding granular update methods on each client.
* **`BidThreadsClient.listForBidderV1`**, **`ListingsClient.createV1`**, and **`TasksClient.locationFromReferenceV1`** — deprecated methods removed; migrate to `listForDriverBidderV1`/`listForProviderBidderV1`, `createForDriversV1`/`createForProvidersV1`, and `location/from_contact` or `location/from_coordinator_shipper_account` respectively.
* **`Role`**, **`AuthzActionEnum`**, **`OrgRoleEnum`**, **`ChrtManagedRoleEnum1`**, and **`PermissionEnum1`** — new cases added and/or existing cases removed across these enums; exhaustive `switch` statements without a `default` branch will fail to compile — update all switch sites.
* **`Driver1`** location/timestamp fields, **`AuthzUserSelfRes.allowedOrgActions`** type, **`ChrtGptVoiceTranscriptItem.role`** type, and **`DriversClient.createV1`** method — removed or changed; update all references and decoding logic accordingly.
### Added
* **`MembersClient`** — new client at `client.orgs.members` with methods `createInvitationV1`, `listInvitationsV1`, `resendInvitationV1`, `revokeInvitationV1`, `removeMemberV1`, and `updateMemberRoleV1` for full organization member and WorkOS invitation management.
* **`UsersClient.addSuperUserV1`** and **`UsersClient.removeSuperUserV1`** — new endpoints for granting and revoking superUser status on a person within the caller's organization.
* **`UsersClient.listV1`** — new optional `filterKind` parameter (`UserKindEnum1?`) to filter provisioned authz users by kind.
* **New schema types** — `WorkOsInvitation`, `WorkOsOrganizationMembership`, `WorkOsMembershipRole`, `OrgInvitationListRes`, `ForbiddenRes`, `ForbiddenDenialRes`, `AuthzUserSelfResAllowedOrgActionsItem`, `RoleType`, and `Requests.OrgMemberRoleUpdateReq` added to support member management endpoints.

## 7.0.1 - 2026-11-29
* SDK regeneration
* Unable to analyze changes with AI, incrementing PATCH version.

## 7.0.0 - 2026-11-24
### Breaking Changes
* **`Requests.ListingClientCreate1`** — struct removed from the `Requests` namespace; update all references to use the top-level `ListingClientCreate1` type directly.
* **`ListingsClient.createV1`** — renamed to `createForDriversV1` and `createForProvidersV1`; the old `createV1` is deprecated — migrate call sites to the appropriate new method.
* **`ChrtManagedRoleEnum1`** — five new cases added (`.operator`, `.operationsManager`, `.sales`, `.billingContributor`, `.billingManager`); exhaustive `switch` statements without a `default` branch will fail to compile — add the new cases or a `default` branch.
* **`PermissionEnum1`** — 21 new cases added across the `chrtGpt`, `notifications`, `orgs`, `listing`, `operations`, `tracking`, `shippingIntegrations`, and `billing` permission families; exhaustive `switch` statements without a `default` branch will fail to compile — add the new cases or a `default` branch.
### Added
* **`ListingClientCreate1`** — new top-level public struct representing the request body for listing creation, with required fields `audience`, `listingDescription`, `taskGroupId`, and `taskGroupSummaryForBidders`, plus numerous optional fields.
* **`ListingsClient.createForDriversV1`** and **`ListingsClient.createForProvidersV1`** — new endpoints for creating listings targeted at driver and provider audiences respectively.
* **`BidThreadsClient.listForDriverBidderV1`** and **`BidThreadsClient.listForProviderBidderV1`** — new paginated endpoints for retrieving bid threads scoped to driver and provider bidders, with full filtering, sorting, and pagination support.

## 6.0.0 - 2026-11-22
### Breaking Changes
* **`NotificationEventsForOrgsEnum`** — seven new cases added (`.shippingIntegrationOrderArrivedPickup`, `.shippingIntegrationOrderPickedUp`, `.shippingIntegrationOrderDepartedPickup`, `.shippingIntegrationOrderArrivedDelivery`, `.shippingIntegrationOrderPodCaptured`, `.shippingIntegrationOrderFailedAttempt`, `.shippingIntegrationOrderOnHold`); exhaustive `switch` statements without a `default` branch will fail to compile and must add the new cases.
* **`NotificationEventsForUsersEnum`** — same seven new milestone cases added; exhaustive `switch` statements without a `default` branch will fail to compile and must add the new cases.
### Added
* **`ShippingIntegrationOrderMilestoneEvent1`** — new schema type representing a single courier milestone at a stop, with fields for event type, notification status, timestamp, signature name, and stop type.
* **`ShippingIntegrationOrderMilestoneEventTypeEnum1`** and **`ShippingIntegrationOrderStopTypeEnum1`** — new enums supporting milestone event classification and stop categorization.
* **`ShippingIntegrationOrderExpanded1.milestoneEvents`** — new optional `[ShippingIntegrationOrderMilestoneEvent1]?` field exposing milestone events directly on expanded shipping integration order responses.

## 5.0.0 - 2026-11-22
### Breaking Changes
* **`TaskGroupTypeaheadValue`** — new required `orderIds: [String]` field added to the struct; all existing call sites that construct `TaskGroupTypeaheadValue` must add the `orderIds:` argument to their initializer call.
### Changed
* **`TaskGroupsClient` typeahead** — the typeahead endpoint now also searches task groups where the caller's provider org is the coordinator (for operators and above), and the minimum required org role has been lowered from `driver` to `member`.

## 4.0.0 - 2026-11-20
### Breaking Changes
* **`TaskGroup1`** — new required `shortId: String` field added to the struct; all existing call sites that construct `TaskGroup1` must add the `shortId:` argument to their initializer call.
* **`TaskGroupTypeaheadFieldEnum`** — new `.shortId` case added to the enum; exhaustive `switch` statements without a `default` branch will fail to compile and must add a `.shortId` case.
### Added
* **`TaskExpanded`** — gains two new optional fields: `cargos: [Cargo1]?` and `taskArtifacts: [TaskArtifact1]?`, exposing cargo and artifact data directly on expanded task responses.

## 3.0.0 - 2026-11-19
### Breaking Changes
* **`AuthzUserPermissionsRes`** — two new required fields `missingCustomRoleIds` and `missingGroupIds` were added to the struct initializer; update all call sites to supply both arguments.
* **`ChrtManagedRoleEnum1`** — new `.admin` case added to the enum; exhaustive `switch` statements without a `default` branch will fail to compile and must add a `.admin` case.
### Added
* **`AuthzClient.permissions`** — new `PermissionsClient` sub-client exposing `previewV1(request:)` to preview permission grants for CHRT-managed roles, custom roles, and groups.
* **`AuthzPermissionGrantsRes`**, **`AuthzUserSelfRes`**, **`AuthzActionEnum`**, **`CustomRoleListItem`**, and **`GroupListItem`** — new schema types supporting the permissions preview and enriched authz responses.
* **`UserListItem`**, **`UserListItemCustomRole`**, and **`UserListItemGroup`** — new schema types representing users in list responses with their associated custom roles and groups.
* **`UserTypeaheadResult`**, **`UserTypeaheadValue`**, and **`UserTypeaheadFieldEnum`** — new schema types enabling user typeahead/autocomplete responses keyed by `displayName` or `emailAddress`.
* **`CreateDriverForOrgMemberReq`**, **`CreateDriverForSelfReq`**, **`TaskLocationFromContactReq`**, **`TaskLocationFromCoordinatorShipperAccountReq`**, and **`CargoClientUpdateDetails1`** — new request types for driver creation, task location resolution, and cargo detail updates.

## 2.0.0 - 2026-11-17
* feat!: add required billingType field to rate sheet request and schema types
* Several public request and schema structs gain a new required `billingType`
* field of type `RateSheetBillingTypeEnum1`. Because Swift struct initializers
* are positional and the field is non-optional, all existing call sites that
* construct `OrderRateSheetSelectionUpdateReq`, `RateSheetDefaultClientCreate1`,
* `RateSheetDefault1`, `RateSheetSelection1`, or
* `OrderTemplateNewRateSheetSelection1` will fail to compile without adding the
* new argument.
* Alongside the breaking changes, several new capabilities are introduced:
* `RateSheetsClient.listExpandedV1` returns a counterparty-enriched rate sheet
* list, `OrgsClient.listV1` lists the signed-in user's active organizations, and
* `InvoiceExpandedRes` now surfaces voided line items via the new
* `InvoiceVoidedLineItemExpandedRes` schema type.
* Key changes:
* `billingType: RateSheetBillingTypeEnum1` added as a required field/parameter to `OrderRateSheetSelectionUpdateReq`, `RateSheetDefaultClientCreate1`, `RateSheetDefault1`, `RateSheetSelection1`, and `OrderTemplateNewRateSheetSelection1`
* New `RateSheetBillingTypeEnum1` enum with `billed` and `notBilled` cases
* New `RateSheetsClient.listExpandedV1` method returning `RateSheetsExpandedListRes` with counterparty details
* New `OrgsClient.listV1` method returning `OrgListRes` / `OrgListItem` for the signed-in user's organizations
* New `InvoiceVoidedLineItemExpandedRes` schema type and `voidedInvoiceLineItems` optional field on `InvoiceExpandedRes`
* 🌿 Generated with Fern

## 1.1098.0 - 2026-11-17
### Added
* **`InvoiceVoidedLineItem1`** — new schema type representing a snapshot of a voided invoice line item, carrying billing fields such as `invoiceLineItemId`, `currencyCode`, `quantity`, `unitPrice`, `totalAmount`, and optional AWB, task, and rate-sheet associations.
* **`voidedInvoiceLineItems`** — new optional `[InvoiceVoidedLineItem1]?` field added to both the invoice void response and `Invoice1`, exposing a copy of every line item the voided invoice held; defaults to `nil` so existing code is unaffected.
### Changed
* **`InvoicesClient.voidV1`** — updated void behavior: charges now return to their pre-approval state (finalized charges revert to approved rather than draft), tax rows are deleted, and the voided invoice retains a copy of all line items and its total.

## 3.1.0 - 2026-11-17
### Added
* **`OrdersClient.updateAirWaybillBillingSelectionV1(orderId:request:)`** — marks one AWB on an order as `billed` or `tracked_only`; tracked-only deletes uninvoiced charges and re-prices, returning an `OrderPricingRes`.
* **`AirWaybillBillingTypeEnum1`** — new enum with `billed` and `trackedOnly` cases representing how an AWB is treated for billing.
* **`AirWaybillBillingSelection1`** — new schema type capturing an AWB's billing type selection along with audit timestamps and user ID.
* **`Requests.OrderAirWaybillBillingSelectionUpdateReq`** — new request type accepted by `updateAirWaybillBillingSelectionV1`, carrying `awbNumber` and `billingType`.
* **`OrderBillingState1.airWaybillBillingSelections`** — new optional `[AirWaybillBillingSelection1]?` field surfacing per-AWB billing selections on the order billing state; **`CreateInvoiceLineItemsFromAwbCostsRejectedReasonEnum1.trackedOnly`** — new rejection reason case for AWBs marked tracked-only.

## 3.0.0 - 2026-11-17
### Breaking Changes
* **`RateSheetUsageRes`** — gains a new required `orderTemplateCount: Int` field; existing code constructing or decoding this struct will fail to compile or throw at runtime. Add `orderTemplateCount:` to all call sites and ensure server responses include `order_template_count`.
* **`RateSheetSelectionSourceEnum1`** — new `template` case added; exhaustive `switch` statements over this enum will fail to compile. Add a `default` case or handle the new value explicitly.
### Added
* **`OrderTemplateNewRateSheetSelection1`** — new schema type representing a per-task-group rate sheet selection, carrying counterparty identifiers, an optional rate sheet ID, and a required `relationshipType`.
* **`enabledSurchargeTypes`** — new optional `[OrderBillingSurchargeTypeEnum1]?` field on `OrderTemplateNew1`, `OrderTemplateNewCore1`, `OrderTemplateNewExpanded1`, and the corresponding create/update request types.
* **`rateSheetSelections`** — new optional `[OrderTemplateNewRateSheetSelection1]?` field on `OrderTemplateNewTaskGroup1` and the task group create/update request types, enabling rate sheet assignments at the task-group level within order templates.

## 2.0.0 - 2026-11-16
### Breaking Changes
* **`TasksClient.skipV1(taskId:requestOptions:)`** — now requires a new `request: Requests.TaskSkipReq` parameter; existing callers must add `request: .init()` (or a populated `TaskSkipReq`) to compile.
### Added
* **`TasksClient.updateAttemptTimestampV1(taskId:request:)`** — corrects when a task was attempted and restamps its submission time; accepts a `TaskAttemptTimestampUpdateReq` with a required `attemptedAtTimestamp`.
* **`TasksClient.updateSkipTimestampV1(taskId:request:)`** — corrects when a task was skipped and restamps its submission time; accepts a `TaskSkipTimestampUpdateReq` with a required `skippedAtTimestamp`.
* **`PrivateDataClient.updateV1(request:)`** — updates the IAC legal name and TSA assigned number printed on tender security forms, returning the updated `OrgPrivateData1`.
* **`OrgPrivateData1.iacLegalName`** and **`OrgPrivateData1.tsaAssignedNumber`** — new optional `String?` fields on the org private data schema; **`Task1.attemptSubmittedAtTimestamp`** and **`Task1.skipSubmittedAtTimestamp`** — new optional `Date?` fields tracking when attempt/skip actions were submitted.

## 1.1093.0 - 2026-11-13
### Added
* **`UsersClient.addGroupV1(userId:groupId:)`** — adds a user to a group in the caller's organization while preserving their other access assignments, returning the updated `User1`.
* **`UsersClient.removeGroupV1(userId:groupId:)`** — removes a user from a group in the caller's organization while preserving their other access assignments, returning the updated `User1`.
* **`UsersClient.listV1(...)`** — lists provisioned authz users with optional filtering by group, CHRT-managed role, or custom role, and supports pagination and sorting via `UserSortByEnum`.
* **`UsersClient.getPermissionsV1(userId:)`** — retrieves a user's catalog permission grants along with the role and group sources that confer each permission, returning `AuthzUserPermissionsRes`.
* **`AuthzUserPermissionsRes`**, **`AuthzUserPermissionRes`**, **`AuthzUserPermissionGroupRes`**, **`AuthzUserPermissionCustomRoleSourceRes`**, **`AuthzUserPermissionManagedRoleSourceRes`**, **`SourcesItem`**, **`UserListRes`**, and **`UserSortByEnum`** — new schema types supporting the permissions and user-list endpoints.

## 3.0.0 - 2026-11-11
### Breaking Changes
* **`OperationsTaskTypeEnum`** — two new cases (`quote` and `dispatch`) were added; exhaustive `switch` statements over this enum will fail to compile. Add a `default` case or handle the new values explicitly.
### Added
* **`OperationsTaskListDefaultsClient`** — new sub-client at `client.operations.operationsTaskListDefaults` with `deleteV1(operationsTaskListDefaultId:)`, `listV1()`, and `setV1(request:)` for managing per-shipper/service-line task-list defaults.
* **`OperationsTaskListDefault1`** — new response type returned by `OperationsTaskListDefaultsClient` methods, carrying counterparty identifiers, ownership metadata, and task lists to apply at order creation and staging.
* **`Requests.OperationsTaskListDefaultClientCreate1`** — new request body type for `setV1(request:)`.
* **`UserPrivateData1.workosSyncedAtTimestamp`** — new optional `Date?` field indicating when the user record was last synced with WorkOS.

## 2.0.0 - 2026-11-11
### Breaking Changes
* **`UsersClient`** — renamed to `UsersClient_`; update all type annotations and references from `UsersClient` to `UsersClient_` (the `client.users` property type changes accordingly).
* **`GroupsClient`** — renamed to `NotificationsGroupsClient`; update all type annotations and references from `GroupsClient` to `NotificationsGroupsClient` (the `client.notifications.groups` property type changes accordingly).
### Added
* **`AuthzClient`** — new sub-client at `client.authz` exposing `catalog`, `customRoles`, `groups`, and `users` sub-clients for authorization management.
* **`CustomRolesClient`** and **`GroupsClient`** (authz) — new sub-clients under `client.authz` for managing organization-scoped custom roles and authz groups, each with `createV1`, `getV1`, `listV1`, and `updateV1` methods.
* **`UsersClient`** (authz) — new sub-client at `client.authz.users` with `getV1(userId:)` and `updateAccessV1(userId:request:)` for reading and modifying a user's roles and group memberships.
* **`CatalogClient.getV1()`** — new method at `client.authz.catalog.getV1()` that lists all permissions a custom role can bundle and what each CHRT-managed role grants, returning `AuthzCatalogRes`.
* **`TaskClient`** — four new focused update methods (`updateAccountsV1`, `updateCommentsV1`, `updateContactsV1`, `updateOperationsV1`) replacing the deprecated general `updateV1`; new supporting response types (`CustomRole1`, `Group1`, `User1`, and list/enum types) added across the authz domain.

## 2.0.1 - 2026-11-10
* chore: update InvoiceCreateFromOrdersReq.periodStartAtTimestamp doc comment
* Clarify the documentation for `periodStartAtTimestamp` on
* `InvoiceCreateFromOrdersReq` to note that the period can also be
* derived from a cancelled order's cancellation day, in addition to
* completed or attempted delivery days.
* Key changes:
* Updated the doc comment on `periodStartAtTimestamp` to mention
* cancelled order cancellation days as a valid source for period
* derivation
* No public API surface, types, or behavior changed
* 🌿 Generated with Fern

## 2.0.0 - 2026-11-10
### Breaking Changes
* **`DispatchScienceContactInfoResponse1.id`** — type changed from `String?` to `Int?`; update all call sites that read or pass this field to use `Int` instead of `String`.
### Added
* **`CounterpartyOrgDataClient`** — new sub-client at `client.orgs.counterpartyOrgData` exposing `createV1(request:)`, `getV1(counterpartyOrgDataId:)`, `listV1(...)`, and `updateV1(counterpartyOrgDataId:request:)` for managing counterparty organisation records.
* **`CounterpartyOrgData1`** and **`CounterpartyOrgDataListRes`** — new response types returned by `CounterpartyOrgDataClient` methods, the latter including an `items` array and `totalCount`.
* **`CounterpartyInvoiceDetails1`**, **`CounterpartyInvoiceAddressBlock1`**, **`CounterpartyInvoiceRecipient1`**, and related enums — new supporting types for structured invoice configuration on counterparty records.
* **`Requests.CounterpartyOrgDataClientCreate1`** and **`Requests.CounterpartyOrgDataClientUpdate1`** — new request body types for creating and updating counterparty org data records.

## 2.0.0 - 2026-10-15
### Breaking Changes
* **`CargoByDriverClient.dataPointsPublicV1`** and **`TaskGroupByDriverClient.dataPointsPublicV1`** — both methods removed; migrate `CargoByDriverClient` callers to `lastSeenPublicV2(publicLinkToken:)` and `TaskGroupByDriverClient` callers to the authenticated `dataPointsV1` endpoint.
* **`CargoByDriverClient.lastSeenPublicV1`** and **`TaskGroupByDriverClient.lastSeenPublicV1`** — removed; replace with `lastSeenPublicV2(publicLinkToken:)` on the respective client, passing the token from sharing settings.
* **`CargoByDriverSharingSettings1.driverId`** and **`TaskGroupByDriverSharingSettings1.driverId`** — `driverId: String?` property removed from both types; remove any code reading or constructing these fields.
* **`Driver1` (as `driver` field type)** — the `driver` field on task group and cargo types now uses a `Driver` enum wrapper; update all usages from `Driver1(...)` to `Driver.driver1(Driver1(...))`.
### Added
* **`SharingSettingsClient.getCargoByDriverV1(taskGroupId:cargoId:)`** and **`SharingSettingsClient.getTaskGroupByDriverV1(taskGroupId:)`** — new methods to retrieve driver tracking sharing settings and public link expiry for cargo and task groups respectively.
* **`publicLinkToken: String?`** — new optional field on `CargoByDriverSharingSettings1` and `TaskGroupByDriverSharingSettings1` carrying the token used with the v2 public endpoints.
* **`CargoByDriverLastSeenPublicRes`** — new response type returned by `lastSeenPublicV2`, containing `cargoStatus`, `location`, `publicLinkExpiresAtTimestamp`, and `timestamp`.
* **`CargoByDriverSharingSettingsRes`**, **`TaskGroupByDriverSharingSettingsRes`**, and **`TaskGroupByDriverLastSeenPublicRes`** — new response wrapper types exposing sharing settings alongside `publicLinkExpiresAtTimestamp`.
* **`ShippingTaskGroupTrackingSharingUpdatedWebhookPayload`** — new struct representing webhook events fired when a task group's driver tracking sharing is toggled public or private.

## 2.0.0 - 2026-10-13
### Breaking Changes
* **`CargoOnFlightBookingSearch1.iataCassOfficeId`** — type changed from `String` to `String?`; update exhaustive pattern matches and direct uses to unwrap the optional.
* **`CargoOnFlightBookingSearchClientCreate1.iataCassOfficeId`** — changed from a required `String` parameter to an optional `String? = nil`; update call sites that pass it as a required positional argument.
### Added
* **`AirlineCargoAccountsClient`** — new sub-client at `client.orgs.airlineCargoAccounts` exposing `archiveV1`, `listV1`, and `updateV1` to manage an organisation's airline cargo accounts.
* **`AirlineCargoAccount1`**, **`AirlineCargoAccountListRes`**, **`AirlineCargoAccountIntegrationEnum1`**, **`AirlineCargoAccountSortByEnum`**, and **`Requests.AirlineCargoAccountClientUpdate1`** — new public types supporting the airline cargo accounts endpoints.
* **`airlineCargoAccountId`** — new optional `String?` field added to `CargoOnFlightBookingSearch1`, `CargoOnFlightBookingSearchClientCreate1`, and `CargoOnFlightBooking1` linking bookings to their airline cargo account.

## 5.0.0 - 2026-10-13
* feat!: replace VoiceClient/LivekitClient with CharlieClient and add new types
* Replace the `chrtGpt.voice` and `livekit` sub-clients with a new top-level
* `charlie` sub-client exposing CHRT's voice assistant. Several associated
* types are renamed or removed, and new Air Canada raw request/response types
* and a `Method` enum are introduced. User private data gains an optional
* `timeZone` field throughout.
* Key changes:
* Remove `ChrtGptClient.voice` (`VoiceClient`) and `ChrtClient.livekit` (`LivekitClient`); replace with `ChrtClient.charlie` (`CharlieClient`) exposing `startV1(request:requestOptions:)`
* Remove `ChrtGptVoiceDelegationEnum`, `ChrtGptVoiceStartRes`, and `Requests.ChrtGptVoiceStartReq`; replace with `CharlieStartRes` and `Requests.CharlieStartReq` (optional `timeZone` field)
* Rename `LiveKitHelloWorldStartRes` → `CharlieStartRes`; add `CargoOnFlightIntegrationsAirCanadaRawReq`, `CargoOnFlightIntegrationsAirCanadaRawRes`, and `Method` enum
* Add optional `timeZone: String?` to `UserPrivateData1`, `Requests.UserPrivateDataClientCreate1`, and `Requests.UserPrivateDataClientUpdate1` (with `timeZoneSetToNone`)
* 🌿 Generated with Fern

## 4.0.0 - 2026-10-12
### Breaking Changes
* **`Requests.CargoOnFlightBookingSearchClientCreate1`** — type removed from the `Requests` namespace; replace all references to `Requests.CargoOnFlightBookingSearchClientCreate1` with the top-level `CargoOnFlightBookingSearchClientCreate1` type directly.
* **`CargoaiClient.searchV1`** — the `request` parameter type changed from `Requests.CargoOnFlightBookingSearchClientCreate1` to `CargoOnFlightBookingSearchClientCreate1`; update call sites to pass the top-level type.
* **`CargoOnFlightIntegrationEnum1`** — gains a new `airCanada` case; exhaustive `switch` statements must add a `case .airCanada:` arm or a `default:` clause to compile.
### Added
* **`AirCanadaClient`** — new sub-client at `client.cargoOnFlightIntegrations.airCanada` exposing `bookV1`, `cancelV1`, and `searchV1` for the Air Canada cargo-on-flight integration.
* **`AirWaybillStockNumbersClient`** — new sub-client at `client.orgs.airWaybillStockNumbers` exposing `addV1`, `deleteV1`, `listV1`, `markAvailableV1`, `markUsedV1`, `summaryV1`, and `voidV1` to manage an organisation's AWB stock numbers.
* **`CargoOnFlightBookingSearchClientCreate1`** — new top-level public struct used as the request body for Air Canada flight searches, carrying origin/destination IATA codes, earliest departure date, IATA CASS office ID, schema version, and an optional `offsetDays`.
* **New AWB stock number types** — `AirWaybillStockNumber1`, `AirWaybillStockNumberListRes`, `AirWaybillStockNumbersAddRes`, `AirWaybillStockNumbersSummaryRes`, `AirWaybillStockNumberStatusEnum1`, `AirWaybillStockNumberSortByEnum`, and several request types added to support the new AWB stock number endpoints.
* **New Air Canada request types** — `CargoOnFlightIntegrationsAirCanadaBookReq` and `CargoOnFlightIntegrationsAirCanadaCancelReq` added to support the Air Canada integration endpoints.

## 3.0.0 - 2026-10-11
### Breaking Changes
* **`ChrtClient.agent`** — the `agent` property and `AgentClient` type are removed; access `LivekitClient` directly via `client.livekit` instead of `client.agent.livekit`.
* **`HelloWorldClient.startV1`** — the underlying HTTP path changed from `/agent/livekit/hello_world/start/v1` to `/livekit/hello_world/start/v1`; no code change needed but existing requests will fail until the server is updated.
### Added
* **`ChrtGptClient.voice`** — new `VoiceClient` sub-client accessible via `client.chrtGpt.voice`, exposing `startV1(request:requestOptions:)` to create a LiveKit room with a ChrtGPT voice agent and return a participant token.
* **`ChrtGptVoiceDelegationEnum`**, **`ChrtGptVoiceReq`**, and **`ChrtGptVoiceStartRes`** — new public types supporting the voice start endpoint.
* **`InternalDelegationOriginEnum`** — new enum (`temporalWorker`, `livekitVoiceAgent`) added as an optional `internalDelegationOrigin` field on `Caller`.
### Changed
* **`ConversationsClient.listV1`** — gains an optional `search: String?` parameter for full-text search over conversation summaries, titles, order short IDs, AWB numbers, and off-CHRT reference IDs.

## 2.0.0 - 2026-10-10
### Breaking Changes
* **`ChrtGptTitleEvent`** — type removed and the `.title(ChrtGptTitleEvent)` case removed from `ChrtGptEvent`; update exhaustive `switch` statements over `ChrtGptEvent` to remove the `title` arm.
* **`ChrtGptConversationRes`** — gains a new required `contextLimitTokens: Int` field; update all call sites that construct this type to supply the new argument.
* **`ChrtGptCompletedEvent`** — gains two new required fields `contextLimitTokens: Int` and `contextTokens: Int`; update all constructors accordingly.
* **`ChrtGptConversation1`** — gains a new required `titleSource: ChrtGptConversationTitleSourceEnum1` field and several new optional fields (`awbNumbers`, `contextTokens`, `offChrtReferenceIds`, `orderShortIds`, `summarizedTurnCount`, `summary`); update all constructors to pass `titleSource`.
### Added
* **`ConversationsClient.deleteManyV1`** — permanently deletes multiple ChrtGPT conversations by ID, skipping any that don't exist or don't belong to the caller.
* **`ConversationsClient.updateTitleV1`** — renames a ChrtGPT conversation; ChrtGPT will not auto-retitle it afterward.
* **`ChrtGptReqReasoningEffort`** and **`Verbosity`** — new enums controlling how thoroughly ChrtGPT reasons and how detailed its reply is; exposed as optional `reasoningEffort` and `verbosity` fields on `ChrtGptReq`.
* **`ChrtGptConversationTitleSourceEnum1`** — new enum (`fallback`, `ai`, `user`) indicating how a conversation's title was set.

## 2.1.0 - 2026-10-09
### Added
* **`RequestOptions.additionalBodyProperties`** — new optional `[String: JSONValue]?` field that merges arbitrary JSON values (booleans, numbers, arrays, objects, or `null`) into the request body; takes precedence over generated fields and `additionalBodyParameters` entries with the same key.
* **`JSONValue` literal conformances** — `JSONValue` now conforms to `ExpressibleByStringLiteral`, `ExpressibleByIntegerLiteral`, `ExpressibleByFloatLiteral`, `ExpressibleByBooleanLiteral`, `ExpressibleByArrayLiteral`, and `ExpressibleByDictionaryLiteral`, enabling ergonomic literal construction without explicit enum cases.
* **Per-endpoint retry opt-out** — internal `retriesDisabled` flag allows individual endpoints to suppress all retries, taking precedence over both client-level and per-request `maxRetries` configuration.

## 2.0.0 - 2026-10-09
### Added
* **`ChrtGptToolOutputEvent`** — new public struct representing a tool call result event, carrying `callId` and `output` fields.
* **`ChrtGptUserMessageItem`** — new public struct representing a user message payload with a `text` field.
* **`ChrtGptWebSearchEvent`** — new public struct representing an OpenAI web search event, with `action`, `itemId`, `queries`, and an optional `url` field.

## 1.1024.0 - 2026-10-08
### Added
* **`PublicDataS3ObjectClient`** — new sub-client at `client.orgs.publicData.s3Object` with `addV1`, `deleteV1`, `getS3ObjectMetadataV1`, and `getV1` methods for managing organization public data S3 objects such as logos.
* **`OrgPublicDataS3ObjectMetadata1`** — new response type returned by `PublicDataS3ObjectClient` methods, carrying file metadata fields including `contentType`, `filename`, `blurhash`, `id`, `s3KeyPrefix`, and upload provenance fields.
* **`ConnectionsClient.setShipperCoordinatorKnownShipperV1(connectionId:request:requestOptions:)`** — new method that sets the coordinator's known-shipper designation for a shipper connection and records who changed it and when.
* **`ConnectionsClient.listShippersForCoordinatorV1`** — gains a new optional `filterKnownShipper: Bool?` parameter; `ShipperCoordinatorConnection1` gains optional `knownShipper`, `knownShipperLastEditedAtTimestamp`, and `knownShipperLastEditedByUserId` fields.
* **`SpecialHandlingCodeEnum1`** and **`OrgPublicData1`** — approximately 45 new cargo special handling codes added to `SpecialHandlingCodeEnum1`; `OrgPublicData1` gains a new optional `orgPublicDataS3ObjectMetadataIds: [String]?` field.

## 2.0.0 - 2026-10-05
### Breaking Changes
* **`CargoOnFlightIntegrationsCargoAiSimulateAirlineResponseReqFwbStatus`** — renamed to `CargoOnFlightIntegrationsCargoAiSimulateAirlineResponseStatusEnum`; update all references to the old enum name.
* **`CargoOnFlightIntegrationsCargoAiSimulateAirlineResponseHouse.status`** — type changed from `StatusType` to `CargoOnFlightIntegrationsCargoAiSimulateAirlineResponseStatusEnum`; update any code that constructs or pattern-matches on this property.
### Added
* **`TaskGroupsExpandedClient.listForProviderOperatorsV1(filterOrderIds:)`** — new optional `filterOrderIds: [String]?` parameter for filtering expanded task group listings by order IDs.

## 1.1015.1 - 2026-10-03
* SDK regeneration
* Unable to analyze changes with AI, incrementing PATCH version.

## 1.1015.0 - 2026-10-01
### Added
* **`TasksClient.stageV1(taskId:requestOptions:)`** — new method that returns a task to `STAGED` status, correcting accidental completions, skips, or attempts; returns `Bool` indicating success.
* **`CargoOnFlightBookingSearchResult1.airlineConditions`** — new optional `String?` field carrying airline-specific conditions for a booking search result.
* **`CargoOnFlightBookingSearchResult1.airlineContacts`** — new optional `[String]?` field listing airline contact information on a booking search result.
* **`CargoOnFlightBookingSearchResult1.handlingInfoLink`** — new optional `String?` field providing a URL to handling information for a booking search result.
* **`CargoOnFlightBookingItineraryLeg1.aircraftCode`** — new optional `String?` field identifying the aircraft code on an itinerary leg.

## 1.1014.0 - 2026-10-01
### Added
* **`CargoOnFlightBookingAircraftBodyTypeEnum1`** — new enum with `widebody`, `narrowbody`, `freighter`, and `unknown` cases for classifying aircraft body types on flight legs.
* **`SpecialHandlingCodeEnum1`** — new enum covering 90+ IATA special handling codes; added as an optional `specialHandlingCodes` field on cargo booking, cargo item, and order template models.
* **`CargoOnFlightBookingRateCharge1`** — new struct representing a single charge in a rate breakdown; `CargoOnFlightBookingRate1` extended with richer optional fields including `allInRatePerKilogram`, `chargeableWeightKilograms`, `charges`, `netRatePerKilogram`, and `otherChargesDueCarrier`.
* **`CargoOnFlightBookingSearchesClient.getV1`** — now accepts six new optional query parameters (`filterBookable`, `filterAwbRequired`, `filterAircraftBodyType`, `filterCurrencyCode`, `sortBy`, `sortOrder`) for filtering and sorting booking search results.
* **New fields across cargo-on-flight schemas** — `aircraftBodyType` and `integrationBodyType` on `CargoOnFlightBookingItineraryLeg1`; `originGroundHandlingAgentAddress` and `originGroundHandlingAgentName` on `CargoOnFlightBookingFlightLeg1`, `CargoOnFlightBookingItinerary1`, and `CargoOnFlightBookingSearchResult1`; `offsetDays` on `CargoOnFlightBookingSearch1` and `CargoOnFlightBookingSearchClientCreate1`.
* **New event and enum values** — `cargoOnFlightBooking` and `cargoOnFlightBookingSearch` entities on `OrderEventEntity1`; 10 new `shippingCargoOnFlightBooking.*` cases on `OrderEventActionEnum1`; `cargoOnFlightCargoManifested`, `cargoOnFlightCargoRecovered` on `CargoOnFlightTaskActionEnum1`; `cargoOnFlightIntegrationSync` on `OrderEventSystemActorEnum1`; and `CargoOnFlightBookingSearchResultSortByEnum` with `departure`, `latestAcceptance`, and `price` cases.

## 2.1.0 - 2026-09-29
### Added
* **`CargoOnFlightIntegrationsClient`** — new client at `ChrtClient.cargoOnFlightIntegrations` exposing a `cargoai` sub-client with `bookV1`, `cancelV1`, `refreshV1`, `searchV1`, and `searchContinueV1` methods for managing CargoAi flight bookings.
* **`CargoOnFlightBookingsClient`** — new client at `ShippingClient.cargoOnFlightBookings` with `cancelV1`, `createV1`, `deleteDraftV1`, `listV1`, and `getV1` methods for full cargo-on-flight booking lifecycle management.
* **`CargoOnFlightBookingSearchesClient`** — new client at `ShippingClient.cargoOnFlightBookingSearches` with `listV1` and `getV1` methods for retrieving booking searches and their results.
* **`IataCassOfficesClient`** — new client at `OrgsClient.iataCassOffices` with `archiveV1`, `listV1`, `updateV1`, and `getV1` methods for managing an organization's IATA CASS offices.
* **New schemas and enums** — adds booking, search, and IATA CASS office model types (e.g., `CargoOnFlightBooking1`, `CargoOnFlightBookingSearch1`, `IataCassOffice1`) along with supporting request types, paginated list responses, and new enum cases including `cargoOnFlightBooking` on `FlightLegProvenanceEnum1`.

## 2.0.0 - 2026-09-25
### Breaking Changes
* **`CalculatedInvoiceTax1.invoiceLineItemId`** — the required `String` property has been removed and replaced by the optional `invoiceLineItemIds: [String]?`; update all initializer call sites to use `invoiceLineItemIds: [yourId]` (or omit the argument entirely) and update any property accesses accordingly.
### Added
* **`CalculatedInvoiceTax1.orderId`** — new optional `String?` field associating a tax entry with a specific order.
* **`CalculatedInvoiceTax1.shipperAccountId`** — new optional `String?` field associating a tax entry with a specific shipper account.

## 9.0.0 - 2026-09-24
### Breaking Changes
* **`ReceivablesAcrossOrdersCurrencyConversionOrderRes`** — removed; replace all references with `InvoiceLineItemsCurrencyConversionForOrdersRes`, which adds the new optional `unmatchedInvoiceLineItemIds` field.
* **`updateCurrencyConversionForReceivablesAcrossOrdersV1`** — removed from `InvoiceLineItemsClient`; migrate to `updateCurrencyConversionForOrdersV1` (new request type `InvoiceLineItemsCurrencyConversionUpdateForOrdersReq` with required `invoiceType` and `sourceCurrencyCode`) or the new `revertCurrencyConversionForOrdersV1` method.
* **`DriverTypeaheadFieldEnum`** — cases `firstName` and `lastName` removed and replaced with a single `fullName` case; update any exhaustive `switch` statements accordingly.
* **`StatusType.noReceivables`** — renamed to `noMatchingCharges`; update all switch branches and comparisons.
* **`SessionTypeaheadResult.type`** — property type changed from `TrackingTypeaheadFieldEnum` to the new `SessionTypeaheadFieldEnum` (which adds `flightNumbers`); update all call sites and switch statements.
### Added
* **`revertCurrencyConversionForOrdersV1`** — new `InvoiceLineItemsClient` method that restores converted charges for a given direction, counterparty, and source currency back to their original amounts.
* **`SessionTypeaheadFieldEnum`** — new enum with `deviceMacAddress`, `offChrtReferenceId`, and `flightNumbers` cases, replacing `TrackingTypeaheadFieldEnum` for session typeahead results.
* **`filterOrgType`** — new optional `OrgTypeEnum?` parameter on `OffChrtOrgDataClient.typeaheadV1` to restrict results by organization type.

## 8.0.1 - 2026-09-22
* SDK regeneration
* Unable to analyze changes with AI, incrementing PATCH version.

## 8.0.0 - 2026-09-20
### Breaking Changes
* **`OrgShippingIntegrationEnum1`** — new `courie` case added; exhaustive `switch` statements without a `default` clause will fail to compile — add a `default` branch or handle the new case explicitly.
### Added
* **`CourieClient`** — new top-level Courie shipping integration client exposing `creds` (`CourieCredsClient`) and `orders` (`CourieOrdersClient`) sub-clients, accessible via `ShippingIntegrationsClient.courie`.
* **`CourieCredsClient`** — manages per-provider Courie API credentials with `detailV1`, `listV1`, `testV1`, `createV1`, `updateV1`, and `deleteV1` operations; includes `CourieCredsClientCreate1`, `CourieCredsClientUpdate1`, `CourieCredsListRes`, and `CourieCredsTestRes` supporting types.
* **`CourieOrdersClient`** — retrieves and syncs mirrored Courie orders via `detailByIntegrationOrderIdV1`, `detailV1`, `listV1`, and `syncOneV1`; backed by a full set of Courie order schema types including `CourieOrderResponse1`, `CourieOrderListRes`, `CourieOrderEventResponse1`, `CourieOrderStatusEnum1`, and related stop, package, and proof-of-delivery types.
* **`aiGeneratedDescription`** and **`userGeneratedDescription`** — new optional `String?` fields added to all S3 object metadata types (`OrderInternalMessageS3ObjectMetadata1`, `OrgComplianceDocumentS3ObjectMetadata1`, `DriverComplianceDocumentS3ObjectMetadata1`, `TaskArtifactS3ObjectMetadata1`, `TaskGroupS3ObjectMetadata1`).

## 7.0.0 - 2026-09-18
### Breaking Changes
* **`OrderSortByEnum`** — new case `lastDeliveryTaskCompletedAtTimestamp` added; exhaustive `switch` statements without a `default` clause will fail to compile — add a `default` branch or handle the new case explicitly.
### Added
* **`lastDeliveryTaskCompletedAtTimestamp`** — new optional `Date?` field added to `Order1`, `OrderLimitedForProvider1`, and `OrderLimitedForShipper1` exposing when the last delivery task was completed.
* **`filterLastDeliveryTaskCompletedAtTimestampGte` / `filterLastDeliveryTaskCompletedAtTimestampLte`** — new optional `Date?` date-range filter parameters on order list endpoints across coordinator, provider, and shipper resources.
* **`OrderBillingExpandedListItem1`** — new optional lifecycle timestamp fields added, including `lastDeliveryTaskCompletedAtTimestamp`, `cancelledAtTimestamp`, `completedAtTimestamp`, and others.
* **`OrderBillingSortByEnum.lastDeliveryTaskCompletedAtTimestamp`** — new enum case allowing billing order lists to be sorted by last delivery task completion time.
* **`InvoiceLineItem1.totalAmount`** and **`InvoiceLineItemExportListItem.orderLastDeliveryTaskCompletedAtTimestamp`** — new optional fields on invoice line item types.

## 6.0.1 - 2026-09-17
* SDK regeneration
* Unable to analyze changes with AI, incrementing PATCH version.

## 6.0.0 - 2026-09-17
### Breaking Changes
* **`FlightTrackRes`** — properties `bearing`, `ciriumFlightId`, `heading`, `legacyRoute`, `positions`, and `waypoints` have been removed and replaced with `actualFlightPath`, `faFlightId`, `lastRefreshAttemptAtTimestamp`, `latestPosition`, and `plannedFlightPath`; update all access sites to use the new property names.
* **`FlightTrackPosition1`** — all properties renamed: `altitudeFt`→`altitudeFeet`, `lat`→`latitude`, `lon`→`longitude`, `dateUtc`→`receivedAtTimestamp`, `source`→`positionSource`, `speedMph`→`groundSpeedKnots`; two new optional fields `headingDegrees` and `name` were also added; update all construction and access sites.
* **`FlightTrackWaypoint1`** — public struct removed entirely; replace any references with `FlightTrackPosition1` using the new `plannedFlightPath` field on `FlightTrackRes`.
### Added
* **`FlightLeg1.faFlightId`** — new optional `String?` field exposing the FlightAware flight identifier on flight leg objects.

## 5.1.0 - 2026-09-16
### Added
* **`Code`** — new enum with stable file scan and download status codes (`fileScanPending`, `fileMalwareDetected`, `fileScanUnsupported`, `fileScanFailed`, `fileScanAccessDenied`, `fileScanStatusUnavailable`, `fileDownloadUnavailable`, `fileNotFound`) for use in error handling.
* **`FileDownloadErrorRes`** — new struct representing a structured file download error response with `code`, `detail`, and `retryable` fields.
* **`FileDownloadRequestErrorRes`** — new struct representing an authorization or validation error response for file download requests.
* **`Detail`**, **`NotFoundErrorBody`**, and **`UnprocessableEntityErrorBody`** — new union types for decoding polymorphic error payloads returned by file download endpoints.
### Changed
* **S3 upload client doc comments** — updated across `S3ObjectsClient`, `S3ObjectClient`, `ComplianceDocumentsS3ObjectClient`, `TaskArtifactsS3ObjectClient`, and `TaskGroupsS3ObjectClient` to reflect that uploaded files are retained and that previews require a clean malware scan.

## 5.0.0 - 2026-09-12
### Breaking Changes
* **`coordinatorLabel` / `executorLabel`** — renamed to `coordinatorLabels` / `executorLabels` and changed from `String?` to `[String]?` across all order, task-group, and order-template types; update all property access sites and wrap single string values in an array.
* **`filterCoordinatorLabel` / `filterDepartmentId`** — renamed to `filterCoordinatorLabels` / `filterDepartmentIds` and changed to array types on all list-request parameters; update all call sites to pass arrays.
* **`ShippingOrdersClient.updateLabelV1`** — renamed to `updateLabelsV1` and now accepts `Requests.OrdersUpdateLabelsReq` instead of `Requests.OrdersUpdateLabelReq`; rename all call sites and update the request type.
* **`BidThread1` / `BidThreadListRes`** — renamed to `BidThreadForListing1` / `BidThreadForListingListRes`; update all type references and exhaustive switch/pattern-match sites.
* **`OperationsTaskStatusEnum`, `OperationsTaskTypeEnum`, `TaskArtifactTypeEnum1`** — new cases `blocked`, `customs`, and `file` added respectively; add handling for these cases in any exhaustive `switch` statements.
### Added
* **`DevicesClient.listV1`** — new optional `filterDeviceId: String?` and `filterDeviceMacAddress: String?` parameters for exact-match filtering by device ID or MAC address.
* **`OperationsTasksClient.typeaheadV1`** — new endpoint returning `[OperationsTaskTypeaheadResult]` for typeahead/autocomplete queries on operations tasks.
* **`OrderTemplateNewExpanded1.coordinatorDepartments`** — new optional `[Department1]` field exposing expanded department objects on order template responses.
* **`BidThreadForListing1`** — new optional `bidderDriver` and `bidderProviderOrg` fields exposing the bidder's `Driver1` and `OrgPublicData1` objects directly on bid thread list items.
* **`Requests.OperationsTaskClientUpdate1`** — new optional `departmentId`, `departmentIdSetToNone`, `entryTag`, and `entryTagSetToNone` fields for associating or clearing a department and entry tag on an operations task update.

## 4.1.1 - 2026-09-09
* SDK regeneration
* Unable to analyze changes with AI, incrementing PATCH version.

## 4.1.0 - 2026-09-04
### Added
* **`InvoiceLineItemExportListItem.conversionRate`**, **`.currencyConversionDescription`**, **`.sourceCurrencyCode`**, and **`.sourceUnitPrice`** — four new optional fields exposing currency conversion details (rate, description, source currency code, and source unit price) on exported invoice line items; existing call sites require no changes.

## 4.0.0 - 2026-09-04
### Breaking Changes
* **`InvoicesClient.export`** — the `ExportClient` property has been removed from `InvoicesClient`; access it via `invoiceLineItems.export` instead.
* **`ExportClient.listV1`** — signature changed: `invoiceId: String` removed, a required `request: Requests.InvoiceLineItemExportListReq` body added, and the method now issues a POST request; update all call sites accordingly.
* **`InvoiceExportListRes`** — renamed to `InvoiceLineItemExportListRes` with `items` typed as `[InvoiceLineItemExportListItem]`; update all type references.
* **`InvoiceExportListItem`** — renamed to `InvoiceLineItemExportListItem` with many fields removed (e.g., `airbillCharge`, `baseRate`, `netBilling`) and new required fields added (e.g., `invoiceLineItemId`, `lineItemType`, `lineItemTotalAmount`); rebuild all construction and decoding sites.
* **`billingPeriodEndAtTimestamp` / `billingPeriodStartAtTimestamp`** on `InvoiceLineItemExportListItem` — changed from `Date` to `Date?`; add `if let` or `guard let` unwraps wherever these properties are read.
### Added
* **`Requests.InvoiceLineItemExportListReq`** — new request struct accepting a required `orderIds: [String]` for batch invoice line item export operations.
* **`Requests.InvoiceLineItemClientUpdate1.shipperAccountId`** and **`.shipperAccountIdSetToNone`** — new optional fields for associating or clearing a shipper account on an invoice line item update request; existing call sites require no changes.

## 3.2.0 - 2026-09-03
### Added
* **`InvoiceLineItemsClient.updateCurrencyConversionForReceivablesAcrossOrdersV1(request:requestOptions:)`** — new PATCH method that applies one currency conversion independently to each selected order and returns a per-order outcome list as `[ReceivablesAcrossOrdersCurrencyConversionOrderRes]`.
* **`Requests.ReceivablesAcrossOrdersCurrencyConversionUpdateReq`** — new request struct for the order-scoped currency conversion endpoint, accepting `orderIds: [String]`, `targetCurrencyCode: BillingCurrencyCodeEnum1`, and optional `conversionRate` and `description` fields.
* **`ReceivablesAcrossOrdersCurrencyConversionOrderRes`** — new response struct reporting per-order conversion outcome with `orderId`, `status`, optional `convertedInvoiceLineItems`, and optional `failureReason`.
* **`StatusType`** — new enum with `succeeded`, `failed`, and `noReceivables` cases representing the outcome of a per-order currency conversion; exhaustive `switch` statements must handle all three cases.

## 3.1.0 - 2026-09-02
### Added
* **`OrdersClient.listExpandedForCoordinatorOperatorsV1`** — gains a new optional `filterOffChrtExecutorOrgDataId: String?` parameter for filtering billing order results by an off-CHRT executor organization; existing call sites require no changes.

## 3.0.0 - 2026-08-31
### Breaking Changes
* **`InvoiceExportListItem.invoiceApprovalTimestamp`** — changed from `Date` to `Date?`; add an `if let` or `guard let` unwrap wherever this property is read, and update initializer call sites to pass `nil` or an explicit `Optional(...)` value.
### Added
* **`ShippingOrdersClient.undoCancelV1(orderId:)`** — new method that reopens a cancelled order, restaging all associated task groups, tasks, artifacts, operations tasks, and cargo, then re-derives order, cargo, and driver status.
* **`DepartmentTypeEnum.marine`** — new enum case; exhaustive `switch` statements must add a `case .marine:` branch.
* **`flightLegId: String?`** — new optional field added to `Task1`, `OrderTemplateNewTask1`, and `TaskClientCreate1` for linking a task or task-creation request to a specific flight leg.
* **Department expand support** — `OrderAndTaskGroupExpandedReq` gains optional `expandCoordinatorDepartment` and `expandExecutorDepartment` flags; `OrderExpandedForProvider` gains `coordinatorDepartment: Department1?`; `TaskGroupExpanded` gains `executorDepartment: Department1?`; and `ExpandedClient.listForProviderOperatorsV1` gains a `filterExecutorDepartmentId: String?` parameter.

## 2.0.0 - 2026-08-31
### Breaking Changes
* **`InvoiceLineItemsClient.updateV1`** — renamed to `updateSourceV1` with return type changed from `Bool` to `InvoiceLineItem1` and a new HTTP path; replace all calls to `updateV1` with `updateSourceV1` and update any code handling a `Bool` response.
* **`InvoiceLineItemClientUpdate1`** — properties `currencyCode` and `unitPrice` removed; replace them with `sourceCurrencyCode` (`BillingCurrencyCodeEnum1?`) and `sourceUnitPrice` (`Double?`) respectively.
* **`ShippingIntegrationOrderCompletedAtProvenanceEnum1`** — enum deleted; `completedAtProvenance` on `ShippingIntegrationOrderExpanded1` now uses `ShippingIntegrationOrderStatusTimestampProvenanceEnum1`; update all type references and exhaustive `switch` statements.
### Added
* **`InvoiceLineItemsClient.updateCurrencyConversionManyV1(request:requestOptions:)`** — new bulk PATCH method that applies or reverts a currency conversion across multiple line items, returning `[InvoiceLineItem1]`.
* **`InvoiceLineItemCurrencyConversion1`** and **`InvoiceLineItemsCurrencyConversionUpdateManyReq`** — new schema and request types supporting bulk currency-conversion updates on invoice line items.
* **`ShippingIntegrationOrderStatusTimestampProvenanceEnum1`** — new enum with `reported` and `derived` cases replacing the deleted provenance enum.
* **`ShippingIntegrationOrderExpanded1`** — gains optional `inProgressAtProvenance` and `inProgressAtTimestamp` fields surfacing in-progress status timestamp data.
### Changed
* **`InvoiceLineItem1`** and **`InvoiceLineItemServerCreate1`** — gain a new optional `currencyConversion: InvoiceLineItemCurrencyConversion1?` field reflecting any active currency conversion on the line item.

## 2.1.0 - 2026-08-26
### Added
* **`ExportClient`** — new sub-client at `billingNew.invoices.export` with `listV1(invoiceId:page:pageSize:)` to retrieve paginated shipment-level export rows for an approved accounts-receivable invoice.
* **`InvoiceExportListRes`** and **`InvoiceExportListItem`** — new response types representing a paginated invoice export list with full billing, delivery, and tax detail fields.
* **`AssetsClient.pauseV1(assetId:)`** and **`AssetsClient.unpauseV1(assetId:)`** — new methods on `trackingIntegrations.reelables.assets` to pause and unpause a Reelables asset by ID, each returning a `Bool` indicating success.
* **`ReelablesAssetPausedTimeWindow1`** — new schema type representing a pause time window with a required `startTimestamp` and an optional `endTimestamp`.
### Changed
* **`ReelablesAsset1`** — gains new optional fields `paused`, `pauseWindows`, and `labelActivatedAtTimestamp` surfacing asset pause state, pause time windows, and label activation timestamp.
* **`ReelablesDataPointMetadata1`** — gains a new optional `paused: Bool?` field indicating whether the asset was paused at the time of the data point.

## 2.0.0 - 2026-08-25
### Breaking Changes
* **`OrderEventExpanded1.userPublicData`** — property removed and replaced with `userName: String?`; replace all reads of `userPublicData` (and any use of `UserPublicData1` from this field) with direct reads of `userName`.
* **`OrderEventActionEnum1.shippingTaskArtifactUpdated`** — new case added to the enum; exhaustive `switch` statements must add a `default` branch or explicitly handle this case to avoid a compile error.
### Added
* **`CustodyParty1`** and **`CustodyPartyExpanded`** — new schema types representing the party that provided or received cargo, with optional contact, user, name, and note fields.
* **`TasksClient.updateCustodyPartiesV1`** and **`TaskArtifactsClient.updateCustodyPartiesV1`** — new methods to update or clear the `providedBy` / `receivedBy` custody parties on a task or task artifact.
* **`UsersPrivateDataClient.updateNameV1`** — new method to update the caller's display name in WorkOS and private user data, accepting a `UserPrivateDataNameUpdateReq`.
### Changed
* **`Task1`**, **`TaskArtifact1`**, and **`TaskExpanded`** — gain new optional `providedBy` and `receivedBy` fields of type `CustodyParty1` / `CustodyPartyExpanded` surfacing cargo handoff party data.
* **`UserPrivateData1`** — gains a new optional `name: String?` field reflecting the user's display name.

## 1.954.0 - 2026-08-23
### Added
* **`OrderEventsClient`** — new sub-client accessible via `shipping.orders.orderEvents`, providing `listV1()` to paginate and filter order event log entries and `getV1()` to retrieve a single event by ID, both with hydrated org and user public data.
* **`OrderEventExpanded1`** and **`OrderEventListRes`** — new response types representing a single expanded order event and a paginated list of order events respectively.
* **`OrderEventActionEnum1`** — new enum with 57 cases covering the full vocabulary of shipping order, task group, task, cargo, task artifact, account, and contact event actions.
* **`OrderEventActor1`**, **`OrderEventEntity1`**, **`OrderEventSortByEnum`**, **`OrderEventSystemActorEnum1`**, and **`Order1`** — new supporting schema types for order event payloads.

## 9.0.0 - 2026-08-20
### Breaking Changes
* **`AtlasOrdersClient.typeaheadV1`** and **`XceleratorOrdersClient.typeaheadV1`** — methods removed; migrate callers to `ShippingIntegrationsOrdersClient.typeaheadV1` or the new `listForIntegrationExecutorOperatorsV1` endpoint.
* **`ShippingIntegrationOrderSortByEnum`** — new `completedAtTimestamp` case added; exhaustive `switch` statements must handle it or add a `default` branch.
* **`ShippingIntegrationOrderTypeaheadFieldEnum`** — new `referenceNumbers` case added; exhaustive `switch` statements must handle it or add a `default` branch.
### Added
* **`ShippingIntegrationsOrdersClient.listForIntegrationExecutorOperatorsV1`** — new method listing orders assigned to the caller's integration executor organization across all shipping integrations, with filtering, sorting, and pagination support.
* **`IntegrationExecutorsClient`** — new sub-client accessible via `shippingIntegrations.integrationExecutors`, providing `listV1()` to enumerate all distinct integration executor organizations with credentials configured across any shipping integration.
* **`ShippingIntegrationOrderCompletedAtProvenanceEnum1`** — new enum (`reported`, `derived`) describing how a shipping order's completed-at timestamp was determined.
* **`filterCompletedAtTimestampGte` / `filterCompletedAtTimestampLte`** — new optional filter parameters on `ShippingIntegrationsOrdersClient.listV1` and `statusSummaryV1` to filter orders by completion timestamp range.
### Changed
* **`ShippingIntegrationOrderExpanded1`** — gains new optional fields `completedAtProvenance`, `completedAtTimestamp`, and `shipperOrg`, surfacing completion provenance and the expanded shipper organization on order responses.

## 8.0.0 - 2026-08-19
### Breaking Changes
* **`NotificationEventsForOrgsEnum`** and **`NotificationEventsForUsersEnum`** — five new `shippingIntegration.order.*` cases added; exhaustive `switch` statements must add a `default` branch or handle each new case explicitly.
* **`OrgShippingIntegrationEnum1`** — new `ecourier` case added; exhaustive `switch` statements must handle it or add a `default` branch.
### Added
* **`EcourierClient`** — new sub-client accessible via `shippingIntegrations.ecourier`, providing credential management (`EcourierCredsClient`) and order mirroring (`EcourierOrdersClient`) for the e-Courier shipping integration.
* **`ShippingIntegrationOrderStatusChangedWebhookPayload`** and **`ShippingIntegrationOrderStatusChangedWebhookPayloadEventType`** — new types representing the full payload and five-case event-type enum for shipping integration order status change webhook events.
* **New e-Courier and webhook schemas** — `EcourierOrder1`, `EcourierOrderResponse1`, `EcourierOrderListRes`, `EcourierCredsLimited1`, `ShippingIntegrationOrderStatusChangedRes`, `FraytWebhookResponse`, and related types added to support the new integration endpoints.

## 7.0.1 - 2026-08-17
* SDK regeneration
* Unable to analyze changes with AI, incrementing PATCH version.

## 7.0.0 - 2026-08-13
### Breaking Changes
* **`ShippingIntegrationOrder1`** — required fields `createdAtTimestamp`, `mirroredAtTimestamp`, and `updatedAtTimestamp` are removed; replace them with the new required fields `firstMirroredAtTimestamp` and `lastMirroredAtTimestamp` at every construction, decoding, and pattern-matching site.
* **`ShippingIntegrationsOrdersClient.listV1`** — parameters `filterMirroredAtTimestampGte`, `filterMirroredAtTimestampLte`, `filterCreatedAtTimestampGte`, `filterCreatedAtTimestampLte`, `filterUpdatedAtTimestampGte`, and `filterUpdatedAtTimestampLte` are removed; replace with `filterLastMirroredAtTimestampGte`, `filterLastMirroredAtTimestampLte`, `filterFirstMirroredAtTimestampGte`, and `filterFirstMirroredAtTimestampLte`.
* **`ShippingIntegrationsOrdersClient.statusSummaryV1`** — same filter parameter renames as `listV1` apply here; update all call sites accordingly.
* **`ShippingIntegrationOrderSortByEnum`** — cases `mirroredAtTimestamp`, `createdAtTimestamp`, and `updatedAtTimestamp` are removed; replace with `lastMirroredAtTimestamp` or `firstMirroredAtTimestamp` as appropriate.

## 6.0.1 - 2026-08-13
* SDK regeneration
* Unable to analyze changes with AI, incrementing PATCH version.

## 6.0.0 - 2026-08-12
### Breaking Changes
* **`OrderTemplatesClient`** and **`OrderTemplatesNewClient`** — `OrderTemplatesClient` is removed entirely (all methods including `createV1`, `updateV1`, `archiveV1`, `deleteV1`, `listV1`, etc.); migrate to `OrderTemplatesNewClient` via `ShippingClient_.orderTemplatesNew`.
* **`DraftsClient`** — sub-client properties `cargo` and `taskGroup` are removed, and methods `addCoordinatorTaskListToApplyAtOrderStagingV1`, `removeCoordinatorTaskListToApplyAtOrderStagingV1`, `deleteV1`, `deleteManyV1`, `setTaskGroupOrderingV1`, `updateV1`, and `validateV1` are removed; migrate to the equivalent methods on `ShippingOrdersClient`.
* **`DraftsCargoClient`**, **`DraftsTaskGroupClient`**, and **`Order1`** — these types are removed entirely; remove all references and update decoding, construction, and pattern-matching sites accordingly.
* **`OrderTemplate1`**, **`OrderTemplateExpanded1`**, **`OrderTemplateListRes`**, **`OrderTemplateOrgInfo1`**, **`OrderTemplateReferenceColumnEnum1`**, and **`OrderTemplateSortByEnum`** — all removed; update to the replacement types provided by the current schema.
* **`Requests.OrdersOpenDraftReq.orderTemplateId`** — field removed along with `Requests.OrderTemplateClientCreate1`, `Requests.OrderTemplateClientUpdate1`, and `Requests.OrderTemplateRemoveReferenceReq`; remove all construction and usage of these types and omit `orderTemplateId` from `OrdersOpenDraftReq` initializer call sites.
### Added
* **`ShippingOrdersClient`** — gains `addCoordinatorTaskListToApplyAtOrderStagingV1`, `removeCoordinatorTaskListToApplyAtOrderStagingV1`, `deleteDraftV1`, `deleteManyDraftsV1`, `updateDraftV1`, `validateDraftV1`, and `taskGroupOrderingV1` methods, consolidating draft and task-group operations previously spread across `DraftsClient` and its sub-clients.
* **`TaskGroupClient.deleteV1`** — new method to delete a task group by ID.
* **`SessionsClient.flightTrackV1`** — gains a new optional `forceRefresh` parameter to bypass cached flight tracking data.

## 5.0.0 - 2026-08-12
### Breaking Changes
* **`TaskCompleteReq`** — removed from the top-level schema namespace; the type now lives at `Requests.TaskCompleteReq`. Update all references from `TaskCompleteReq` to `Requests.TaskCompleteReq`.
* **`TasksClient.completeV1`** — the `request` parameter type changed from `TaskCompleteReq?` (optional) to `Requests.TaskCompleteReq` (non-optional). Replace `nil` with `Requests.TaskCompleteReq()` and remove any optional-handling logic at every call site.

## 4.0.0 - 2026-08-12
### Breaking Changes
* **`TasksClient.completeV1`** — now requires a new `request: TaskCompleteReq?` parameter before `requestOptions`; add `request: nil` (or a `TaskCompleteReq`) at every call site.
* **`OrderTemplateNewListRes.items`** — element type changed from `[OrderTemplateNew1]` to `[OrderTemplateNewExpanded1]`; update all decoding, pattern-matching, and construction sites to use `OrderTemplateNewExpanded1`.
### Added
* **`TasksClient.updateCompletionTimestampV1`** — new method to correct a completed task's `completedAtTimestamp`; accepts a `TaskCompletionTimestampUpdateReq` and returns `Bool`.
* **`OrderTemplatesNewClient.listV1`** — new optional filter parameters (`search`, `filterExecutorOrgId`, `filterShipperOrgId`, `filterCoordinatorShipperAccountIds`, and more) for richer template filtering.
* **`filterSourceTaskListId`** — new optional filter on `OperationsTasksClient.listV1` and `expandedListV1` to scope results to tasks from a specific `OperationsTaskList`.
* **`locationSetToNone: Bool?`** — new optional field on `TaskClientUpdate1` and `OrderTemplateNewTaskClientUpdate1` to explicitly clear a task's location.
* **`OrderTemplateNewExpanded1`** and **`OrderTemplateNewTaskGroupExpanded1`** — new structs representing fully expanded order template and task-group responses; `Task1` gains a new `completionSubmittedAtTimestamp: Date?` field.

## 3.0.0 - 2026-08-11
### Breaking Changes
* **`Session1`** — renamed to `Session2`; `destinationGeofenceEntered`, `destinationGeofenceLocation`, and `destinationGeofenceRadiusMiles` fields removed — replace with the new `geofences: [SessionGeofence1]` array and access `entered`, `enteredAtTimestamp`, `location`, and `radiusMiles` on each element.
* **`InvoiceLineItem1`** — no longer returned directly in invoice line item lists; use `InvoiceLineItemExpandedRes` instead, accessing the core line item via its `invoiceLineItem` property and nested counterparty/order/shipper sub-objects.
* **`Point`**, **`GeometriesItem.Point`**, and **`Geometry.Point`** — initializers now require a new `type: Point` parameter; update all construction sites to pass `type: .point`.
### Added
* **`GeofenceTemplatesClient`** — new client on `TrackingClient` (and `ChrtClient.tracking`) exposing `createV1()`, `getByIdV1()`, `listV1()`, `updateV1()`, `archiveV1()`, and `unarchiveV1()` for managing organization geofence templates.
* **`SessionGeofencesClient`** — new client on `TrackingClient` exposing `addV1()`, `applyTemplateV1()`, `reorderV1()`, `updateV1()`, and `removeV1()` for managing geofences on active tracking sessions.
* **`SessionGeofence1`**, **`SessionGeofenceBase1`**, **`SessionGeofenceTemplate1`**, and related request types — new structs and request types supporting full geofence template and session geofence management.
* **`TrackingSessionGeofenceEnteredWebhookPayload`** — new struct for the `tracking.session.geofence_entered` webhook event carrying `geofenceId`, `geofenceDisplayName`, `sessionId`, and `eventTimestamp`.
* **`TaskListToApplyToOrderExpanded`** and new optional fields on **`OrderAndTaskGroupExpandedReq`** and **`OrderExpandedForProvider`** — support for expanding coordinator task-list data on orders.

## 2.0.1 - 2026-08-10
* SDK regeneration
* Unable to analyze changes with AI, incrementing PATCH version.

## 2.0.0 - 2026-08-07
### Breaking Changes
* **`MultiPointCoordinatesItem`**, **`LineStringCoordinatesItem`**, and related per-geometry coordinate types — removed and consolidated into `CoordinatesItem`, `CoordinatesItemItem`, and `CoordinatesItemItemItem`; update all geometry coordinate references to the new names.
* **`GeometryCollectionGeometriesItem`** — renamed to `GeometriesItem`; update all `GeometryCollection.geometries` references.
* **`ValidationErrorLocItem`** — renamed to `LocationItem`; update all `ValidationError.loc` access and construction sites.
* **`LlmModelEnum`** — renamed to `ArchivedModel`; the `model` field on `AiImageDescription` now uses `StoredModel` — update all model type references accordingly.
* **`OrdersAddTaskArtifactReqStatus`** — removed; `Requests.OrdersAddTaskArtifactReq.status` now uses a nested `Status` type — update all construction and switch sites.
### Added
* **`AgentClient`** and **`OrderInformationClient`** — new clients accessible via `ChrtClient.agent` for AI-powered order-information conversations, exposing `startV1()`, `messageV1()`, and `updateV1()` methods.
* **`OrderInformationConversationRes`** — new response struct with `conversationId` and `responseText` returned by conversation endpoints.
* **`Model`** and **`StoredModel`** — new enums representing approved AI model identifiers and a union of active/archived models.
* **New optional filter parameters** — added across `BillingNew.Orders`, `Shipping.Orders.Expanded`, `ChrtGroundProviderRates`, `Listings`, `BidThreads`, `OperationsTasks`, and `Orgs.listMembersV1` list methods, including `filterStatus`, `filterServiceLine`, `filterInvoiceTypes`, `filterCurrencyCodes`, `filterCargoTypes`, `filterVehicleTypes`, `filterRole`, and others.

## 2.0.2 - 2026-08-07
* SDK regeneration
* Unable to analyze changes with AI, incrementing PATCH version.

## 2.0.1 - 2026-08-06
* SDK regeneration
* Unable to analyze changes with AI, incrementing PATCH version.

## 2.0.0 - 2026-08-05
### Breaking Changes
* **`LineStringCoordinatesItem`**, **`MultiLineStringCoordinatesItemItem`**, **`PolygonCoordinatesItemItem`**, **`MultiPolygonCoordinatesItemItemItem`**, and **`GeometryCollectionGeometriesItem`** — renamed to `CoordinatesItem`, `CoordinatesItemItem`, `CoordinatesItemItemItem`, and `GeometriesItem` respectively; update all geometry coordinate and collection references.
* **`ValidationErrorLocItem`** — renamed to `LocationItem`; update all `ValidationError.loc` access and construction sites.
* **`updateDepartmentAndLabelV1()`** on `ShippingOrdersClient` — removed and split into `updateDepartmentV1()` and `updateLabelV1()`; migrate callers to the appropriate new method.
### Added
* **`updateLabelV1()`** — new method on `ShippingOrdersClient` for updating an order's label independently via `PATCH /shipping/orders/update_label/v1/{orderId}`.
* **`Requests.OrdersUpdateLabelReq`** — new request struct with `label` and `labelSetToNone` fields used by `updateLabelV1()`.
* **`coordinatorAssignedUserIds`** and **`executorAssignedUserIds`** — new optional `[String]` fields added to order template and task group types for specifying assigned user IDs.
* **`filterStatus`**, **`filterServiceLine`**, and several other filter parameters — new optional filters added to list endpoints across `BillingLedgerPeriods`, `BillingLedgers`, `LineItemGroups`, `Statements`, `BillingNew Orders`, `BidThreads`, `Listings`, `OperationsTasks`, `OrderSchedules`, `ChrtGroundProviderRates`, and expanded/ungrouped orders endpoints.
* See full changelog for all changes

## 2.0.1 - 2026-08-04
* SDK regeneration
* Unable to analyze changes with AI, incrementing PATCH version.

## 2.0.0 - 2026-08-03
### Breaking Changes
* **`LineStringCoordinatesItem`** — renamed to `CoordinatesItem`; update all `LineString.coordinates` and `MultiPoint.coordinates` references.
* **`MultiLineStringCoordinatesItemItem` / `PolygonCoordinatesItemItem`** — consolidated into `CoordinatesItemItem`; update all `MultiLineString.coordinates` and `Polygon.coordinates` references.
* **`MultiPolygonCoordinatesItemItemItem`** — renamed to `CoordinatesItemItemItem`; update all `MultiPolygon.coordinates` references.
* **`GeometryCollectionGeometriesItem`** — renamed to `GeometriesItem`; update all `GeometryCollection.geometries` references.
* **`ValidationErrorLocItem`** — renamed to `LocationItem`; update all `ValidationError.loc` access and construction sites. **`VehicleTypeEnum`** gains a new `airplane` case — add `case .airplane:` or a `default:` fallthrough to any exhaustive `switch`.
### Added
* **`OrderTemplatesNewClient`** — new client accessible via `client.shipping.orderTemplatesNew` supporting `createV1`, `updateV1`, `getByIdV1`, `listV1`, `deleteV1`, and `resolveDateparserV1` operations.
* **`OrderTemplateNew1`** and supporting schemas — new types covering full order template structure including cargos (`OrderTemplateNewCargo1`), task groups (`OrderTemplateNewTaskGroup1`), tasks, artifacts, date-time windows, and paginated list response (`OrderTemplateNewListRes`).
* **`girthInches`** — new optional `Double` field added to `Cargo1`, `CargoClientCreate1`, `CargoClientUpdate1`, and expanded-order cargo response types (update schema also includes `girthInchesSetToNone`).
* **New filter parameters** — `filterStatus`, `filterServiceLine`, `filterOrderClassificationByTaskGroupType`, `filterCoordinatorShipperAccountIds`, `filterCoordinatorAssignedUserIds`, `filterBillingReviewStatus`, and `filterShippingStatus` added to expanded-orders list and ungrouped-orders list endpoints.
* **`temperatureDegreesCelsius` / `temperatureAccuracyDegreesCelsius`** — new optional fields added to `ReelablesDataPoint1` timeseries response type.

## 2.0.1 - 2026-07-30
* SDK regeneration
* Unable to analyze changes with AI, incrementing PATCH version.

## 2.0.0 - 2026-07-25
### Breaking Changes
* **`LineStringCoordinatesItem`** — renamed to `CoordinatesItem`; update all references in `LineString.coordinates` and `MultiPoint.coordinates` construction and access sites.
* **`MultiLineStringCoordinatesItemItem`** and **`PolygonCoordinatesItemItem`** — consolidated into `CoordinatesItemItem`; update all references in `MultiLineString.coordinates`, `Polygon.coordinates`, and `GeometriesItem` nested structs.
* **`MultiPolygonCoordinatesItemItemItem`** — renamed to `CoordinatesItemItemItem`; update all references in `MultiPolygon.coordinates`.
* **`GeometryCollectionGeometriesItem`** — renamed to `GeometriesItem`; update all `GeometryCollection.geometries` and `Geometry.GeometryCollection.geometries` references.
* **`ValidationErrorLocItem`** — renamed to `LocationItem`; update all `ValidationError.loc` access and construction sites.
### Added
* **Filter parameters on billing rates, bid threads, and listings** — `filterCurrencyCodes`, `filterCargoTypes`, `filterVehicleTypes`, `filterStatus`, and `filterType` optional filters added to the respective list endpoints.
* **Filter parameters on operations tasks and org members** — `filterOrderIds`, `filterTaskType`, `filterStatus`, and `filterRole` optional filters added to operations tasks and org members list endpoints.
* **Filter parameters on order schedules and orders-and-order-groups** — `filterIntendedStatus`, `filterBillingReviewStatus`, and `filterShippingStatus` optional filters added to the respective list endpoints.
* **Filter parameters on expanded orders list** — `filterStatus`, `filterOrderClassificationByTaskGroupType`, `filterCoordinatorShipperAccountIds`, and `filterCoordinatorAssignedUserIds` optional filters added.

## 1.891.1 - 2026-07-23
* SDK regeneration
* Unable to analyze changes with AI, incrementing PATCH version.

## 2.0.0 - 2026-07-22
### Breaking Changes
* **`Contact1.accountId`** and **`ContactClientCreate1.accountId`** — renamed to `accountIds` with type changed from `String?` to `[String]?`; replace `accountId: "x"` with `accountIds: ["x"]` at all construction and access sites.
* **`LineStringCoordinatesItem`**, **`MultiPointCoordinatesItem`**, **`PolygonCoordinatesItemItem`**, **`MultiLineStringCoordinatesItemItem`**, and **`MultiPolygonCoordinatesItemItemItem`** — consolidated into `CoordinatesItem`, `CoordinatesItemItem`, and `CoordinatesItemItemItem`; update all geometry type references.
* **`GeometryCollectionGeometriesItem`** — renamed to `GeometriesItem`; update all references in `GeometryCollection` and `Geometry`.
* **`ValidationErrorLocItem`** — renamed to `LocationItem`; update all `ValidationError.loc` access sites.
### Added
* **`CargosClient.addV1(_:requestOptions:)`**, **`associateWithTaskV1`**, and **`unassociateWithTaskV1`** — new methods for adding cargo to a non-DRAFT order and managing cargo–task associations, backed by new request structs `CargoAddToOrderReq`, `CargoAssociateWithTaskReq`, and `CargoUnassociateWithTaskReq`.
* **`ContactsClient.accountAddV1`** and **`ContactsClient.accountRemoveV1`** — new methods for linking and unlinking an account from an organization contact, backed by new `ContactAccountAddReq` struct.
* **New optional filter parameters** — `filterAccountId` on accounts list, `filterDepartmentType` on department list, `filterStatus` on drivers and task-group list, and `filterRole` on org-members list endpoints.

## 4.0.1 - 2026-07-20
* SDK regeneration
* Unable to analyze changes with AI, incrementing PATCH version.

## 4.0.0 - 2026-07-20
* feat!: rename bulkUpdateDeadlinesV1 and related deadline types
* Replace the `bulkUpdateDeadlinesV1` endpoint and its associated request/response/schema types with two new, more precisely named endpoints and updated schemas. The old `OperationsTasksBulkUpdateDeadlinesReq1`, `OperationsTasksBulkUpdateDeadlinesRes1`, and `OperationsTaskDeadlineUpdate1` types are removed; callers must migrate to the new API surface.
* Key changes:
* `bulkUpdateDeadlinesV1` removed from `OperationsTasksClient`; replaced by `applyTimeDeltaToDeadlineTimestampsV1` (applies an ISO 8601 duration to selected tasks) and new `setDeadlineTimestampsV1` (sets explicit timestamps per task)
* `OperationsTasksBulkUpdateDeadlinesReq1` renamed to `OperationsTasksSetDeadlineTimestampsReq1` with `operationsTaskDeadlineUpdates` field renamed to `updates` and element type changed from `OperationsTaskDeadlineUpdate1` to `OperationsTaskDeadlineTimestampUpdate1`
* `OperationsTaskDeadlineUpdate1` renamed to `OperationsTaskDeadlineTimestampUpdate1` with `taskId` property renamed to `operationsTaskId`
* `OperationsTasksBulkUpdateDeadlinesRes1` renamed to `OperationsTasksDeadlineTimestampsUpdateRes1`
* New `OperationsTasksApplyTimeDeltaToDeadlineTimestampsReq1` request type added with `operationsTaskIds` and `timeDelta` fields
* `TaskGroupExpanded` gains two new optional fields: `offChrtExecutorOrgCompanyName` and `offChrtExecutorOrgDataId`
* 🌿 Generated with Fern

## 3.0.0 - 2026-07-19
### Breaking Changes
* **`ShipperProviderConnection1`** — renamed to `ShipperCoordinatorConnection1`; update all type references and construction sites.
* **`ProviderProviderConnection1`** / **`ProviderProviderConnectionListRes`** — renamed to `CoordinatorExecutorConnection1` / `CoordinatorExecutorConnectionsForCoordinatorListRes` and related list-item types; update all type references and construction sites.
* **`ConnectionsGetByHandleV1Response`** — enum cases `.providerProviderConnection1` and `.shipperProviderConnection1` renamed to `.coordinatorExecutorConnection1` and `.shipperCoordinatorConnection1`; add the new cases to all exhaustive `switch` statements.
* **`OrderTaskGroupExecutorDetails1`** and **`OrderTaskGroupSharedDetails1`** — new required `taskGroupType: TaskGroupTypeEnum1` property added; pass `taskGroupType:` at all construction sites or the build will fail to compile.
* **`OrderTypeaheadFieldEnum`** — new `awbNumbers` case added; exhaustive `switch` statements must add a `case .awbNumbers:` branch.
### Added
* **`CoordinatorsClient`**, **`ExecutorsClient`**, and **`ShippersClient`** — new sub-clients under `orgs.connections.*`, each exposing `typeaheadV1(query:limit:)` for searching connected org names with matching connection IDs.
* **`ConnectionTypeaheadResult`**, **`ConnectionTypeaheadValue`**, and **`ConnectionTypeaheadFieldEnum`** — new schemas supporting the connection typeahead endpoints.
* **`CoordinatorExecutorConnectionForCoordinatorListItem`**, **`CoordinatorExecutorConnectionForCoordinatorGeoSearchListItem`**, **`CoordinatorExecutorConnectionForExecutorListItem`**, and related paginated list response types — new schemas for coordinator–executor connection queries.
* **`awbNumbers`** and **`orderClassificationByTaskGroupType`** — new optional fields added to `Order1`, `OrderLimitedForCoordinator1`, `OrderLimitedForShipper1`, `OrderLimitedForExecutor1`, and `OrderLimitedForProvider1`.
* **`ShipperCoordinatorConnectionForShipperListItem.coordinatorOrgPublicData`** — changed from required `OrgPublicData1` to optional `OrgPublicData1?`; add `if-let`/`guard` unwrapping at all access sites.

## 2.0.1 - 2026-07-15
* SDK regeneration
* Unable to analyze changes with AI, incrementing PATCH version.

## 2.0.0 - 2026-07-14
### Breaking Changes
* **`LineStringCoordinatesItem` and `MultiPointCoordinatesItem`** — both renamed to `CoordinatesItem`; update all type references and construction sites.
* **`PolygonCoordinatesItemItem` and `MultiLineStringCoordinatesItemItem`** — both renamed to `CoordinatesItemItem` and old types removed; update all type references and construction sites.
* **`MultiPolygonCoordinatesItemItemItem`** — renamed to `CoordinatesItemItemItem` and old type removed; update all type references and construction sites.
* **`GeometryCollectionGeometriesItem`** — renamed to `GeometriesItem`; update all `GeometryCollection.geometries` element-type references.
* **`ValidationErrorLocItem`** — renamed to `LocationItem`; update all `ValidationError.loc` element-type references and pattern-match sites.
* **`OrderBuilderStreamEvent.progress`** — new required `Double` field added; add `progress:` to every `OrderBuilderStreamEvent` construction site or the build will fail to compile.
* See full changelog for all changes
### Added
* **`OrderBuilderReq.streamOrderParsingProgressUpdates`** — new optional `Bool` field to enable streaming of order-parsing progress updates during order building.
* **`filterStatus`** — new optional status filter parameter added to billing ledger periods, billing ledgers, line item groups, statements, bid threads, task groups, listings, operations tasks, and expanded orders list endpoints.
* **`filterRole`** — new optional role filter parameter added to `listOrgMembersAndDriversV1` and `orgs.listMembersV1` endpoints.
* **`filterType`, `filterOrderIds`, `filterTaskType`, `filterIntendedStatus`, `filterCoordinatorAssignedUserIds`, `filterBillingReviewStatus`, and `filterShippingStatus`** — new optional filter parameters added across listings, operations tasks, order schedules, and orders-and-order-groups list endpoints.

## 3.0.0 - 2026-07-11
### Breaking Changes
* **`ShippingClient_.orderDrafts`** — removed; access order drafts via `shipping.orders.drafts` (`DraftsClient`) instead.
* **`OrderDraftsClient`** — renamed to `DraftsClient`; `AgenticClient` sub-client removed and its three methods replaced by `buildV1`, `buildWithStreamingV1`, and `buildPrecheckV1` directly on `DraftsClient`; update all call sites accordingly.
* **`OrdersNewDraftReq`** and **`OrdersNewDraftRes`** — renamed to `OrdersOpenDraftReq` and `OrdersOpenDraftRes`; `DraftsClient.newV1` renamed to `openV1`; update all construction, type annotation, and call sites.
* **`BodyPostShippingOrderDraftsImageToTextV1`** — renamed to `BodyPostShippingOrdersDraftsImageToTextV1`; update all type references passed to `imageToTextV1`.
* **`ExpandedClient`** (drafts) renamed to `DraftsExpandedClient`; **`OrdersExpandedClient`** renamed to `ExpandedClient`; all HTTP paths changed from `/shipping/order_drafts/…` to `/shipping/orders/drafts/…`; update all type references and call sites.

## 2.0.1 - 2026-07-11
* SDK regeneration
* Unable to analyze changes with AI, incrementing PATCH version.

## 2.0.0 - 2026-07-07
### Breaking Changes
* **`orderScheduleTemplatePathIdempotencyKey`** — removed from `OrderDraftAddCargoReq`, `OrderDraftAddTaskArtifactReq`, `OrderDraftAddTaskGroupReq`, `OrderDraftAddTaskReqV1`, `Cargo1`, `Task1`, `TaskArtifact1`, and `TaskGroup1`; remove all read and write sites referencing this field.
* **`OrderSchedulesClient.orderManifest`** and related types (`OrderManifestClient`, `OrderManifest1`, `CargoManifest1`, `TaskGroupManifest1`, `TaskManifest1`, `TimeWindow1`, `ScheduledOrdersNewDraftReq`, `OrderManifestValidationResult`, `OrderManifestValidationRequirements`)  — deleted entirely; migrate to the new order-template–based API using `orderTemplateCore`.
* **`OrderScheduleClientCreate1.orderManifest`** and **`OrderScheduleClientUpdate1.orderManifest`** — field renamed to `orderTemplateCore` with type changed from `OrderManifest1?` to `OrderTemplateCore1?`; update all construction and access sites.
* **Geometry coordinate item types** (`MultiPointCoordinatesItem`, `LineStringCoordinatesItem`, `PolygonCoordinatesItemItem`, `MultiLineStringCoordinatesItemItem`, `MultiPolygonCoordinatesItemItemItem`, `GeometryCollectionGeometriesItem`) — renamed to `CoordinatesItem`, `CoordinatesItemItem`, `CoordinatesItemItemItem`, and `GeometriesItem` respectively; update all type references and geometry construction sites.
* **`ValidationErrorLocItem`** — renamed to `LocationItem`; update all `ValidationError.loc` element-type references and pattern-match sites.
### Added
* **`OrderSchedule1.autoStage`**, **`OrderScheduleClientCreate1.autoStage`**, and **`OrderScheduleClientUpdate1.autoStage`** — new optional `Bool` field for controlling automatic staging of order schedules.
* **`OrderScheduleBuildSeedRes`** and **`OrderTemplateReferencesExpanded1`** — new response and reference-expansion types for order schedule build seed operations.
* **`Requests.OrdersNewDraftReq.orderScheduleId`** and **`Requests.OrdersNewDraftReq.orderScheduleRunIdempotencyKey`** — new optional fields for supplying order schedule provenance when creating a scheduled draft order.
* **New filter parameters** (`filterStatus`, `filterType`, `filterRole`, `filterOrderIds`, `filterTaskType`, `filterTag`, `filterDepartmentId`, `filterCaseTag`, `filterBillingReviewStatus`, `filterShippingStatus`) — added as optional arguments across billing, listing, operations, orgs, and shipping list endpoints for finer-grained server-side filtering.

## 2.0.0 - 2026-07-03
### Breaking Changes
* **`LineStringCoordinatesItem`, `MultiPointCoordinatesItem`** — renamed to `CoordinatesItem`; update all type references and geometry construction sites.
* **`PolygonCoordinatesItemItem`, `MultiLineStringCoordinatesItemItem`** — renamed to `CoordinatesItemItem`; update all type references and polygon/multi-line-string construction sites.
* **`MultiPolygonCoordinatesItemItemItem`**, **`GeometryCollectionGeometriesItem`**, **`ValidationErrorLocItem`** — renamed to `CoordinatesItemItemItem`, `GeometriesItem`, and `LocationItem` respectively; update all type references and pattern-match sites.
* **`OrderDraftsClient.deleteManyV1`** — return type changed from `Bool` to `OrdersDraftDeleteManyRes`; update all call sites to handle the new response struct instead of a plain boolean.
### Added
* **`OrdersDraftDeleteManyRes`** — new response type exposing `deletedOrderIds` and `orderIdsSkippedDueToBillingLinks` for bulk draft-order deletion.
* **`offChrtExecutorOrgIds`** and **`offChrtExecutorOrgs`** — new optional fields on `OrderTemplate1`, `OrderTemplateCore1`, `OrderTemplateExpanded1`, and related request/response types exposing associated off-Chrt executor organisations.
* **`OperationsTask1.orderShortId`** and **`OperationsTask1.orderOffChrtReferenceId`** — new fields on `OperationsTask1`; `orderShortId` is required and `orderOffChrtReferenceId` is optional.
* **New filter parameters** — added across `OperationsTasksClient.listV1`, Listings, Cases, Orgs, OrderSchedules, and OrdersAndOrderGroups list endpoints for finer-grained server-side filtering by status, role, type, tag, order ID, and more.
* **`unresolvableOffChrtExecutorOrgIds`** — new optional field added to `OrderTemplateResolvabilityRes` and the agentic order draft response type.

## 2.0.0 - 2026-07-01
### Breaking Changes
* **`LineStringCoordinatesItem`, `MultiPointCoordinatesItem`, `PolygonCoordinatesItemItem`, `MultiLineStringCoordinatesItemItem`, `MultiPolygonCoordinatesItemItemItem`** — renamed to `CoordinatesItem`, `CoordinatesItemItem`, `CoordinatesItemItemItem`; update all geometry type references and construction sites.
* **`GeometryCollectionGeometriesItem`** — renamed to `GeometriesItem`; update all type references and construction sites.
* **`ValidationErrorLocItem`** — renamed to `LocationItem`; update all type references and `ValidationError.loc` element-type references.
* **`PingRes.activityTimestamp`** — renamed to `activityCompletedAt` (JSON key `activity_completed_at`); update all read sites and `PingRes(...)` call sites.
* **`PingRes.workflowTimestamp`** — renamed to `workflowCompletedAt` (JSON key `workflow_completed_at`); update all read sites and `PingRes(...)` call sites.
### Added
* **`DevClient.postAgentGeographyV1(request:requestOptions:)`** — new method that runs the Pydantic AI Temporal geography sample workflow and returns a `GeographyRes`.
* **`GeographyReq` and `GeographyRes`** — new request and response types supporting the geography workflow endpoint.
* **`Requests.BodyPostShippingOrderDraftsImageToTextV1`, `Requests.BodyPostTaskArtifactsS3ObjectAddV1`, `Requests.BodyPostTaskGroupsS3ObjectAddV1`** — new multipart form-data request body structs for file-upload endpoints.
* **New filter parameters** (`filterStatus`, `filterType`, `filterRole`, `filterIntendedStatus`, `filterOrderIds`, `filterTaskType`, `filterTag`, `filterDepartmentId`, `filterCaseTag`, `filterBillingReviewStatus`, `filterShippingStatus`) — added to list endpoints across billing, listing, operations, orgs, and shipping clients.

## 3.0.1 - 2026-07-01
* SDK regeneration
* Unable to analyze changes with AI, incrementing PATCH version.

## 3.0.0 - 2026-06-26
### Breaking Changes
* **`DriverStatsRes`** — fields `taskGroups`, `excludedTaskGroups`, `dedupedTaskGroupDriverHours`, `overlappingTaskGroupsDetected`, `totalDriverMileageTracked`, `dedupedTaskGroupDriverMileageTracked`, and `selfReportedHoursAndMileage` are removed; replace all read and construction sites with the new optional fields `driverAnalyticsDays: [DriverAnalyticsDay]?` and `driverAnalyticsTaskGroups: [DriverAnalyticsTaskGroup]?`.
* **`DriverStatsReq.excludedTaskGroupIds`** — removed from the request struct and its initializer; remove any `excludedTaskGroupIds:` argument at call sites.
* **`LineStringCoordinatesItem`**, **`MultiPointCoordinatesItem`**, **`PolygonCoordinatesItemItem`**, **`MultiLineStringCoordinatesItemItem`**, **`MultiPolygonCoordinatesItemItemItem`**, and **`GeometryCollectionGeometriesItem`** — renamed to shorter forms (`CoordinatesItem`, `CoordinatesItemItem`, `CoordinatesItemItemItem`, and `GeometriesItem`); update all type references and construction sites.
* **`ValidationErrorLocItem`** — renamed to `LocationItem`; update all type references, pattern-match sites, and `ValidationError.loc` element-type references accordingly.
### Added
* **`DriverAnalyticsDay`** — new response type exposing per-UTC-day observed GPS mileage broken down into order in-progress (deduped), order not in-progress, and total, plus an optional `DriverSelfReportedHoursAndMileage1` record.
* **`DriverAnalyticsTaskGroup`** — new response type pairing a `TaskGroup1` with its observed in-progress GPS mileage across the full task-group interval.

## 2.0.0 - 2026-06-24
### Breaking Changes
* **`FlightConnectionLeg.departureTimeLocal`** — renamed to `departureTimeUtc`; update all read sites and any `FlightConnectionLeg(...)` call sites that passed `departureTimeLocal:` to use `departureTimeUtc:`.
* **`FlightConnectionLeg.arrivalTimeLocal`** — renamed to `arrivalTimeUtc`; update all read sites and any `FlightConnectionLeg(...)` call sites that passed `arrivalTimeLocal:` to use `arrivalTimeUtc:`.
### Changed
* **`FlightConnectionLeg`** JSON coding keys updated from `departure_time_local`/`arrival_time_local` to `departure_time_utc`/`arrival_time_utc`; any manually decoded payloads using the old key names will no longer deserialize into these fields.

## 7.0.0 - 2026-06-23
### Breaking Changes
* **`Session1.faFlightIds`**, **`Session1.faAlertIds`**, **`Session1.faAlertIdByFlightNumber`**, and **`Session1.flightStatusByFaFlightId`** — removed; update all read sites and any `Session1(...)` call sites that passed these arguments.
* **`Session1.flightLoadedStatusByFaFlightId`** — renamed to `flightLoadedStatusByFlightLegId`; update all read and construction sites to use the new name.
* **`OperationsTaskStatusEnum`** — new `cancelled` case added; exhaustive `switch` statements must add a handler or `default` branch to compile.
### Added
* **`Session1.flightLegIds`** — new optional `[String]?` field replacing the removed FlightAware-specific identifiers with internal flight leg IDs.
* **`FlightConnectionsSearchRes`**, **`FlightConnection`**, and **`FlightConnectionLeg`** — new response types for the flight connections search endpoint, carrying scored multi-leg itineraries with carrier, airport, and timing details.
* **`CiriumFlightStatus`**, **`CiriumOperationalTimes`**, **`CiriumAirportResources`**, and **`CiriumDate`** — new Cirium-sourced flight status schemas exposing OOOI times, gate/runway assignments, and UTC date wrappers.
* **`ConnectionSearchByEnum`** and **`ConnectionSearchPreferenceEnum`** — new enums for controlling flight connection search direction and preference.
* **`OperationsTaskDeadlineUpdate1`**, **`OperationsTasksBulkUpdateDeadlinesRes1`**, and **`OrderBuilderReq.initialDeadlineTimestamp`** — new types and field supporting bulk operations task deadline management at build time.

## 6.0.0 - 2026-06-22
### Breaking Changes
* **`LineItemGroupSharedTaskGroupMileageCreateClientReq`** — renamed to `SharedTaskGroupMileageCreateForProviderPayDriverClientReq`; update all type references and usages passed to `sharedTaskGroupMileageCreateV1`.
* **`Driver1.activeTaskGroupIds`** — removed from `Driver1` and moved exclusively to the new `DriverWithActiveTaskGroupIds1` type; update all sites that read this field.
* **`DriversClient.getForCallerV1`** and **`DriversClient.getByDriverIdV1`** — return type changed from `Driver1` to `DriverWithActiveTaskGroupIds1`; update all call sites that store or pattern-match the result.
* **`DriverListRes.items`** — element type changed from `[Driver1]` to `[DriverWithActiveTaskGroupIds1]`; update all iteration and decoding sites.
* **`OrgMembersAndDrivers.driver`** — type changed from `Driver1?` to `DriverWithActiveTaskGroupIds1?`; update all unwrap and construction sites.
### Added
* **`DriverWithActiveTaskGroupIds1`** — new driver read DTO that includes `activeTaskGroupIds: [String]?`, a derived list of active task group IDs computed per request from shipping task groups.
* **`LineItemGroupsClient.sharedTaskGroupMileageCreateForProviderPayProviderV1`** — new method for pricing a coordinator-pays-executor combined trip, backed by `SharedTaskGroupMileageCreateForProviderPayProviderClientReq`.
* **`DriversClient.listV1(filterStatus:)`** — new optional `filterStatus: DriverStatusEnum?` parameter for filtering drivers by status (`UNASSIGNED`, `ASSIGNED`, or `IN_PROGRESS`).
* **`OrderDraftValidationRequirements.atLeastOneTaskHasTimeWindow`** and **`OrderManifestValidationRequirements.atLeastOneTaskHasTimeWindow`** — new optional `Bool?` field indicating whether at least one task has a time window.

## 5.0.0 - 2026-06-19
### Added
* **`LineItem1.lineItemCalculationId`** — new optional `String?` field linking a line item to its backing calculation record.
* **`OrderTemplate1.taskListIds`** and **`OrderTemplateCore1.taskListIds`** — new optional `[String]?` fields for associating task lists with an order template.
* **`OperationsTaskListEntryClientCreate1`** — new request struct for supplying task list entry content (`taskType`, `title`, `description`, and optional `deadlineAnchor`/`deadlineOffsetSeconds`) when creating or editing operations task list entries.

## 4.0.0 - 2026-06-17
### Breaking Changes
* **`NotificationEventsForUsersEnum`** — new case `trackingSessionDestinationGeofenceEntered` added; exhaustive `switch` statements over this enum will fail to compile until a handler or `default` branch is added for the new case.
### Added
* **`TrackingSessionDestinationGeofenceEnteredWebhookPayload`** — new struct representing the webhook payload fired when a tracking session's tracker enters the configured destination geofence, carrying `eventType`, `eventTimestamp`, and `sessionId`.
* **`NotificationIntentAdHocClientCreate1`** — new request struct for creating ad-hoc notification intents, supporting `emailEvents`, `pushEvents`, and `smsEvents` arrays of `NotificationEventsForAdHocEnum`.
* **`Session1`** — new optional fields `destinationGeofenceLocation`, `destinationGeofenceRadiusMiles`, and `destinationGeofenceEntered` for tracking geofence configuration and entry state on a session.
* **`TaskGroup1`** — new optional `flightSetupNotes: String?` field for storing flight setup notes on a task group.

## 3.0.0 - 2026-06-16
### Breaking Changes
* **`OrderTemplateExpanded`** — renamed to `OrderTemplateExpanded1`; update all type references and construction sites to use the new name.
* **`OrderTemplateOrgRef1`** — renamed to `OrderTemplateOrgInfo1`; update all type references, including `shipperOrg` and `executorOrgs` fields on `OrderTemplateExpanded1`, to use the new name.
* **`WorkflowActorContext`** — renamed to `WorkflowActor`; update all type references to use the new name.
* **`OrderTemplate1`** — `orderInput: String?` removed and initializer parameter order changed; replace `orderInput` with the new `text: String?` field and update all construction sites to supply `coordinatorOrgId` and `departmentId` as needed.
### Added
* **`OrderGroupsClient`** (`shipping.orderGroups`) and **`OrdersAndOrderGroupsClient`** (`shipping.ordersAndOrderGroups`) — new clients for creating, listing, and managing order groups and querying expanded order groups with nested orders.
* **`OffChrtVendorClient`** (`orgs.offChrtVendor`) — new client for managing off-platform vendor shells used as billing payment destinations, with full CRUD support.
* **`BillingReviewStatusEnum`** and **`CasesClient.setBillingReviewStatusV1(caseId:request:requestOptions:)`** — new enum and method for setting billing-review status on cases and order groups.
* **`OrderGroup1`**, **`OffChrtVendor1`**, **`OrderTemplateCore1`**, **`ShippingTurnClientCreate1`**, **`UngroupedOrderRow`**, and related list/response structs — new public types supporting order group management, off-chart vendors, and the agentic order builder.
* **New optional fields** across `OrderTemplate1`, `OrdersNewDraftReq`, `StatementCreateClientReq`, `Statement1`, `Case1`, `LineItemGroup1`, `Order1`, and billing statement line item structs for `billingReviewStatus`, `orderGroupId`, `orderGroupShortId`, `paymentDestinationOffChrtVendorId`, `creationIdempotencyKey`, `coordinatorOrgId`, `departmentId`, and `text`.

## 2.0.0 - 2026-06-12
### Breaking Changes
* **`DriverUpdateRes`** — new required field `driverByDriverPingRecorded: Bool` added; update all construction and decoding sites to supply this value.
* **`FlightTrackPosition`** — renamed to `FlightTrackPosition1`; update all references to use the new name.
* **`FlightTrackWaypoint`** — renamed to `FlightTrackWaypoint1`; update all references to use the new name.
* **`FlightLegClientCreate1.carrierIata`** — changed from optional to required `String`; update all construction sites to always supply a carrier IATA code.
### Added
* **`DriverClient.updateV2(request:requestOptions:)`** — new method for recording driver location updates with a client-supplied capture timestamp, writing a driver-by-driver ping on every call.
* **`DriverSelfReportedHoursAndMileage1`** and **`DriverSelfReportedHoursAndMileageListRes`** — new public structs for driver self-reported hours and mileage records and paginated list responses.
* **`DriverByDriverDataPointClientCreate1`**, **`DriverSelfReportedHoursAndMileageClientCreate1`**, and **`DriverSelfReportedHoursAndMileageClientUpdate1`** — new request structs for creating and updating driver self-reported hours and mileage data.
* **`DriversOrgListSelfReportedHoursAndMileageV1RequestSortBy`** — new enum for sorting self-reported hours and mileage list results by `date` or `driverId`.

## 8.0.0 - 2026-06-10
### Added
* **`FlightTrackRes`** — new public struct representing the positional track for a flight leg, including an optional flown breadcrumb trail (`positions`), planned waypoints (`waypoints`), legacy route string, bearing, and heading.
* **`FlightTrackWaypoint`** — new public struct representing a lat/lon point on the published flight plan (the planned path).

## 7.0.0 - 2026-06-09
### Breaking Changes
* **`FlightInfoForTaskRes`** — `flightNumber` and `faFlightIds` removed; replaced by `flightLegs: [FlightLeg1]?`. Update all read sites to iterate the new `flightLegs` array.
* **`SetFlightInfoReq`** — `flightNumber` and `faFlightIds` removed; now requires `flightLegs: [FlightLegClientCreate1]`. Update all construction sites to pass an ordered array of `FlightLegClientCreate1` values.
* **`ShippingTaskGroupFlightInfoUpdatedWebhookPayload`**, **`TaskGroup1`**, and **`TaskGroupExpanded`** — `flightNumber` and `faFlightIds` removed; replaced by `flightLegs` or `flightLegIds` respectively. Update all read and decoding sites.
* **`OrderSchedule1`** and **`OrderScheduleAboutRes`** — new required `shortId: String` field added. Update all construction and decoding sites to supply this value.
* **`DevClient.postAgentPingScheduleV1`**, **`ScheduledPingReq`**, **`ScheduledPingRes`**, and **`ScheduleSpec`** removed entirely. Remove all call sites and references.
### Added
* **`FlightLeg1`**, **`FlightLegClientCreate1`**, **`FlightLegWebhookInfo`** — new public structs representing flight legs in API responses, creation requests, and webhook payloads respectively.
* **`FlightLegProvenanceEnum1`** — new enum with cases `manual`, `cirium`, and `flightaware` indicating the data source for a flight leg.
* **`FlightsClient.getFlightLegsForTaskGroupV1(taskGroupId:requestOptions:)`** — new method returning the ordered list of `FlightLeg1` records for a given task group.

## 6.0.0 - 2026-06-08
### Breaking Changes
* **`OrderManifest1.cargos`** and **`OrderManifest1.taskGroups`** — renamed to `cargoManifests` and `taskGroupManifests` respectively; update all read and write sites to use the new property names.
* **`TaskGroupManifest1.tasks`** — renamed to `taskManifests` (JSON key changed to `task_manifests`); update all read and write sites to use the new property name.
* **`OrderSchedule1`** — `status` renamed to `intendedStatus`, `scheduleSpec` type changed from `ScheduleSpec` to `OrderScheduleSpec1` (now optional), `orderManifest` made optional, and `orchestratorScheduleStatus`/`orchestratorScheduleCreatedAtTimestamp` removed; update all call sites and decoding logic.
* **`Task1`, `TaskArtifact1`, `TaskGroup1`, `OrderExpanded`, and `TaskGroupExpanded`** — `orderScheduleId`, `orderScheduleRunIdempotencyKey`, and `orderScheduleTemplatePath` replaced by a single `orderScheduleTemplatePathIdempotencyKey: String?` field; update all references accordingly.
* **`TaskManifest1`** — `cargoTemplateIndices` renamed to `cargoManifestIndices`, `action` type changed from `ChrtGroundProviderTaskActionEnum1` to `Action`, and **`OrderScheduleSortByEnum.status`** replaced by `.intendedStatus`; update all references and switch statements.
### Added
* **`DraftClient`** — new sub-client at `client.shipping.orderSchedules.draft` with `newV1(request:requestOptions:)` and `updateV1(orderScheduleId:request:requestOptions:)` for creating and updating draft order schedules.
* **`OrderScheduleSpec1`** — new public struct modelling an order schedule specification with an optional `ScheduleCalendarSpec`, `startAt`/`endAt` dates, and a required IANA `timeZoneName`.
* **`CargoManifest1.awbNumber`** — new optional `String?` field for the IATA Air Waybill number on cargo manifests used in scheduled orders.
* **`TaskManifest1.geofenceDistanceMiles`** — new optional `Double?` field added to task manifests.

## 5.0.0 - 2026-06-07
### Breaking Changes
* **`ExpandedClient.typeaheadV1`**, **`OrdersExpandedClient.typeaheadV1`**, and **`TaskGroupsExpandedClient.typeaheadV1`** — removed; order-draft typeahead is now on **`OrderDraftsClient.typeaheadV1`** at a new URL — replace call sites with `client.shipping.orderDrafts.typeaheadV1(...)`.
* **`OperationsTasksClient.listV1`** — parameter `filterOrderId` renamed to `filterOrderIds`; update all call sites to use the new parameter name.
* **`OperationsTasksClient.completeV1`** and **`uncompleteV1`** — removed; use `updateStatusV1` with the appropriate `OperationsTaskStatusReq` to mark tasks complete or incomplete.
* **`OrderTypeaheadResult.values`** — type changed from `[String]` to `[OrderTypeaheadValue]`; update any code reading values as plain strings to use the new `OrderTypeaheadValue` type.
* **`OperationsTaskTypeEnum.precheck`** — replaced by `flightCheck`, `facilityCheck`, and `weatherCheck`; update all switch statements and references to use the new cases.
### Added
* **`OrderTemplatesClient`** — new sub-client at `client.shipping.orderTemplates` exposing full order-template lifecycle management including `getByIdV1`, `listV1`, `createV1`, `updateV1`, `deleteV1`, `archiveV1`, `unarchiveV1`, and `referencesRemoveV1`.
* **`OrderTemplate1`**, **`OrderTemplateExpanded`**, and related structs/enums — new public types modelling order templates, their expanded references, and sort/column options.
* **`Requests.OrderTemplateClientCreate1`** and **`Requests.OrderTemplateClientUpdate1`** — new request structs for creating and updating order templates with nullable-clear `*SetToNone` flag support.
* **`OrdersClient.typeaheadV1(query:limit:)`** and **`TaskGroupsClient.typeaheadV1(query:limit:)`** — new typeahead search methods returning `[OrderTypeaheadResult]` and `[TaskGroupTypeaheadResult]` respectively.
* **`Order1.orderTemplateId`** — new optional `String?` field linking an order to the template it was created from.

## 4.2.0 - 2026-06-05
### Added
* **`CargoaiTrackAndTraceClient`** — new sub-client on `IntegrationsClient` (at `client.integrations.cargoaiTrackAndTrace`) exposing `subscriptionV1`, `updatesV1`, `subscriptionsByTaskGroupV1`, `subscribeV1`, and `refreshV1` methods for managing CargoAI AWB track-and-trace subscriptions and updates.
* **`CargoAiTrackAndTraceSubscription1`**, **`CargoAiTrackAndTraceUpdate1`**, and related types — new public structs and enums modelling CargoAI tracking subscriptions, update payloads, events, flights, ULDs, alerts, and webhook acknowledgements.
* **`Requests.CargoAiTrackAndTraceSubscribeReq`** — new request struct for the subscribe endpoint, accepting an `awb` string and an optional `emails` array.
* **`awbNumber: String?`** — new optional IATA Air Waybill number field added to `Cargo1`, `CargoClientCreate1`, and `CargoClientUpdate1`; `CargoClientUpdate1` also gains `awbNumberSetToNone: Bool?` to explicitly clear the value.
* **`TaskGroupExpanded.awbNumbers`** — new optional `[String]?` field exposing AWB numbers associated with a task group's cargo.

## 4.1.0 - 2026-06-04
### Added
* **`ValidationIssue`** — new public struct representing a single validation problem, carrying a `requirementKey` string and an optional `scope`.
* **`ValidationIssueScope`** — new public struct that scopes a `ValidationIssue` to an optional `taskGroupId`, `taskId`, or `cargoId`.
* **`OrderDraftValidationResult.issues`** — new optional `[ValidationIssue]?` field that surfaces structured validation issues returned by the order-draft validation endpoint.

## 4.0.0 - 2026-06-03
* feat!: rename/replace counterparty fields, task list methods, and task type enum cases
* Multiple breaking API surface changes across routing rules, task lists,
* and operations task types. Existing callers must update all affected
* call sites before upgrading.
* Key changes:
* `RoutingCounterpartyTypeEnum` deleted; `DepartmentRoutingRule1` and `Requests.DepartmentRoutingRuleClientCreate1` replace `counterpartyType`/`counterpartyId` with `shipperOrgId: String?` and `offChrtShipperOrgId: String?`
* `DepartmentRoutingRulesClient.deleteV1(counterpartyType:counterpartyId:)` replaced by `deleteV1(shipperOrgId:offChrtShipperOrgId:)` with new query-param-based URL
* `OperationsTaskListsClient.addEntriesV1` renamed to `setEntriesV1` (new request type `OperationsTaskListSetEntries1`); `removeEntriesV1` renamed to `reorderEntriesV1` (new request type `OperationsTaskListReorderEntries1`)
* `applyToCaseV1` parameter `overallDeadlineTimestamp` renamed to `initialDeadlineTimestamp`
* `OperationsTaskTypeEnum` cases `dispatchDriver`, `verifyDriverReadiness`, `shareInstructions`, `monitorTransit`, `monitorSla`, `callDriver`, `verifyTaskArtifacts` removed; new cases `precheck`, `trackAndVerify`, `contactCustomer`, `contactAgent`, `contactAirline`, `contactOther` added
* New `DeadlineAnchorEnum` type and `deadlineAnchor: DeadlineAnchorEnum?` field on `OperationsTaskListEntry1`
* New `CargoClient.unassociateWithTaskV1` and `OrderDraftsClient.setTaskGroupOrderingV1` methods
* New request structs `Requests.OrderDraftUnassociateCargoWithTaskReq` and `Requests.SetTaskGroupOrderingDraftReq`
* 🌿 Generated with Fern

## 3.0.0 - 2026-06-02
### Breaking Changes
* **`TaskGroup1.orderCancelled`** — the `Bool?` property has been removed; replace any access with the new `cancelledAtTimestamp: Date?` property.
* **`OrderSortByEnum.orderCancelledAtTimestamp`** — renamed to `cancelledAtTimestamp` (raw value `"cancelled_at_timestamp"`); update all exhaustive `switch` statements and sort-by call sites.
* **`CargoStatusEnum1`, `OrderStatusEnum1`, `TaskArtifactStatusEnum1`, `TaskGroupStatusEnum1`, `TaskStatusEnum1`** — each gains a new `cancelled` case; exhaustive `switch` statements over these enums will fail to compile until a `cancelled` branch or `default` is added.
### Added
* **`DriversClient.getStatsV1(driverId:request:)`** — new method that retrieves overlap-corrected driver stats (hours worked and observed mileage) for a given driver, returning a `DriverStatsRes`.
* **`OrderDraftsClient.deleteManyV1(request:)`** — new method for bulk-deleting multiple draft orders and their associated entities in a single call.
* **`cancelledAtTimestamp: Date?`** — new optional timestamp field on `Cargo1`, `TaskArtifact1`, and `TaskGroup1`, and a new `cancelledAtTimestamp` sort case on `TaskGroupSortByEnum`.
* **`orderHasShipper: Bool?`** — new optional field on `OrderDraftValidationRequirements` and `OrderManifestValidationRequirements` indicating whether the order has an assigned shipper.
* **New request/response structs** — `Requests.DriverStatsReq`, `Requests.OrderDraftAddExecutorReq`, `Requests.OrderDraftUpdateDriverReq`, `Requests.OrdersCancelManyReq`, `Requests.OrdersDraftDeleteManyReq`, and `DriverStatsRes` added to support new client methods.

## 2.0.1 - 2026-06-01
* SDK regeneration
* Unable to analyze changes with AI, incrementing PATCH version.

## 2.0.0 - 2026-05-31
### Breaking Changes
* **`DepartmentEnum`** has been renamed to `DepartmentTypeEnum`; update all type references from `DepartmentEnum` to `DepartmentTypeEnum`.
* **`Department1.department`** has been renamed to `Department1.departmentType` (type `DepartmentTypeEnum`); update all property accesses and initializer call sites accordingly.
* **`Requests.DepartmentClientCreate1`** — the `department: DepartmentEnum` parameter in the initializer is now `departmentType: DepartmentTypeEnum`; update all construction sites.
* **`DepartmentsClient.listV1(filterDepartment:)`** — the `filterDepartment` parameter is renamed to `filterDepartmentType` and now accepts `DepartmentTypeEnum?`; update all call sites.
* **`DepartmentSortByEnum.department`** — the enum case is renamed to `departmentType` (raw value `"department_type"`); update any exhaustive switch statements.
### Added
* **`DepartmentTypeEnum`** gains five new cases: `healthcare`, `industrials`, `liveAnimals`, `lifeSciences`, and `radiopharma`.

## 1.711.0 - 2026-05-29
### Added
* **`ScanClient`** — new client on `TaskArtifactsClient.scan` with `addV1` and `deleteV1` methods for appending and removing barcode/QR scan payloads on SCAN-type task artifacts.
* **`ScanPayloadKindEnum`** and **`Requests.AddScanPayloadReq`** — new enum and request struct supporting the `expected` and `observed` scan payload kinds used by `ScanClient`.
* **`TaskArtifactTypeEnum1.scan`** — new `scan` case added to the task artifact type enum; `TaskArtifact1` and `TaskArtifactClientCreate1` gain optional `expectedScanPayloads` and `observedScanPayloads` fields.
* **`Driver1.lastSeenAtLocationCity`** and **`Driver1.lastSeenAtLocationLargeCity`** — new optional `String?` fields exposing city and large-city resolution of the driver's last-seen location.
* **`DeviceLimitedForList1.lastSeenAtLocationCity`** and **`DeviceLimitedForList1.lastSeenAtLocationLargeCity`** — same city-level location fields added to the device list schema.

## 1.705.0 - 2026-05-28
### Added
* **`Session1.lastSeenAtLocationCity`** and **`Session1.lastSeenAtLocationLargeCity`** — new optional `String?` fields exposing city and large-city resolution of the session's last-seen location.

## 1.693.0 - 2026-05-27
### Added
* **`ChecklistsClient`** — new client on `OperationsClient.checklists` for creating, updating, listing, archiving, and managing checks on checklists.
* **`OperationsTasksClient`** — new client on `OperationsClient.operationsTasks` for full lifecycle management of operations tasks, including create, update, delete, complete, uncomplete, and comment workflows.
* **`CasesClient`** — new methods `recordImageAnalysisResultsV1`, `applyChecklistV1`, `disableCheckV1`, `enableCheckV1`, `dismissCheckV1`, and `undismissCheckV1` for managing case-level check state and applying checklists.
* **`TaskArtifactsS3ObjectClient.writeAiImageDescriptionV1`** — new method to write an LLM-generated `AiImageDescription` onto an existing task artifact S3 object metadata record.
* **New schemas** — `AiImageDescription`, `ChecklistsClient`, `OperationsTask1`, `Check1`, `CaseChecksSummary1`, `LlmModelEnum`, and related supporting types added to support checklist, operations task, and AI image description features; `Case1` gains optional `enabledCheckKeys`, `disabledCheckKeys`, `checks`, and `checksSummary` fields; `TaskArtifactS3ObjectMetadata1` gains optional `aiImageDescription` field.

## 1.690.0 - 2026-05-22
### Added
* **`TasksClient.waitTimeGeofenceV1`**, **`waitTimeStartV1`**, **`waitTimeEndV1`**, **`waitTimeValidateV1`**, and **`waitTimeOverrideV1`** — new methods for managing driver wait-time sessions on shipping tasks, including geofence checks, session lifecycle, validation, and manual overrides.
* **`TaskWaitTimeGeofenceRes`** — new response schema returned by `waitTimeGeofenceV1`, containing `inGeofence`, `driverLocationAvailable`, `distanceMiles`, and `geofenceDistanceMiles` fields.
* **`Requests.WaitTimeOverrideReq`** — new request body struct for `waitTimeOverrideV1` with optional `geofenceDistanceMiles`, `waitTimeStartTimestamp`, and `waitTimeEndTimestamp` fields.
* **`Task1`** and **`TaskClientCreate1`** — new optional fields `geofenceDistanceMiles`, `waitTimeStartTimestamp`, `waitTimeEndTimestamp`, `waitTimeStartedInGeofence`, `waitTimeValidated`, and `waitTimeValidatedByUserId` to surface wait-time state on tasks.
* **`TaskGroup1.waitTimeTotalMinutes`** and **`Driver1.waiting`** — new optional fields exposing aggregated wait-time duration on task groups and current waiting status on drivers.

## 2.0.0 - 2026-05-22
### Breaking Changes
* **`TasksClient.attemptV1`** now requires a `request: Requests.AttemptTaskReq` parameter. Update all call sites to pass `request: .init()` to preserve the previous no-body behavior, or supply an `AttemptTaskReq` with an optional `executorOrgNote`.
### Added
* **`Requests.AttemptTaskReq`** — new request body struct for `attemptV1` with an optional `executorOrgNote: String?` field for attaching an executor organization note to a task attempt.
* **`TaskGroupClient.setVehicleTypeV1`** — new method to set or clear the vehicle type on a draft task group, backed by the new **`Requests.SetVehicleTypeReq`** struct.
* **`vehicleType: VehicleTypeEnum?`** — optional vehicle type field added to `TaskGroup1`, `TaskGroupManifest1`, and `Requests.OrderDraftAddTaskGroupReq`.

## 1.685.1 - 2026-05-21
* chore: add filterStatus, filterType, and other filter params to wire tests
* Update wire test fixtures across billing, listing, operations, orgs,
* and shipping clients to include newly supported optional filter
* parameters. These changes exercise the new query parameters added to
* list endpoints in the SDK.
* Key changes:
* Add `filterStatus` parameter to wire tests for BillingLedgerPeriods, BillingLedgers, LineItemGroups, Statements, BidThreads, Listings, Cases, OrderSchedules, Orders (expanded), and TaskGroups (expanded)
* Add `filterType` parameter to Listings wire tests
* Add `filterDepartmentId` parameter to Cases wire tests
* Add `filterDepartment` parameter to Departments wire tests
* Add `filterRole` parameter to Orgs and Drivers wire tests
* Add `filterOrchestratorScheduleStatus` parameter to OrderSchedules wire tests
* 🌿 Generated with Fern

## 3.0.0 - 2026-05-21
### Added
* **`DriversClient.complianceDocuments`** — new `DriversComplianceDocumentsClient` sub-client for managing driver compliance documents and their associated S3 objects.
* **`ComplianceDocumentsS3ObjectClient`** — methods `getS3ObjectMetadataV1`, `getV1`, `addV1`, and `deleteV1` for retrieving, streaming, uploading, and deleting driver compliance document files.
* **`DriverComplianceDocument1`** and **`DriverComplianceDocumentTypeEnum1`** — new schemas representing a driver compliance document and its type (`driversLicense`, `commercialDriversLicense`).
* **`OrgComplianceDocument1`** and **`OrgComplianceDocumentTypeEnum1`** — new schemas representing an org compliance document and its type (`securityThreatAssessment`, `insurance`).
* **`DriverComplianceDocumentS3ObjectMetadata1`**, **`OrgComplianceDocumentS3ObjectMetadata1`**, and **`DateTimeWindow1`** — new supporting schemas for compliance document file metadata and date-range windows.

## 2.0.0 - 2026-05-20
* feat!: rename ShippingTaskGroupCourierOrgAssigned to ShippingTaskGroupProviderAssigned and add new webhook payload types
* Rename the `ShippingTaskGroupCourierOrgAssignedWebhookPayload` struct and its
* associated `courierOrgId` property to `ShippingTaskGroupProviderAssignedWebhookPayload`
* and `providerOrgId` respectively, reflecting a terminology shift from "courier org"
* to "provider". The corresponding `NotificationEventsForOrgsEnum` case is also renamed
* from `shippingTaskGroupCourierOrgAssigned` to `shippingTaskGroupProviderAssigned`.
* Several new webhook payload types and notification event enum cases are introduced
* to support task attempted, executor org note added, bid thread action added,
* operations case message/file, and billing line item file events.
* Key changes:
* BREAKING: `ShippingTaskGroupCourierOrgAssignedWebhookPayload` renamed to `ShippingTaskGroupProviderAssignedWebhookPayload`; `courierOrgId` property renamed to `providerOrgId`; `NotificationEventsForOrgsEnum.shippingTaskGroupCourierOrgAssigned` renamed to `shippingTaskGroupProviderAssigned`
* New webhook payload types: `ShippingTaskAttemptedWebhookPayload`, `ShippingTaskExecutorOrgNoteAddedWebhookPayload`, `ListingBidThreadActionAddedWebhookPayload`, `OperationsCaseMessageWebhookPayload`, `OperationsCaseS3ObjectAddedWebhookPayload`, `BillingLineItemS3ObjectAddedWebhookPayload`
* New enum cases added to `NotificationEventsForOrgsEnum` and `NotificationEventsForUsersEnum` for task attempted, executor org note, bid thread action, operations case message/file, and billing line item file events
* 🌿 Generated with Fern

## 2.0.0 - 2026-05-19
### Breaking Changes
* **`NotificationEventsForOrgsEnum`** — four new cases added (`listingListingDriverInvitedToBid`, `listingListingProviderInvitedToBid`, `operationsCaseOperatorAssigned`, `operationsCaseGroupAssigned`); add these cases or a `default` clause to all exhaustive switch statements.
* **`NotificationEventsForUsersEnum`** — three new cases added (`listingListingDriverInvitedToBid`, `operationsCaseOperatorAssigned`, `operationsCaseGroupAssigned`); add these cases or a `default` clause to all exhaustive switch statements.
* **`TaskStatusEnum1`** — new `attempt` case added; add this case or a `default` clause to all exhaustive switch statements.
### Added
* **`TasksClient.executorOrgNotes`** — new `ExecutorOrgNotesClient` sub-client with `addV1` for posting executor-side notes to a task, backed by the new `Requests.AddExecutorOrgNoteReq` request type and `TaskExecutorOrgNote1` schema.
* **`TasksClient.attemptV1`** — new method to mark a task as `ATTEMPT` status via `PUT /shipping/tasks/attempt/v1/{taskId}`.
* **`Task1`** — new optional fields `executorOrgNotes` and `attemptedAtTimestamp` added to the task model.
* **New webhook payload types** added for listing bid invitation and operations case assignment events (`ListingListingDriverInvitedToBidWebhookPayload`, `ListingListingProviderInvitedToBidWebhookPayload`, `OperationsCaseOperatorAssignedWebhookPayload`, `OperationsCaseGroupAssignedWebhookPayload`).
### Changed
* **Authorization persona labels** updated in doc comments across shipping and tracking clients: `courier_driver` → `driver_for_executor`, `forwarder_org_operators` → `coordinator_org_operators`, and `courier_org_operators` → `executor_org_operators`.
* **`auth: api_key`** annotation added to doc comments for tracking endpoints across `DevicesClient`, `SessionsClient`, `DriverClient`, `SharingSettingsClient`, and timeseries clients.

## 1.662.1 - 2026-05-18
* SDK regeneration
* Unable to analyze changes with AI, incrementing PATCH version.

## 2.0.0 - 2026-05-15
### Breaking Changes
* **`Caller`** — required property `o: ClerkOrgData` removed and Clerk-specific optionals `orgPublicMetadata` and `primaryEmailAddress` replaced with `orgRole`, `orgType`, `orgSubscription`, and `userEmail`; update all `Caller` construction and access sites.
* **`ClerkOrgData`** — type removed entirely; the file has been replaced by `InternalDelegationTokenRes`; remove any references to `ClerkOrgData`.
* **`OrgRoleEnum`** — cases `administrator` and `driver` renamed to `admin` and `member` respectively; update all switch statements and comparisons that reference the old case names.
* **`OrgInfoResponse`** — fields `hasImage`, `maxAllowedMemberships`, `adminDeleteEnabled`, `createdAt`, and `updatedAt` changed from required (`Bool`/`Int`) to optional (`Bool?`/`Int?`); add nil-handling at all access sites.
### Added
* **`InternalDelegationTokenReq`** and **`InternalDelegationTokenRes`** — new schema types supporting internal delegation token request/response flows.
* **`WorkflowActorContext`** — new schema type carrying actor identity (`userId`, `orgId`, `orgType`, and optional role/subscription/email) for workflow delegation.
* **`CallerCredentialTypeEnum.internalDelegationJwt`** — new credential type case for internal delegation JWTs.

## 1.659.0 - 2026-05-15
### Added
* **`BillingClient.lineItems`** — new `LineItemsClient` sub-client with a nested `s3Objects` (`LineItemsS3ObjectsClient`) for managing S3 objects attached to line items.
* **`LineItemsS3ObjectsClient`** — exposes `getS3ObjectMetadataV1`, `getV1` (binary stream), `addV1` (multipart file upload), and `deleteV1` for line item S3 object lifecycle management.
* **`LineItemGroupsClient.getLineItemsV1`** — retrieves all `LineItem1` records for a given line item group, categorized into `items`, `agreementLineItems`, `amendmentLineItems`, `pendingLineItems`, and `deniedLineItems`.
* **`LineItemGroupLineItemsRes`** — new response schema returned by `getLineItemsV1` containing categorized line item arrays.
* **`LineItemS3ObjectMetadata1`** — new schema type representing S3 object metadata for a line item, including upload timestamp, uploader IDs, content type, filename, and optional blurhash.

## 2.0.0 - 2026-05-14
### Breaking Changes
* **`ListingsClient.byIdV1`** — now returns `ListingForBidder1` (an envelope with `.listing` and `.taskGroup`) instead of `ListingLimitedForBidder1`; update all call sites to access `.listing` and `.taskGroup` on the response.
* **`ListingForBidderListRes.items`** — element type changed from `[ListingLimitedForBidder1]` to `[ListingForBidder1]`; update any code iterating over items to unwrap the new envelope type.
* **`TaskGroupQuoteClientReq`** — removed; replace with the new per-payer request types (`TaskGroupQuoteForShipperPayProviderClientReq`, `TaskGroupQuoteForProviderPayProviderClientReq`, or `TaskGroupQuoteForProviderPayDriverClientReq`) depending on the payment flow.
### Added
* **`Requests.TaskGroupQuoteForShipperPayProviderClientReq`**, **`Requests.TaskGroupQuoteForProviderPayProviderClientReq`**, and **`Requests.TaskGroupQuoteForProviderPayDriverClientReq`** — new per-payer request types replacing `TaskGroupQuoteClientReq`, each carrying the fields relevant to their respective payment flow.
* **`ListingTaskForBidder1`** and **`ListingTaskGroupForBidder1`** — new schema types exposing task and task-group data (including `action`, `location`, and `mileageEstimated`) to bidders on a listing.

## 1.651.1 - 2026-05-13
* chore: add filterStatus, filterType, filterRole, filterDepartment, and filterOrchestratorScheduleStatus to wire tests
* Update wire test fixtures across billing, listing, operations, orgs, and
* shipping clients to include newly added optional filter parameters. These
* test-only changes exercise the new filter parameters that were previously
* added to the public API surface.
* Key changes:
* Add `filterStatus` to BillingLedgerPeriods, BillingLedgers, LineItemGroups, Statements, BidThreads, Listings, OrderSchedules, Orders (Expanded), and TaskGroups (Expanded) wire tests
* Add `filterType` to Listings wire tests
* Add `filterRole` to Orgs and Drivers wire tests
* Add `filterDepartment` and `filterDepartmentId` to Departments and Cases wire tests
* Add `filterOrchestratorScheduleStatus` to OrderSchedules wire tests
* 🌿 Generated with Fern

## 2.0.0 - 2026-05-12
### Breaking Changes
* **`OrgsClient.setOrgTypeV1`** — renamed to `setupOrgV1`; replace `Requests.SetOrgTypeReq` with `Requests.SetupOrgReq`, which now requires `orgType` and accepts optional `handle`/`companyName` for a unified onboarding call.
* **`StripeClient.syncStripeToClerkV1`** — removed; replace with `createCustomerPortalSessionV1()`, which returns `CreateCustomerPortalSessionRes` (with a `url` field) instead of `Bool`.
* **`PublicDataClient.createV1`** — removed with no replacement; delete all call sites and remove references to `CreateOrgPublicDataRes` and `Requests.CreateOrgPublicDataReq`, which have also been deleted.
* **`Requests.CreateCheckoutSessionReq`** — `priceName: PriceNameEnum` replaced by `productId: String` and `priceId: String`; update all initializers and remove any use of `PriceNameEnum`, which has been deleted.
* **`UserPrivateData1.stripeCustomerId`** — field removed from `UserPrivateData1`; the field now lives on `OrgPrivateData1` — update any code reading `stripeCustomerId` from user private data to read from the org model instead.
### Added
* **`RateSheetMappingsClient.listRateSheetIdsByCounterpartyV1`** — lists rate sheet IDs mapped to a counterparty for a given task group type, with optional counterparty filters.
* **`CreateCustomerPortalSessionRes`** — new response schema returned by `createCustomerPortalSessionV1`, containing a Stripe customer-portal `url`.
* **`OrgPrivateData1.stripeCustomerId`** — new optional field on `OrgPrivateData1` carrying the Stripe customer ID at the org level.

## 2.0.0 - 2026-05-12
### Breaking Changes
* **`createdByUserId`** — changed from `String` to `String?` on `Order1`, `Task1`, `TaskArtifact1`, `TaskGroup1`, and related models; add `if-let`/`guard-let` unwrapping at all call sites that read this property directly.
* **`OrderSchedulesClient.createV1`** — renamed to `newV1` with a new required request shape (`schemaVersion`, `orderManifest`, `scheduleSpec`); update all call sites to use the new method and request type.
* **`OrderSchedulesClient.roundTripModelTestV1`** — removed with no replacement; delete any calls to this method.
* **`OrderSchedulesClient.listV1`** — now returns `OrderScheduleListRes` (paginated) instead of `[OrderScheduleStub]`; update response-handling code accordingly.
* **`ReadOrderAgentRes`** and **`OrderScheduleStub`** — both types removed; replace with `OrderManifestValidationResult` and `OrderScheduleListRes`/`OrderSchedule1` respectively.
### Added
* **`OrderSchedulesClient`** lifecycle methods — `takeOwnershipV1`, `activateV1`, `unpauseV1`, `pauseV1`, `archiveV1`, `triggerV1`, and `aboutV1(orderScheduleId:)` added for full order-schedule lifecycle management.
* **`AgenticClient`** — new client exposing `newV1` and `newWithStreamingV1` for populating an order draft from natural language input, with optional SSE progress streaming.
* **`OrderManifestClient`** — new client exposing `validateV1` for validating an `OrderManifest1` before scheduled order creation.
* **`orderScheduleId`, `orderScheduleRunIdempotencyKey`, `orderScheduleTemplatePath`** — new optional fields added to order, task, task-group, and cargo models linking records to their originating order schedule.
* **`filterStatus`, `filterType`, `filterDepartment`, `filterRole`, `filterDepartmentId`** — new filter parameters added to list endpoints across billing, listings, bid-threads, departments, orgs, and drivers clients.

## 2.0.0 - 2026-05-11
### Breaking Changes
* **`DevClient.postAgentV1`** — renamed to `postAgentOpenaiPingV1`; update all call sites and replace `Requests.AgentReq` with `Requests.PingOpenAiReq` (now requires a `prompt: String` parameter).
* **`AgentReq` / `AgentRes`** — both types have been removed; replace with `PingOpenAiReq` / `PingOpenAiRes`. `PingOpenAiRes` no longer includes `logisticsFact` or `topicsUsed` fields — remove any references to those properties.
* **`DevClient.postAgentScheduledHelloPocV1`** — renamed to `postAgentPingScheduleV1`; update all call sites and replace `Requests.ScheduledHelloPocReq` (which required `driverName`) with `Requests.ScheduledPingReq` (all fields optional).
* **`ScheduledHelloPocReq` / `ScheduledHelloPocRes`** — both types have been removed; replace with `ScheduledPingReq` / `ScheduledPingRes`. `ScheduledPingRes` replaces `orderId`/`driverName` with `pingId`/`message` — update any decoding or construction of these fields.
### Added
* **`ShippingClient_.orderSchedules`** — new `OrderSchedulesClient` exposing `getByIdV1`, `listV1`, `createV1`, `roundTripModelTestV1`, `updateV1`, and `deleteV1` for managing order schedules.
* **`OrderScheduleStub`, `OrderScheduleCreateReq`, `OrderScheduleUpdateReq`, `OrderScheduleRoundTripModelTestReq`, `OrderScheduleRoundTripModelTestRes`** — new schema types supporting the order schedules resource.

## 1.639.0 - 2026-05-09
### Added
* **`DevClient.postAgentPingV1(request:requestOptions:)`** — runs a lightweight Temporal workflow and activity round trip for developer diagnostics, returning a `PingRes` with timestamps.
* **`DevClient.postAgentScheduledHelloPocV1(request:requestOptions:)`** — creates or updates a Temporal Schedule that runs the scheduled hello workflow for a driver, returning a `ScheduledHelloPocRes`.
* **`PingReq` / `PingRes`** — new request and response types for the agent ping endpoint.
* **`ScheduledHelloPocReq` / `ScheduledHelloPocRes`** — new request and response types for the scheduled hello POC endpoint.
* **`ScheduleSpec`, `ScheduleCalendarSpec`, `ScheduleIntervalSpec`, `ScheduleRange`** — new schema types for expressing Temporal schedule specifications.

## 1.625.1 - 2026-05-09
* SDK regeneration
* Unable to analyze changes with AI, incrementing PATCH version.

## 2.0.0 - 2026-05-03
### Breaking Changes
* **`ShippingClient_.docs`** — the `docs` property has been removed from `ShippingClient_`; calls to `shipping.docs.postGenerateV1(...)` will no longer compile. Remove all usages of this property and contact support for an alternative.
* **`DocsClient`** — the entire `DocsClient` class (including `postGenerateV1`) has been deleted. Update any direct references to this type.
* **`Requests.GenerateShippingDocReq`** — this request struct has been removed. Remove any construction or decoding of this type.
* **`ShippingDocTemplateEnum`** — the `pod`/`bol` enum has been deleted. Remove any references to this type or its cases.

## 1.615.1 - 2026-04-23
* chore: update wire tests with new optional filter parameters
* Add new optional filter parameters to wire test fixtures across
* multiple client test files. These test-only changes reflect the
* addition of filterStatus and filterRole parameters to several
* list endpoints.
* Key changes:
* Add `filterStatus: [.staged]` to `billing.lineItemGroups.listForCourierOrgV1` wire test
* Add `filterStatus: [.staged]` to `billing.statements` list wire tests
* Add `filterRole: [.owner]` to `orgs.listMembersV1` and `shipping.drivers.listOrgMembersAndDriversV1` wire tests
* Add `filterStatus: [.draft]` to `shipping.orders.expanded` and `shipping.taskGroups.expanded` list wire tests
* 🌿 Generated with Fern

## 1.612.1 - 2026-04-20
* chore: update wire tests with new optional filter parameters
* Add new optional filter parameters to wire test fixtures across
* multiple client test files. These test-only changes reflect the
* addition of filterStatus and filterRole parameters to several
* list endpoints.
* Key changes:
* Add `filterStatus: [.staged]` to `billing.lineItemGroups.listForCourierOrgV1` wire test
* Add `filterStatus: [.staged]` to `billing.statements` list wire tests
* Add `filterRole: [.owner]` to `orgs.listMembersV1` and `shipping.drivers.listOrgMembersAndDriversV1` wire tests
* Add `filterStatus: [.draft]` to `shipping.orders.expanded` and `shipping.taskGroups.expanded` list wire tests
* 🌿 Generated with Fern

## 1.609.0 - 2026-04-14
* [ADDED] `billing.statements.listV1` and `expandedListV1` now accept an optional `filterOrderShortId: String?` parameter for filtering statements by order short ID. The existing `filterOrderId` parameter is deprecated — prefer `filterOrderShortId` going forward.
* [ADDED] `shipping.orderDrafts.expanded.listV1`, `shipping.orders.expanded.listForForwarderOperatorsV1`, `shipping.taskGroups.expanded.listForCourierOperatorsV1`, and `shipping.taskGroups.expanded.listForCourierDriverV1` now accept an optional `filterOffChrtShipperOrgId: String?` parameter for filtering by off-charter shipper org ID.

## 2.0.0 - 2026-04-11
**Breaking change to task group typeahead response type**
* `TaskGroupsExpandedClient.typeaheadV1` now returns `[TaskGroupTypeaheadResult]` instead of `[String]`. Each `TaskGroupTypeaheadResult` contains a `type` field (`TaskGroupTypeaheadFieldEnum`: `.orderShortId` or `.orderOffChrtReferenceId`) and a `values` array of matching strings. Update all call sites to use the new structured type.
**New capabilities**
* `shipping.orderDrafts.expanded.listV1` now accepts optional `filterCourierOrgId`, `filterForwarderOrgId`, and `filterShipperOrgId` parameters.
* `shipping.orders.expanded.listForForwarderOperatorsV1` now accepts optional `filterCourierOrgId` and `filterShipperOrgId` parameters.
* `shipping.orders.expanded.listForShipperOperatorsV1` now accepts optional `filterCourierOrgId` and `filterForwarderOrgId` parameters.
* `shipping.taskGroups.expanded.listForCourierOperatorsV1` now accepts optional `filterDriverId`, `filterForwarderOrgId`, and `filterShipperOrgId` parameters.
* `shipping.taskGroups.expanded.listForCourierDriverV1` now accepts optional `filterForwarderOrgId` and `filterShipperOrgId` parameters.
* `Order1` now exposes an optional `courierOrgIds: [String]?` field.
* `TaskGroup1` now exposes optional `forwarderOrgId`, `shipperOrgId`, and `offChrtShipperOrgId` fields.

## 1.602.0 - 2026-04-11
* `TaskGroupExpanded` now exposes four new optional organization ID fields: `courierOrgId`, `forwarderOrgId`, `shipperOrgId`, and `offChrtShipperOrgId`. These complement the existing company name and handle fields, giving callers direct access to the raw org ID strings (e.g. `"org_…"`) for each party on a task group.

## 1.596.0 - 2026-04-08
**Tive tracking integration support**
* A new `trackingIntegrations` property is now available on `ChrtClient`, exposing a `TiveClient` with three sub-clients: `devices`, `shipments`, and `timeseries`.
* `trackingIntegrations.tive.devices` supports listing and retrieving Tive IoT tracker devices with filtering and sorting.
* `trackingIntegrations.tive.shipments` supports listing and retrieving Tive shipments with filtering and sorting.
* `trackingIntegrations.tive.timeseries` supports fetching the last-seen data point, querying raw sensor data over a time range, and syncing new data points from the Tive API.

## 2.0.0 - 2026-04-07
**Breaking change to order typeahead response type**
* `OrdersExpandedClient.typeaheadV1` now returns `[OrderTypeaheadResult]` instead of `[String]`. Each `OrderTypeaheadResult` contains a `type` field (`OrderTypeaheadFieldEnum`: `.shortId` or `.offChrtReferenceId`) and a `values` array of matching strings. Update all call sites to use the new structured type.
**New capabilities**
* A new `typeaheadV1(query:limit:)` method is now available on `shipping.orderDrafts.expanded`, enabling typeahead search over draft orders by `short_id` and `off_chrt_reference_id`.
* `shipping.orderDrafts.expanded.listV1` now accepts an optional `search` parameter for full-text filtering of draft orders.

## 2.0.0 - 2026-04-06
**Breaking changes to driver sharing settings**
* `CargoByDriverSharingSettings1.driverId` is now `String?` (previously `String`) — callers must unwrap this value with `if let` or `guard let`.
* `TaskGroupByDriverSharingSettings1.driverId` is now `String?` (previously `String`) — callers must unwrap this value with `if let` or `guard let`.
* The `driverId` parameter has been removed from `CargoByDriverSharingSettingsUpdateReq` and `TaskGroupByDriverSharingSettingsUpdateReq` — remove any `driverId:` argument from calls to these initializers.

## 1.576.0 - 2026-04-02
**Expanded search and filtering across list endpoints**
* `listShippersV1`, `listCouriersV1`, and `listForwardersV1` on `ConnectionsClient` now accept an optional `search` parameter to filter results by company name or handle.
* `OffChrtShipperOrgClient.listV1` now accepts an optional `search` parameter to filter off-platform shipper organizations by company name.
* `OrgsClient.listMembersV1` now accepts an optional `search` parameter to filter members by first or last name.
* `DriversClient.listOrgMembersAndDriversV1` now accepts optional `search`, `sortBy`, and `sortOrder` parameters for name-based search and result ordering.
* `DirectoryEntriesClient.listV1` now accepts an optional `filterEntryOrgId` parameter to scope results to a specific organization.

## 2.0.0 - 2026-03-31
* The `orderIdOrShortId` parameter has been renamed to `orderRef` across multiple API methods to better reflect its support for order IDs, short IDs, and off-chart reference IDs. Update method calls to use the new parameter name: `orderRef` instead of `orderIdOrShortId`.

## 1.563.0 - 2026-03-27
**Enhanced filtering and document generation capabilities**
* **Order and task group filtering** now supports filtering by cancellation status across all expanded list methods for forwarder operators, shipper operators, courier operators, and courier drivers.
* **PDF document generation** improved with proper binary data handling in `DocsClient.postGenerateV1` method.
* **Task updates** expanded to allow order creators to edit comments on non-draft tasks, in addition to existing operational field updates by logistics owners.
* **Order builder streaming** now returns structured response data instead of void, enabling access to streaming event information.
* **New streaming event types** added with `OrderBuilderStreamEvent` and `Event` schemas for better streaming API integration.

## 2.0.0 - 2026-03-27
* The `postAgentOrderBuilderStreamV1` method in `DevClient` now returns a `JSONValue` response instead of `Void`, allowing access to response data from the order builder streaming endpoint.

## 2.1.0 - 2026-03-27
* ### Added
* **DocsClient** introduced with PDF generation capabilities for bills of lading and proof of delivery documents.
* **Off-chart reference ID management** added across Order, TaskGroup, LineItemGroup, and Statement models with new update methods on OrdersClient.
* **Enhanced search functionality** expanded to include off-chart reference IDs across orders and task groups.
* **Order draft creation and updates** now support off-chart reference ID assignment.
* **Order builder request/response types** added with validation details and shipping document template enumeration.

## 2.0.0 - 2026-03-25
* The `validateV1` method in `OrderDraftsClient` now returns detailed validation results with issue categories and descriptions instead of just a boolean. Existing code must be updated to handle the new `OrderDraftValidationResult` return type instead of `Bool`.

## 1.539.1 - 2026-03-24
* docs: update API documentation comments with authentication details
* Updated method documentation comments to include authentication requirements alongside existing authorization details. The changes clarify that API key authentication is required for accessing these session tracking endpoints.
* Key changes:
* Added "auth: api_key" specification to method documentation
* Updated comments across SessionsClient and SessionByDeviceClient
* Maintained existing authorization requirements (min_org_role=operator)
* 🌿 Generated with Fern

## 2.0.0 - 2026-03-24
* Enhanced API filtering and pagination capabilities with new optional parameters for payment origin filtering on statements, full-text search for rate sheets and drivers, and pagination support across notification groups, organization connections, and member listings. All existing method calls remain compatible.
* Enhanced search capabilities across shipping and tracking modules with optional search parameters on list methods and new typeahead endpoints for autocomplete functionality. Directory entries now support pagination and full-text search. Removed standalone search methods in favor of unified search parameters on list endpoints.
* List response field names standardized to "items" across multiple endpoints. Existing code accessing specific field names like `orderDraftsExpanded`, `ordersExpanded`, `rateSheets`, `sessions`, `statements`, or `taskGroupsExpanded` must be updated to use the new `items` field name.
* New pagination support for connections, organization members, and drivers list endpoints. Methods now accept page and pageSize parameters and return structured responses with items arrays and total counts. Enhanced filtering and sorting capabilities available for improved data management.
* **Breaking Changes:**
* Response structures have been standardized across multiple endpoints. List responses now use a generic "items" field instead of resource-specific array names (e.g., "ordersExpanded" is now "items"). The searchV1 methods for devices and sessions have been removed - use the enhanced list methods with search parameters instead.
**New Features:**
* Typeahead functionality for orders and task groups with dedicated endpoints returning string arrays
* Enhanced search capabilities with new search parameters across multiple list endpoints
* Pause window tracking for devices with detailed timestamp information
* SetToNone fields for order draft updates to explicitly clear field values
* Improved directory entry sorting with additional sort options
* New list response structures added for drivers, forwarder connections, notifications, organizations, and shipper connections, enabling paginated API responses with consistent items arrays and total count tracking. The SDK now includes OrgMemberSortByEnum for organization member sorting capabilities.

## 1.530.0 - 2026-03-23
* ### Added
* **SetToNone fields** added to update request structs, allowing explicit null value assignment to clear field values rather than leaving them unchanged across multiple client types.

## 1.527.0 - 2026-03-21
* ### Added
* **Order tracking** for billing statements and line item groups with new optional fields `isAdHoc`, `orderId`, and `orderShortId` on line item groups, plus `orderIds` and `orderShortIds` arrays on statements.
* **Order-based filtering** capabilities for querying statements and line item groups by order ID.
* **Ad-hoc line item group association** with task groups for improved order management.
* **expandedListV1 method** for retrieving comprehensive statement data with full line item group and task group details.

## 1.512.0 - 2026-03-20
* New device pause/unpause functionality available through `pauseV1()` and `unpauseV1()` methods on `DevicesClient`. Paused devices have their data points excluded from queries while preserving historical data. Enhanced credential information with additional metadata fields in the `Caller` struct.

## 2.0.0 - 2026-02-27
* feat: enhance session by device API with time-bucketed data and stationary clusters
* Updates session tracking endpoints to support time-based queries with bucketed data points
* and stationary cluster detection. Changes from limit-based to time-range-based queries for
* better temporal analysis and adds clustering capabilities for location data.
* Key changes:
* Replace limit parameter with startTimestamp and endTimestamp for precise time ranges
* Add optional bucketSeconds parameter for data aggregation control
* Introduce SessionByDeviceHistoryRes1 response type with dataPoints and stationaryClusters arrays
* Add StationaryCluster schema with centroid location, radius, and temporal boundaries
* Enhance SessionByDeviceDataPoint1 with receivedAtTimestamp field
* Update API documentation to reflect new time-based query capabilities
* 🌿 Generated with Fern

## 1.455.2 - 2026-02-26
* chore: update CLI version to 3.90.3
* Update the Fern CLI version from 3.88.4 to 3.90.3 in metadata configuration. This version bump may include improvements to code generation, bug fixes, or new CLI features that enhance the development workflow.
* Key changes:
* Update cliVersion from 3.88.4 to 3.90.3 in .fern/metadata.json
* Maintain existing generator configuration unchanged
* 🌿 Generated with Fern

## 1.455.1 - 2026-02-26
* chore: update CLI version to 3.90.3
* Updates the Fern CLI version from 3.88.3 to 3.90.3 in the metadata configuration. This change maintains compatibility with the latest CLI features and improvements while keeping all other generator settings unchanged.
* Key changes:
* Update cliVersion from 3.88.3 to 3.90.3 in metadata.json
* Maintain existing generator configuration and version
* Ensure compatibility with latest CLI tooling
* 🌿 Generated with Fern

## 1.449.3 - 2026-02-26
* SDK regeneration
* Unable to analyze changes with AI, incrementing PATCH version.

## 1.449.2 - 2026-02-25
* chore: update Fern CLI version
* Update the CLI version in metadata configuration to leverage latest tooling capabilities and improvements.
* Key changes:
* Update cliVersion from 3.47.1 to 3.88.3 in .fern/metadata.json
* Maintain existing generator configuration and settings
* Ensure compatibility with latest Fern CLI features
* 🌿 Generated with Fern

## 1.441.2 - 2026-02-25
* SDK regeneration
* Unable to analyze changes with AI, incrementing PATCH version.

## 1.441.1 - 2026-02-24
* SDK regeneration
* Unable to analyze changes with AI, incrementing PATCH version.

## 1.439.1 - 2026-02-24
* chore: update Fern CLI version
* Update the Fern CLI version from 3.47.1 to 3.85.2 in the metadata configuration file. This change ensures the project uses the latest CLI tooling with improved features and bug fixes.
* Key changes:
* Update cliVersion from 3.47.1 to 3.85.2 in .fern/metadata.json
* Maintain compatibility with existing generator configuration
* Keep generator name and version unchanged
* 🌿 Generated with Fern

## 1.438.0 - 2026-02-23
* feat: add session and cargo filtering to devices list API
* Enhance the devices list endpoint with two new boolean filter parameters that allow filtering devices based on their session and cargo status. These additions provide more granular control when querying devices.
* Key changes:
* Add `filterHasActiveSession` parameter to filter devices with/without active sessions
* Add `filterHasActiveCargo` parameter to filter devices with/without active cargo
* Update API documentation to include descriptions for the new filter parameters
* Update test cases to verify the new filtering functionality
* 🌿 Generated with Fern

## 1.436.0 - 2026-02-22
* feat: add filterArchived parameter to device list endpoint
* Add support for filtering devices by archived status in the tracking devices
* list endpoint. This new optional parameter allows clients to query devices
* based on whether they are currently archived or not.
* Key changes:
* Add filterArchived: Bool? parameter to DevicesClient.listV1() method
* Add corresponding query parameter mapping in request construction
* Update function documentation to describe the new filter parameter
* Add test coverage for the new parameter
* Update reference documentation with parameter details
* 🌿 Generated with Fern

## 1.433.0 - 2026-02-22
* feat: add terminationScheduledForTimestamp field and update session API
* This change adds support for specifying termination timestamps directly in session requests and updates the session creation/update API to be more flexible. The termination scheduling mechanism has been refactored to move from query parameters to request body fields.
* Key changes:
* Add terminationScheduledForTimestamp field to SessionClientCreate1 and SessionClientUpdate1 request models
* Add terminationScheduledForTimestampSetToNone field to SessionClientUpdate1 for nullable updates
* Replace terminationScheduledForTimestamp query parameter with noAutoTermination in createSessionV1
* Remove terminationScheduledForTimestamp query parameter from updateV1 method
* Reorder terminationScheduledForTimestamp field position in Session1 schema for consistency
* Update API documentation to reflect new termination scheduling behavior
* 🌿 Generated with Fern

## 1.431.1 - 2026-02-21
* chore: update CLI version and improve session creation documentation
* This commit updates the Fern CLI version from 3.47.1 to 3.76.0 and enhances the documentation for session creation functionality with more detailed clarifications about device ownership, organization permissions, and session ownership rules.
* Key changes:
* Update Fern CLI version from 3.47.1 to 3.76.0 in metadata.json
* Enhance session creation documentation to clarify device ownership requirements
* Add details about organization permissions and shared device access rules
* Clarify session ownership inheritance from device owner
* 🌿 Generated with Fern

## 1.421.1 - 2026-02-21
* SDK regeneration
* Unable to analyze changes with AI, incrementing PATCH version.

## 1.419.0 - 2026-02-15
* feat: add FlightAware alert support with new schema types
* Add comprehensive support for FlightAware alerts including new schema types and session tracking capabilities. This extends the API to handle alert payloads, flight information, and webhook responses while maintaining backward compatibility.
* Key changes:
* Add FlightAwareAlertPayload schema with alert metadata (description, summary, event codes)
* Add FlightAwareAlertFlight schema for flight-specific alert data
* Add FlightAwareWebhookResponse schema for webhook response handling
* Add faAlertIds field to Session1 schema for alert tracking
* Update wire tests to include alert ID validation
* 🌿 Generated with Fern

## 1.415.0 - 2026-02-13
* feat: add device search and typeahead capabilities
* Add comprehensive search functionality to the DevicesClient with two new methods for enhanced device discovery and filtering. The typeahead endpoint enables fast search suggestions while the full-text search provides detailed device results with pagination support.
* Key changes:
* Add typeaheadOffChrtOrderIdV1 method for autocomplete functionality on off_chrt_order_id field
* Add searchV1 method for full-text search across device properties using Atlas Search
* Create DeviceSearchRes schema to support paginated search results
* Update SessionsClient documentation to clarify search scope is sessions-only
* Add comprehensive test coverage for both new endpoints with mock responses
* 🌿 Generated with Fern

## 1.411.0 - 2026-02-12
* feat: enhance tracking devices API with filtering and pagination
* This change significantly improves the tracking devices API by replacing the simple list endpoint with a comprehensive device listing system that supports advanced filtering, sorting, and pagination capabilities.
* Key changes:
* Replace generic dictionary return type with structured OrgInfoResponse for organization info endpoint
* Add comprehensive filtering options to device list endpoint including MAC address, cargo ID, session ID, and timestamp range filters
* Implement sorting capabilities with DeviceSortByEnum for various timestamp fields
* Add pagination support with page and pageSize parameters
* Return structured DeviceListRes with device array and total count instead of plain array
* Add new tracking device line item types for better categorization
* Update all related test files to reflect the new structured API responses
* 🌿 Generated with Fern

## 2.0.0 - 2026-02-11
* feat: change task group methods to return arrays
* Updates the TaskGroupIdClient API to support multiple task groups per order.
* Previously, the forCourierOperatorsV1 and forCourierDriverV1 methods
* returned a single task group ID as a String. This change modifies both
* methods to return an array of task group IDs ([String]) to better align
* with the business requirement that orders can have multiple task groups.
* Key changes:
* Change return type from String to [String] for forCourierOperatorsV1
* Change return type from String to [String] for forCourierDriverV1
* Update documentation comments to reflect plural form and list return type
* Update corresponding test cases to expect array responses
* Update reference documentation to show new method signatures
* 🌿 Generated with Fern

## 1.406.1 - 2026-02-11
* docs: update method documentation for task groups and device management
* Updates API documentation across multiple endpoints to provide clearer descriptions and authorization details. Improves clarity around constraints and access patterns for task group operations and device management.
* Key changes:
* Add state constraints for task group driver removal operations
* Clarify device deletion process with Shiprec deregistration details
* Standardize authorization personas documentation format
* Simplify public endpoint descriptions for better readability
* Update tracking endpoint descriptions with more concise language
* 🌿 Generated with Fern

## 1.405.0 - 2026-02-10
* feat: add flight tracking and off-chart order support to sessions and devices
* This update extends device registration and session management capabilities by adding support for flight tracking and off-chart order management. The changes enable better tracking integration with external systems and improved data management capabilities.
* Key changes:
* Add offChrtOrderId field to device registration and update requests
* Add flight tracking fields (flightNumber, faFlightIds) to session creation and updates
* Add comprehensive session filtering by new fields and timestamps
* Add typeahead search for off-chart order IDs across sessions and devices
* Add full-text search across session metadata using Atlas Search
* Update API documentation and method signatures for enhanced filtering capabilities
* Add new response schemas for paginated session results
* 🌿 Generated with Fern

## 1.396.0 - 2026-02-08
* feat: add Firebase Cloud Messaging token support for users
* Introduces comprehensive Firebase Cloud Messaging token management functionality to enable push notification capabilities. This feature allows users to register, update, and manage FCM tokens with platform-specific tracking and automatic deduplication.
* Key changes:
* Add FirebaseCloudMessagingTokenClientCreate1 request model with token and platform fields
* Add FirebaseCloudMessagingTokenData1 schema with last used timestamp tracking
* Add PlatformEnum supporting Android, iOS, and web platforms
* Add firebaseCloudMessagingTokenData array field to UserPrivateData1 model
* Add upsertFirebaseCloudMessagingTokenV1 method to UsersClient for token management
* Add comprehensive test coverage for new FCM token functionality
* Update API documentation with usage examples and method descriptions
* 🌿 Generated with Fern

## 1.391.0 - 2026-02-06
* feat: add analytics client and expand user management capabilities
* Add comprehensive analytics functionality for order tracking and expand user management with private data handling. The analytics client provides order count analytics with time-based bucketing, while enhanced user endpoints support full CRUD operations for private user data. Additional improvements include agent workflow updates and expanded notification intent support.
* Key changes:
* Add AnalyticsClient with shipping order count analytics endpoints
* Add user private data management endpoints (create, read, update)
* Update agent endpoints from GET to POST with structured request/response
* Add support for notification intents ad hoc in order expansion
* Add new time-related schemas (TimeGranularity, TimezoneEnum, StartOfWeek)
* Remove deprecated durable workflow endpoint
* Add comprehensive test coverage for new functionality
* 🌿 Generated with Fern

## 2.0.0 - 2026-02-05
* feat: enhance file upload API to support multiple file types
* This change expands file upload capabilities from image-only to support various file types including PDFs and other documents. The API now provides better file metadata tracking and more accurate parameter naming.
* Key changes:
* Rename parameter from `image` to `file` across all upload endpoints
* Add `contentType` and `filename` fields to S3 object metadata schemas
* Update API documentation to reflect support for multiple file types
* Maintain backward compatibility with automatic blurhash generation for images
* 🌿 Generated with Fern

## 1.381.0 - 2026-02-04
* feat: add new webhook event and enhance notification system
* Add support for task artifact completed events and improve notification
* group functionality with opt-out status tracking. This update expands
* webhook capabilities and provides better user experience for managing
* notification preferences.
* Key changes:
* Add shipping.task.task_artifact_completed event to NotificationEventsForOrgsEnum
* Create new ShippingTaskTaskArtifactCompletedWebhookPayload struct for webhook handling
* Add taskGroupType field to ShippingTaskCompletedWebhookPayload for better task categorization
* Add isOptedOut computed field to NotificationGroupLimitedForDriver1 for user preference tracking
* Remove detailed validation logic comments from task action enums for cleaner code
* Update test cases to include new isOptedOut field
* 🌿 Generated with Fern

## 2.0.0 - 2026-02-03
* refactor: consolidate schema models and update webhook event types
* This is a comprehensive schema refactoring that simplifies the type system by consolidating separate input/output models and updating webhook event naming conventions for better consistency.
* Key changes:
* Merge Driver1Input and Driver1Output into unified Driver1 model
* Merge Task1Input and Task1Output into unified Task1 model
* Update webhook payloads to use IDs instead of full objects for better performance
* Rename S3-specific events to generic file events (s3_object_added → file_added)
* Simplify task event payloads by including essential fields directly
* Reorder struct properties for better logical grouping
* Update all API clients and tests to use consolidated types
* 🌿 Generated with Fern

## 1.363.1 - 2026-02-03
* SDK regeneration
* Unable to analyze changes with AI, incrementing PATCH version.

## 2.0.0 - 2026-01-28
* refactor: restructure notifications API and remove legacy preference clients
* This change significantly refactors the notifications module by removing complex preference management systems and replacing them with a simplified direct notification interface. The API now focuses on core notification functionality rather than managing notification preferences across different organization types.
* Key changes:
* Remove TaskArtifactNotificationsClient and all preference-based notification clients
* Simplify NotificationsClient to provide direct notification endpoints
* Add new NotificationReq and NotificationRes types for simplified email notifications
* Replace complex preference schemas with ChrtEmailRecipient enum for specific recipients
* Rename OrgInfoForConnections sub-clients from prefixed names to simple ShipperClient/CourierClient
* Remove notification preference-related request types and enums
* Update client property organization to use consolidated notifications client
* 🌿 Generated with Fern

## 1.359.1 - 2026-01-19
* chore: update Fern CLI version
* Update the Fern CLI version from 3.47.0 to 3.47.1 in the metadata configuration. This is a routine dependency update that ensures the SDK is built with the latest stable version of the Fern CLI toolchain.
* Key changes:
* Update cliVersion in .fern/metadata.json from 3.47.0 to 3.47.1
* Maintain compatibility with existing generator configuration
* No functional changes to the generated SDK code
* 🌿 Generated with Fern

## 1.357.0 - 2026-01-19
* feat: add default rate sheet support for off-chart shippers
* This change introduces default rate sheet functionality for off-chart shippers, allowing separate defaults for routed and on-demand service types. The implementation includes new optional properties in the shipper organization models and a new API endpoint for managing these defaults.
* Key changes:
* Added defaultRateSheetRouted and defaultRateSheetOnDemand optional properties to OffChrtShipperOrg models
* Introduced updateDefaultForOffChrtShipperV1 API endpoint for setting/clearing default rate sheets
* Added proper JSON encoding/decoding with snake_case field mapping
* Included comprehensive test coverage for new functionality
* Updated API documentation with usage examples
* 🌿 Generated with Fern

## 1.355.0 - 2026-01-19
* feat: add quote calculation endpoint for line item groups
* Add new quote endpoint that calculates line item group previews for task groups and payment vectors without persisting data. This enables cost estimation before committing to changes.
* Key changes:
* Add quoteV1 method to LineItemGroupsClient for calculating quotes
* Create new Quote schema with task group ID, rate sheet ID, and line items
* Update assignRateSheetV1 documentation to clarify hot-swap capability
* Add comprehensive test coverage for the new quote endpoint
* 🌿 Generated with Fern

## 1.353.0 - 2026-01-18
* feat: add organization private data endpoint and task group rate sheet assignment
* Add new capabilities for retrieving organization private data and managing task group rate sheets.
* Key changes:
* Add getOrgPrivateDataV1 method to retrieve private organization data with operator authorization
* Add assignRateSheetV1 method to assign rate sheets to task groups with automatic LineItemGroup sync
* Add OrgPrivateData1 schema with comprehensive organization data including Stripe and rate sheet configurations
* Include corresponding unit tests for both new endpoints
* 🌿 Generated with Fern

## 2.0.0 - 2026-01-17
* refactor: remove void status and related functionality from billing API
* This change removes the "void" status from statements and line item groups, streamlining the billing state management to focus on the core statuses: staged, open, paid, and uncollectible.
* Key changes:
* Remove void status from StatementStatusEnum1 and LineItemGroupStatusEnum1 enums
* Remove voided_at_timestamp and marked_voided_by_user_id fields from Statement1 schema
* Update listV1 method to remove filterVoidedAtTimestampGte/Lte parameters
* Rename cancelInvoiceV1 to voidInvoiceV1 with updated behavior and documentation
* Change syncInvoiceV1 return type from SyncInvoiceRes to Statement1
* Delete SyncInvoiceRes schema type
* Update tracking sharing settings method order and documentation
* Update method documentation to reflect Stripe Connect integration and revised authorization rules
* 🌿 Generated with Fern

## 1.344.1 - 2026-01-16
* chore: update Fern CLI version to 3.47.0
* This commit updates the Fern CLI version in the metadata configuration from 3.46.0 to 3.47.0. This is a routine maintenance update to keep the toolchain current with the latest Fern CLI release.
* Key changes:
* Update cliVersion from 3.46.0 to 3.47.0 in .fern/metadata.json
* Maintain existing generator configuration and versions
* No functional changes to the generated SDK
* 🌿 Generated with Fern

## 1.341.19 - 2026-01-16
* SDK regeneration
* Unable to analyze changes with AI, incrementing PATCH version.

## 1.341.18 - 2026-01-16
* chore: update Fern CLI version to 3.45.0
* Update the Fern CLI version from 3.44.0 to 3.45.0 in the metadata configuration. This version bump ensures the project uses the latest Fern CLI features and improvements.
* Key changes:
* Update cliVersion from 3.44.0 to 3.45.0 in .fern/metadata.json
* 🌿 Generated with Fern

## 1.341.17 - 2026-01-15
* chore: update Fern CLI version to 3.44.0
* Update the Fern CLI version from 3.43.0 to 3.44.0 in the metadata configuration. This version update likely includes improvements, bug fixes, or new features in the Fern CLI toolchain used for SDK generation.
* Key changes:
* Update cliVersion from 3.43.0 to 3.44.0 in .fern/metadata.json
* Maintain compatibility with existing generator configuration
* No changes to generator name or version
* 🌿 Generated with Fern

## 1.341.16 - 2026-01-15
* chore: update CLI version to 3.43.0
* Update the Fern CLI version from 3.42.4 to 3.43.0 in the metadata configuration. This change maintains compatibility with the latest CLI features and improvements while keeping the generator version unchanged.
* Key changes:
* Bump CLI version from 3.42.4 to 3.43.0 in metadata.json
* Maintain generator name and version compatibility
* Preserve existing generator configuration settings
* 🌿 Generated with Fern

## 1.341.15 - 2026-01-15
* chore: update Fern CLI version to 3.42.4
* Update the Fern CLI version from 3.42.3 to 3.42.4 in the project metadata configuration. This is a routine maintenance update to keep the tooling current with the latest Fern CLI release.
* Key changes:
* Update cliVersion from 3.42.3 to 3.42.4 in .fern/metadata.json
* Maintain consistency with latest Fern CLI tooling
* No functional changes to generated SDK code
* 🌿 Generated with Fern

## 1.341.14 - 2026-01-15
* chore: update CLI version to 3.42.3
* Upgraded the Fern CLI version from 3.42.2 to 3.42.3 in the metadata configuration. This update likely includes bug fixes and improvements to the code generation process.
* Key changes:
* Update cliVersion from 3.42.2 to 3.42.3 in metadata.json
* No breaking changes to public API
* Maintains compatibility with existing generator configurations
* 🌿 Generated with Fern

## 1.341.13 - 2026-01-15
* chore: bump CLI version to 3.42.2
* Updates the Fern CLI version from 3.42.0 to 3.42.2 in the metadata configuration. This is a routine maintenance update to keep the project aligned with the latest CLI release.
* Key changes:
* Update cliVersion from 3.42.0 to 3.42.2 in .fern/metadata.json
* 🌿 Generated with Fern

## 1.341.12 - 2026-01-14
* SDK regeneration
* Unable to analyze changes with AI, incrementing PATCH version.

## 1.341.11 - 2026-01-14
* SDK regeneration
* Unable to analyze changes with AI, incrementing PATCH version.

## 1.341.10 - 2026-01-14
* SDK regeneration
* Unable to analyze changes with AI, incrementing PATCH version.

## 1.341.9 - 2026-01-13
* SDK regeneration
* Unable to analyze changes with AI, incrementing PATCH version.

## 1.341.8 - 2026-01-13
* SDK regeneration
* Unable to analyze changes with AI, incrementing PATCH version.

## 1.341.7 - 2026-01-13
* SDK regeneration
* Unable to analyze changes with AI, incrementing PATCH version.

## 1.341.6 - 2026-01-13
* SDK regeneration
* Unable to analyze changes with AI, incrementing PATCH version.

## 1.341.5 - 2026-01-13
* SDK regeneration
* Unable to analyze changes with AI, incrementing PATCH version.

## 1.341.4 - 2026-01-13
* SDK regeneration
* Unable to analyze changes with AI, incrementing PATCH version.

## 1.341.3 - 2026-01-12
* SDK regeneration
* Unable to analyze changes with AI, incrementing PATCH version.

## 1.341.2 - 2026-01-12
* SDK regeneration
* Unable to analyze changes with AI, incrementing PATCH version.

## 1.341.1 - 2026-01-09
* SDK regeneration
* Unable to analyze changes with AI, incrementing PATCH version.

