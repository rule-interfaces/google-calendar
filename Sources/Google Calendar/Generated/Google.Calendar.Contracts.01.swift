public import Coder
import Coder_Macros
public import Form
public import Form_Macros
public import Google_Calendar_Types
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GoogleCalendarContracts.API.Calendars.Acl {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Watch: Watch.Interface, Sendable {
        public protocol Interface {
            func create(
                calendarId: String,
                _ query: GoogleCalendarContracts.API.Calendars.Acl.Watch.Request.CreateQuery,
                _ request: GoogleCalendarContracts.API.Calendars.Acl.Watch.Request.Create
            ) async throws(Google.Calendar.Failure) -> Google.Calendar.Channel
        }
    }
}

extension GoogleCalendarContracts.API.Calendars.Acl.Watch: HTTP.Interface {}

extension GoogleCalendarContracts.API.Calendars.Acl.Watch.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "calendar/v3/calendars"
        \.calendarId
        "acl/watch"
        HTTP.Query.form(GoogleCalendarContracts.API.Calendars.Acl.Watch.Request.CreateQuery.self)
        HTTP.Body.json(GoogleCalendarContracts.API.Calendars.Acl.Watch.Request.Create.self)
    }
}

extension GoogleCalendarContracts.API.Calendars.Acl.Watch {
    public enum Request {}
}

extension GoogleCalendarContracts.API.Calendars.Acl.Watch.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("maxResults")
        public var maxResults: Int32?
        @Named("pageToken")
        public var pageToken: String?
        @Named("showDeleted")
        public var showDeleted: Bool?
        @Named("syncToken")
        public var syncToken: String?
        public var fields: String?

        public init(maxResults: Int32? = nil, pageToken: String? = nil, showDeleted: Bool? = nil, syncToken: String? = nil, fields: String? = nil) {
            self.maxResults = maxResults
            self.pageToken = pageToken
            self.showDeleted = showDeleted
            self.syncToken = syncToken
            self.fields = fields
        }
    }
}

extension GoogleCalendarContracts.API.Calendars.Acl.Watch.Request {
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
