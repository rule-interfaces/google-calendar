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

extension GoogleCalendarContracts.API.Users.Me.CalendarList {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Watch: Watch.Interface, Sendable {
        public protocol Interface {
            func create(
                _ query: GoogleCalendarContracts.API.Users.Me.CalendarList.Watch.Request.CreateQuery,
                _ request: GoogleCalendarContracts.API.Users.Me.CalendarList.Watch.Request.Create
            ) async throws(Google.Calendar.Failure) -> Google.Calendar.Channel
        }
    }
}

extension GoogleCalendarContracts.API.Users.Me.CalendarList.Watch: HTTP.Interface {}

extension GoogleCalendarContracts.API.Users.Me.CalendarList.Watch.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "calendar/v3/users/me/calendarList/watch"
        HTTP.Query.form(GoogleCalendarContracts.API.Users.Me.CalendarList.Watch.Request.CreateQuery.self)
        HTTP.Body.json(GoogleCalendarContracts.API.Users.Me.CalendarList.Watch.Request.Create.self)
    }
}

extension GoogleCalendarContracts.API.Users.Me.CalendarList.Watch {
    public enum Request {}
}

extension GoogleCalendarContracts.API.Users.Me.CalendarList.Watch.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("maxResults")
        public var maxResults: Int32?
        @Named("minAccessRole")
        public var minAccessRole: GoogleCalendarContracts.API.Users.Me.CalendarList.Watch.Request.CreateQuery.MinAccessRole?
        @Named("pageToken")
        public var pageToken: String?
        @Named("showDeleted")
        public var showDeleted: Bool?
        @Named("showHidden")
        public var showHidden: Bool?
        @Named("showOwnOrganizationOnly")
        public var showOwnOrganizationOnly: Bool?
        @Named("syncToken")
        public var syncToken: String?
        public var fields: String?

        public init(
            maxResults: Int32? = nil,
            minAccessRole: GoogleCalendarContracts.API.Users.Me.CalendarList.Watch.Request.CreateQuery.MinAccessRole? = nil,
            pageToken: String? = nil,
            showDeleted: Bool? = nil,
            showHidden: Bool? = nil,
            showOwnOrganizationOnly: Bool? = nil,
            syncToken: String? = nil,
            fields: String? = nil
        ) {
            self.maxResults = maxResults
            self.minAccessRole = minAccessRole
            self.pageToken = pageToken
            self.showDeleted = showDeleted
            self.showHidden = showHidden
            self.showOwnOrganizationOnly = showOwnOrganizationOnly
            self.syncToken = syncToken
            self.fields = fields
        }
    }
}

extension GoogleCalendarContracts.API.Users.Me.CalendarList.Watch.Request {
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

extension GoogleCalendarContracts.API.Users.Me.CalendarList.Watch.Request.CreateQuery.MinAccessRole {
    public var description: String { rawValue }
}

extension GoogleCalendarContracts.API.Users.Me.CalendarList.Watch.Request.CreateQuery {
    public enum MinAccessRole: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case freeBusyReader
        case owner
        case reader
        case writer
        case writerWithoutPrivateAccess
    }
}
