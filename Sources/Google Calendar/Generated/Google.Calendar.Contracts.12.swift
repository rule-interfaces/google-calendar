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

extension GoogleCalendarContracts.API.Users.Me {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Settings: Settings.Interface, Sendable {
        public protocol Interface {
            var watch: GoogleCalendarContracts.API.Users.Me.Settings.Watch { get }
            func get(setting: String) async throws(Google.Calendar.Failure) -> Google.Calendar.Setting
            func list(_ query: GoogleCalendarContracts.API.Users.Me.Settings.Request.ListQuery) async throws(Google.Calendar.Failure) -> Google.Calendar.Settings
        }
    }
}

extension GoogleCalendarContracts.API.Users.Me.Settings: HTTP.Interface {}

extension GoogleCalendarContracts.API.Users.Me.Settings.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "calendar/v3/users/me/settings"
        \.setting
    }
}

extension GoogleCalendarContracts.API.Users.Me.Settings.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "calendar/v3/users/me/settings"
        HTTP.Query.form(GoogleCalendarContracts.API.Users.Me.Settings.Request.ListQuery.self)
    }
}

extension GoogleCalendarContracts.API.Users.Me.Settings {
    public enum Request {}
}

extension GoogleCalendarContracts.API.Users.Me.Settings.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("maxResults")
        public var maxResults: Int32?
        @Named("pageToken")
        public var pageToken: String?
        @Named("syncToken")
        public var syncToken: String?

        public init(maxResults: Int32? = nil, pageToken: String? = nil, syncToken: String? = nil) {
            self.maxResults = maxResults
            self.pageToken = pageToken
            self.syncToken = syncToken
        }
    }
}
