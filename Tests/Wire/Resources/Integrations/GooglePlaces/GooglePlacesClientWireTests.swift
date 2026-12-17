import Foundation
import Testing
import Chrt

@Suite("GooglePlacesClient Wire Tests") struct GooglePlacesClientWireTests {
    @Test func autocompleteV11() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "suggestions": [
                    {
                      "google_place_id": "google_place_id",
                      "main_text": "main_text",
                      "secondary_text": "secondary_text",
                      "text": "text"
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
        let expectedResponse = GooglePlacesAutocompleteRes(
            suggestions: [
                GooglePlacesAutocompleteSuggestion(
                    googlePlaceId: "google_place_id",
                    mainText: "main_text",
                    secondaryText: Optional("secondary_text"),
                    text: "text"
                )
            ]
        )
        let response = try await client.integrations.googlePlaces.autocompleteV1(
            request: .init(
                query: "query",
                sessionToken: "session_token"
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func getPlaceDetailsV11() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "bbox": [
                    {
                      "key": "value"
                    }
                  ],
                  "geometry": {
                    "bbox": [
                      {
                        "key": "value"
                      }
                    ],
                    "geometries": [
                      {
                        "coordinates": [
                          []
                        ],
                        "type": "LineString"
                      }
                    ],
                    "type": "GeometryCollection"
                  },
                  "id": 1,
                  "properties": {
                    "address": "address",
                    "country_code": "country_code",
                    "name": "name",
                    "postal_code": "postal_code"
                  },
                  "type": "Feature"
                }
                """#.utf8
            )
        )
        let client = ChrtClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = LocationFeature(
            bbox: Optional([
                JSONValue.object(
                    [
                        "key": JSONValue.string("value")
                    ]
                )
            ]),
            geometry: Geometry.geometryCollection(
                .init(
                    bbox: Optional([
                        JSONValue.object(
                            [
                                "key": JSONValue.string("value")
                            ]
                        )
                    ]),
                    geometries: [
                        GeometriesItem.lineString(
                            .init(
                                coordinates: [
                                    CoordinatesItem.position2D(
                                        []
                                    )
                                ],
                                additionalProperties: [
                                    "type": JSONValue.string("LineString")
                                ]
                            )
                        )
                    ],
                    additionalProperties: [
                        "type": JSONValue.string("GeometryCollection")
                    ]
                )
            ),
            id: Optional(Id.int(
                1
            )),
            properties: Optional(LocationProperties(
                address: Optional("address"),
                countryCode: Optional("country_code"),
                name: Optional("name"),
                postalCode: Optional("postal_code")
            )),
            type: .feature
        )
        let response = try await client.integrations.googlePlaces.getPlaceDetailsV1(
            googlePlaceId: "google_place_id",
            sessionToken: "session_token",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func textSearchV11() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "places": [
                    {
                      "address": "address",
                      "google_place_id": "google_place_id",
                      "location": {
                        "geometry": {
                          "geometries": [
                            {
                              "coordinates": [
                                []
                              ],
                              "type": "LineString"
                            }
                          ],
                          "type": "GeometryCollection"
                        },
                        "type": "Feature"
                      },
                      "name": "name",
                      "place_types": [
                        "place_types"
                      ]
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
        let expectedResponse = GooglePlacesTextSearchRes(
            places: [
                GooglePlacesTextSearchResult(
                    address: "address",
                    googlePlaceId: "google_place_id",
                    location: LocationFeature(
                        geometry: Geometry.geometryCollection(
                            .init(
                                geometries: [
                                    GeometriesItem.lineString(
                                        .init(
                                            coordinates: [
                                                CoordinatesItem.position2D(
                                                    []
                                                )
                                            ],
                                            additionalProperties: [
                                                "type": JSONValue.string("LineString")
                                            ]
                                        )
                                    )
                                ],
                                additionalProperties: [
                                    "type": JSONValue.string("GeometryCollection")
                                ]
                            )
                        ),
                        type: .feature
                    ),
                    name: Optional("name"),
                    placeTypes: [
                        "place_types"
                    ]
                )
            ]
        )
        let response = try await client.integrations.googlePlaces.textSearchV1(
            request: .init(query: "query"),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }
}