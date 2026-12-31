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

extension GoogleCalendarContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct FreeBusy: FreeBusy.Interface, Sendable {
        public protocol Interface {
            func query(
                _ query: GoogleCalendarContracts.API.FreeBusy.Request.Query2,
                _ request: GoogleCalendarContracts.API.FreeBusy.Request.Query
            ) async throws(Google.Calendar.Failure) -> Google.Calendar.FreeBusyResponse
        }
    }
}

extension GoogleCalendarContracts.API.FreeBusy: HTTP.Interface {}

extension GoogleCalendarContracts.API.FreeBusy.Query: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "calendar/v3/freeBusy"
        HTTP.Query.form(GoogleCalendarContracts.API.FreeBusy.Request.Query2.self)
        HTTP.Body.json(GoogleCalendarContracts.API.FreeBusy.Request.Query.self)
    }
}

extension GoogleCalendarContracts.API.FreeBusy {
    public enum Request {}
}

extension GoogleCalendarContracts.API.FreeBusy.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Query2: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleCalendarContracts.API.FreeBusy.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Query: Hashable, Sendable, JSON.Coded {
        @Named("calendarExpansionMax")
        public var calendarExpansionMax: Int32?
        @Named("groupExpansionMax")
        public var groupExpansionMax: Int32?
        public var items: [Google.Calendar.FreeBusyRequestItem]?
        @Named("timeMax")
        public var timeMax: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("timeMin")
        public var timeMin: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("timeZone")
        public var timeZone: String?

        public init(
            calendarExpansionMax: Int32? = nil,
            groupExpansionMax: Int32? = nil,
            items: [Google.Calendar.FreeBusyRequestItem]? = nil,
            timeMax: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            timeMin: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            timeZone: String? = nil
        ) {
            self.calendarExpansionMax = calendarExpansionMax
            self.groupExpansionMax = groupExpansionMax
            self.items = items
            self.timeMax = timeMax
            self.timeMin = timeMin
            self.timeZone = timeZone
        }
    }
}
