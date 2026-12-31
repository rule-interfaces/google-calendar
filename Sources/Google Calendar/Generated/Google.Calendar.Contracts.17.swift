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

extension GoogleCalendarContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Colors: Colors.Interface, Sendable {
        public protocol Interface {
            func get(_ query: GoogleCalendarContracts.API.Colors.Request.GetQuery) async throws(Google.Calendar.Failure) -> Google.Calendar.Colors
        }
    }
}

extension GoogleCalendarContracts.API.Colors: HTTP.Interface {}

extension GoogleCalendarContracts.API.Colors.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "calendar/v3/colors"
        HTTP.Query.form(GoogleCalendarContracts.API.Colors.Request.GetQuery.self)
    }
}

extension GoogleCalendarContracts.API.Colors {
    public enum Request {}
}

extension GoogleCalendarContracts.API.Colors.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}
