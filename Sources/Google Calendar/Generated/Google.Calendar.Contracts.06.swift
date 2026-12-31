public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import Google_Calendar_Types
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension GoogleCalendarContracts.API.Calendars.Events {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Watch: Watch.Interface, Sendable {
        public protocol Interface {
            func create(
                calendarId: String,
                _ query: GoogleCalendarContracts.API.Calendars.Events.Watch.Request.CreateQuery,
                _ request: GoogleCalendarContracts.API.Calendars.Events.Watch.Request.Create
            ) async throws(Google.Calendar.Failure) -> Google.Calendar.Channel
        }
    }
}

extension GoogleCalendarContracts.API.Calendars.Events.Watch: HTTP.Interface {}

extension GoogleCalendarContracts.API.Calendars.Events.Watch.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "calendar/v3/calendars"
        \.calendarId
        "events/watch"
        HTTP.Query.form(GoogleCalendarContracts.API.Calendars.Events.Watch.Request.CreateQuery.self)
        HTTP.Body.json(GoogleCalendarContracts.API.Calendars.Events.Watch.Request.Create.self)
    }
}

extension GoogleCalendarContracts.API.Calendars.Events.Watch {
    public enum Request {}
}

extension GoogleCalendarContracts.API.Calendars.Events.Watch.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("alwaysIncludeEmail")
        public var alwaysIncludeEmail: Bool?
        @Named("eventTypes")
        public var eventTypes: [GoogleCalendarContracts.API.Calendars.Events.Watch.Request.CreateQuery.EventTypes]?
        @Named("iCalUID")
        public var iCalUid: String?
        @Named("maxAttendees")
        public var maxAttendees: Int32?
        @Named("maxResults")
        public var maxResults: Int32?
        @Named("orderBy")
        public var orderBy: GoogleCalendarContracts.API.Calendars.Events.Watch.Request.CreateQuery.OrderBy?
        @Named("pageToken")
        public var pageToken: String?
        @Named("privateExtendedProperty")
        public var privateExtendedProperty: [String]?
        public var q: String?
        @Named("sharedExtendedProperty")
        public var sharedExtendedProperty: [String]?
        @Named("showDeleted")
        public var showDeleted: Bool?
        @Named("showHiddenInvitations")
        public var showHiddenInvitations: Bool?
        @Named("singleEvents")
        public var singleEvents: Bool?
        @Named("syncToken")
        public var syncToken: String?
        @Named("timeMax")
        public var timeMax: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("timeMin")
        public var timeMin: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("timeZone")
        public var timeZone: String?
        @Named("updatedMin")
        public var updatedMin: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var fields: String?

        public init(
            alwaysIncludeEmail: Bool? = nil,
            eventTypes: [GoogleCalendarContracts.API.Calendars.Events.Watch.Request.CreateQuery.EventTypes]? = nil,
            iCalUid: String? = nil,
            maxAttendees: Int32? = nil,
            maxResults: Int32? = nil,
            orderBy: GoogleCalendarContracts.API.Calendars.Events.Watch.Request.CreateQuery.OrderBy? = nil,
            pageToken: String? = nil,
            privateExtendedProperty: [String]? = nil,
            q: String? = nil,
            sharedExtendedProperty: [String]? = nil,
            showDeleted: Bool? = nil,
            showHiddenInvitations: Bool? = nil,
            singleEvents: Bool? = nil,
            syncToken: String? = nil,
            timeMax: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            timeMin: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            timeZone: String? = nil,
            updatedMin: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            fields: String? = nil
        ) {
            self.alwaysIncludeEmail = alwaysIncludeEmail
            self.eventTypes = eventTypes
            self.iCalUid = iCalUid
            self.maxAttendees = maxAttendees
            self.maxResults = maxResults
            self.orderBy = orderBy
            self.pageToken = pageToken
            self.privateExtendedProperty = privateExtendedProperty
            self.q = q
            self.sharedExtendedProperty = sharedExtendedProperty
            self.showDeleted = showDeleted
            self.showHiddenInvitations = showHiddenInvitations
            self.singleEvents = singleEvents
            self.syncToken = syncToken
            self.timeMax = timeMax
            self.timeMin = timeMin
            self.timeZone = timeZone
            self.updatedMin = updatedMin
            self.fields = fields
        }
    }
}

extension GoogleCalendarContracts.API.Calendars.Events.Watch.Request {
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

extension GoogleCalendarContracts.API.Calendars.Events.Watch.Request.CreateQuery.EventTypes {
    public var description: String { rawValue }
}

extension GoogleCalendarContracts.API.Calendars.Events.Watch.Request.CreateQuery.OrderBy {
    public var description: String { rawValue }
}

extension GoogleCalendarContracts.API.Calendars.Events.Watch.Request.CreateQuery {
    public enum EventTypes: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case birthday
        case `default`
        case focusTime
        case fromGmail
        case outOfOffice
        case workingLocation
    }
}

extension GoogleCalendarContracts.API.Calendars.Events.Watch.Request.CreateQuery {
    public enum OrderBy: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case startTime
        case updated
    }
}
