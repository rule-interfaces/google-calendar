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

extension GoogleCalendarContracts.API.Calendars {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Acl: Acl.Interface, Sendable {
        public protocol Interface {
            var watch: GoogleCalendarContracts.API.Calendars.Acl.Watch { get }
            func get(calendarId: String, ruleId: String, _ query: GoogleCalendarContracts.API.Calendars.Acl.Request.GetQuery) async throws(Google.Calendar.Failure) -> Google.Calendar.AclRule
            func replace(
                calendarId: String,
                ruleId: String,
                _ query: GoogleCalendarContracts.API.Calendars.Acl.Request.ReplaceQuery,
                _ request: GoogleCalendarContracts.API.Calendars.Acl.Request.Replace
            ) async throws(Google.Calendar.Failure) -> Google.Calendar.AclRule
            func update(
                calendarId: String,
                ruleId: String,
                _ query: GoogleCalendarContracts.API.Calendars.Acl.Request.UpdateQuery,
                _ request: GoogleCalendarContracts.API.Calendars.Acl.Request.Update
            ) async throws(Google.Calendar.Failure) -> Google.Calendar.AclRule
            func delete(calendarId: String, ruleId: String) async throws(Google.Calendar.Failure)
            func list(calendarId: String, _ query: GoogleCalendarContracts.API.Calendars.Acl.Request.ListQuery) async throws(Google.Calendar.Failure) -> Google.Calendar.Acl
            func create(
                calendarId: String,
                _ query: GoogleCalendarContracts.API.Calendars.Acl.Request.CreateQuery,
                _ request: GoogleCalendarContracts.API.Calendars.Acl.Request.Create
            ) async throws(Google.Calendar.Failure) -> Google.Calendar.AclRule
        }
    }
}

extension GoogleCalendarContracts.API.Calendars.Acl: HTTP.Interface {}

extension GoogleCalendarContracts.API.Calendars.Acl.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "calendar/v3/calendars"
        \.calendarId
        "acl"
        \.ruleId
        HTTP.Query.form(GoogleCalendarContracts.API.Calendars.Acl.Request.GetQuery.self)
    }
}

extension GoogleCalendarContracts.API.Calendars.Acl.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "calendar/v3/calendars"
        \.calendarId
        "acl"
        \.ruleId
        HTTP.Query.form(GoogleCalendarContracts.API.Calendars.Acl.Request.ReplaceQuery.self)
        HTTP.Body.json(GoogleCalendarContracts.API.Calendars.Acl.Request.Replace.self)
    }
}

extension GoogleCalendarContracts.API.Calendars.Acl.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "calendar/v3/calendars"
        \.calendarId
        "acl"
        \.ruleId
        HTTP.Query.form(GoogleCalendarContracts.API.Calendars.Acl.Request.UpdateQuery.self)
        HTTP.Body.json(GoogleCalendarContracts.API.Calendars.Acl.Request.Update.self)
    }
}

extension GoogleCalendarContracts.API.Calendars.Acl.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "calendar/v3/calendars"
        \.calendarId
        "acl"
        \.ruleId
    }
}

extension GoogleCalendarContracts.API.Calendars.Acl.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "calendar/v3/calendars"
        \.calendarId
        "acl"
        HTTP.Query.form(GoogleCalendarContracts.API.Calendars.Acl.Request.ListQuery.self)
    }
}

extension GoogleCalendarContracts.API.Calendars.Acl.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "calendar/v3/calendars"
        \.calendarId
        "acl"
        HTTP.Query.form(GoogleCalendarContracts.API.Calendars.Acl.Request.CreateQuery.self)
        HTTP.Body.json(GoogleCalendarContracts.API.Calendars.Acl.Request.Create.self)
    }
}

extension GoogleCalendarContracts.API.Calendars.Acl {
    public enum Request {}
}

extension GoogleCalendarContracts.API.Calendars.Acl.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleCalendarContracts.API.Calendars.Acl.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form.Coded {
        @Named("sendNotifications")
        public var sendNotifications: Bool?
        public var fields: String?

        public init(sendNotifications: Bool? = nil, fields: String? = nil) {
            self.sendNotifications = sendNotifications
            self.fields = fields
        }
    }
}

extension GoogleCalendarContracts.API.Calendars.Acl.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var etag: String?
        public var id: String?
        public var kind: String?
        public var role: String?
        public var scope: GoogleCalendarContracts.API.Calendars.Acl.Request.Replace.Scope?

        public init(etag: String? = nil, id: String? = nil, kind: String? = nil, role: String? = nil, scope: GoogleCalendarContracts.API.Calendars.Acl.Request.Replace.Scope? = nil) {
            self.etag = etag
            self.id = id
            self.kind = kind
            self.role = role
            self.scope = scope
        }
    }
}

extension GoogleCalendarContracts.API.Calendars.Acl.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        @Named("sendNotifications")
        public var sendNotifications: Bool?
        public var fields: String?

        public init(sendNotifications: Bool? = nil, fields: String? = nil) {
            self.sendNotifications = sendNotifications
            self.fields = fields
        }
    }
}

extension GoogleCalendarContracts.API.Calendars.Acl.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var etag: String?
        public var id: String?
        public var kind: String?
        public var role: String?
        public var scope: GoogleCalendarContracts.API.Calendars.Acl.Request.Update.Scope?

        public init(etag: String? = nil, id: String? = nil, kind: String? = nil, role: String? = nil, scope: GoogleCalendarContracts.API.Calendars.Acl.Request.Update.Scope? = nil) {
            self.etag = etag
            self.id = id
            self.kind = kind
            self.role = role
            self.scope = scope
        }
    }
}

extension GoogleCalendarContracts.API.Calendars.Acl.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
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

extension GoogleCalendarContracts.API.Calendars.Acl.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("sendNotifications")
        public var sendNotifications: Bool?
        public var fields: String?

        public init(sendNotifications: Bool? = nil, fields: String? = nil) {
            self.sendNotifications = sendNotifications
            self.fields = fields
        }
    }
}

extension GoogleCalendarContracts.API.Calendars.Acl.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var etag: String?
        public var id: String?
        public var kind: String?
        public var role: String?
        public var scope: GoogleCalendarContracts.API.Calendars.Acl.Request.Create.Scope?

        public init(etag: String? = nil, id: String? = nil, kind: String? = nil, role: String? = nil, scope: GoogleCalendarContracts.API.Calendars.Acl.Request.Create.Scope? = nil) {
            self.etag = etag
            self.id = id
            self.kind = kind
            self.role = role
            self.scope = scope
        }
    }
}

extension GoogleCalendarContracts.API.Calendars.Acl.Request.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Scope: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var value: String?

        public init(type: String? = nil, value: String? = nil) {
            self.type = type
            self.value = value
        }
    }
}

extension GoogleCalendarContracts.API.Calendars.Acl.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Scope: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var value: String?

        public init(type: String? = nil, value: String? = nil) {
            self.type = type
            self.value = value
        }
    }
}

extension GoogleCalendarContracts.API.Calendars.Acl.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Scope: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var value: String?

        public init(type: String? = nil, value: String? = nil) {
            self.type = type
            self.value = value
        }
    }
}
