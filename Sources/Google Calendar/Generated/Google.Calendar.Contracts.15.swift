public import Coder
import Coder_Macros
public import Google_Calendar_Types
public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GoogleCalendarContracts.API.Channels {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Stop: Stop.Interface, Sendable {
        public protocol Interface {
            func create(_ request: GoogleCalendarContracts.API.Channels.Stop.Request.Create) async throws(Google.Calendar.Failure)
        }
    }
}

extension GoogleCalendarContracts.API.Channels.Stop: HTTP.Interface {}

extension GoogleCalendarContracts.API.Channels.Stop.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "calendar/v3/channels/stop"
        HTTP.Body.json(GoogleCalendarContracts.API.Channels.Stop.Request.Create.self)
    }
}

extension GoogleCalendarContracts.API.Channels.Stop {
    public enum Request {}
}

extension GoogleCalendarContracts.API.Channels.Stop.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var address: String?
        public var expiration: Coder::Coder.Text<Int64>?
        public var id: String?
        public var kind: String?
        public var params: [String: String]?
        public var payload: Bool?
        @Named("resourceId")
        public var resourceId: String?
        @Named("resourceUri")
        public var resourceUri: String?
        public var token: String?
        public var type: String?

        public init(
            address: String? = nil,
            expiration: Coder::Coder.Text<Int64>? = nil,
            id: String? = nil,
            kind: String? = nil,
            params: [String: String]? = nil,
            payload: Bool? = nil,
            resourceId: String? = nil,
            resourceUri: String? = nil,
            token: String? = nil,
            type: String? = nil
        ) {
            self.address = address
            self.expiration = expiration
            self.id = id
            self.kind = kind
            self.params = params
            self.payload = payload
            self.resourceId = resourceId
            self.resourceUri = resourceUri
            self.token = token
            self.type = type
        }
    }
}
