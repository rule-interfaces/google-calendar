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
import JSON
import JSON_IETF_RFC_3339

extension GoogleCalendarContracts.API.Calendars.Events {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Instances: Instances.Interface, Sendable {
        public protocol Interface {
            func list(
                calendarId: String,
                eventId: String,
                _ query: GoogleCalendarContracts.API.Calendars.Events.Instances.Request.ListQuery
            ) async throws(Google.Calendar.Failure) -> Google.Calendar.Events
        }
    }
}

extension GoogleCalendarContracts.API.Calendars.Events.Instances: HTTP.Interface {}

extension GoogleCalendarContracts.API.Calendars.Events.Instances.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "calendar/v3/calendars"
        \.calendarId
        "events"
        \.eventId
        "instances"
        HTTP.Query.form(GoogleCalendarContracts.API.Calendars.Events.Instances.Request.ListQuery.self)
    }
}

extension GoogleCalendarContracts.API.Calendars.Events.Instances {
    public enum Request {}
}

extension GoogleCalendarContracts.API.Calendars.Events.Instances.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("alwaysIncludeEmail")
        public var alwaysIncludeEmail: Bool?
        @Named("maxAttendees")
        public var maxAttendees: Int32?
        @Named("maxResults")
        public var maxResults: Int32?
        @Named("originalStart")
        public var originalStart: String?
        @Named("pageToken")
        public var pageToken: String?
        @Named("showDeleted")
        public var showDeleted: Bool?
        @Named("timeMax")
        public var timeMax: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("timeMin")
        public var timeMin: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("timeZone")
        public var timeZone: String?
        public var fields: String?

        public init(
            alwaysIncludeEmail: Bool? = nil,
            maxAttendees: Int32? = nil,
            maxResults: Int32? = nil,
            originalStart: String? = nil,
            pageToken: String? = nil,
            showDeleted: Bool? = nil,
            timeMax: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            timeMin: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            timeZone: String? = nil,
            fields: String? = nil
        ) {
            self.alwaysIncludeEmail = alwaysIncludeEmail
            self.maxAttendees = maxAttendees
            self.maxResults = maxResults
            self.originalStart = originalStart
            self.pageToken = pageToken
            self.showDeleted = showDeleted
            self.timeMax = timeMax
            self.timeMin = timeMin
            self.timeZone = timeZone
            self.fields = fields
        }
    }
}
