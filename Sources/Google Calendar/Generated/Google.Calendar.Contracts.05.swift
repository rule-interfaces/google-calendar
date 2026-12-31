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
import JSON

extension GoogleCalendarContracts.API.Calendars.Events {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct QuickAdd: QuickAdd.Interface, Sendable {
        public protocol Interface {
            func create(calendarId: String, _ query: GoogleCalendarContracts.API.Calendars.Events.QuickAdd.Request.CreateQuery) async throws(Google.Calendar.Failure) -> Google.Calendar.Event
        }
    }
}

extension GoogleCalendarContracts.API.Calendars.Events.QuickAdd: HTTP.Interface {}

extension GoogleCalendarContracts.API.Calendars.Events.QuickAdd.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "calendar/v3/calendars"
        \.calendarId
        "events/quickAdd"
        HTTP.Query.form(GoogleCalendarContracts.API.Calendars.Events.QuickAdd.Request.CreateQuery.self)
    }
}

extension GoogleCalendarContracts.API.Calendars.Events.QuickAdd {
    public enum Request {}
}

extension GoogleCalendarContracts.API.Calendars.Events.QuickAdd.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var text: String
        @Named("sendNotifications")
        public var sendNotifications: Bool?
        @Named("sendUpdates")
        public var sendUpdates: GoogleCalendarContracts.API.Calendars.Events.QuickAdd.Request.CreateQuery.SendUpdates?
        public var fields: String?

        public init(text: String, sendNotifications: Bool? = nil, sendUpdates: GoogleCalendarContracts.API.Calendars.Events.QuickAdd.Request.CreateQuery.SendUpdates? = nil, fields: String? = nil) {
            self.text = text
            self.sendNotifications = sendNotifications
            self.sendUpdates = sendUpdates
            self.fields = fields
        }
    }
}

extension GoogleCalendarContracts.API.Calendars.Events.QuickAdd.Request.CreateQuery.SendUpdates {
    public var description: String { rawValue }
}

extension GoogleCalendarContracts.API.Calendars.Events.QuickAdd.Request.CreateQuery {
    public enum SendUpdates: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case all
        case externalOnly
        case none
    }
}
