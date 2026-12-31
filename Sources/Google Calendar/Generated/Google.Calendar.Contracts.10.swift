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

extension GoogleCalendarContracts.API.Users.Me {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CalendarList: CalendarList.Interface, Sendable {
        public protocol Interface {
            var watch: GoogleCalendarContracts.API.Users.Me.CalendarList.Watch { get }
            func get(calendarId: String, _ query: GoogleCalendarContracts.API.Users.Me.CalendarList.Request.GetQuery) async throws(Google.Calendar.Failure) -> Google.Calendar.CalendarListEntry
            func replace(
                calendarId: String,
                _ query: GoogleCalendarContracts.API.Users.Me.CalendarList.Request.ReplaceQuery,
                _ request: GoogleCalendarContracts.API.Users.Me.CalendarList.Request.Replace
            ) async throws(Google.Calendar.Failure) -> Google.Calendar.CalendarListEntry
            func update(
                calendarId: String,
                _ query: GoogleCalendarContracts.API.Users.Me.CalendarList.Request.UpdateQuery,
                _ request: GoogleCalendarContracts.API.Users.Me.CalendarList.Request.Update
            ) async throws(Google.Calendar.Failure) -> Google.Calendar.CalendarListEntry
            func delete(calendarId: String) async throws(Google.Calendar.Failure)
            func list(_ query: GoogleCalendarContracts.API.Users.Me.CalendarList.Request.ListQuery) async throws(Google.Calendar.Failure) -> Google.Calendar.CalendarList
            func create(
                _ query: GoogleCalendarContracts.API.Users.Me.CalendarList.Request.CreateQuery,
                _ request: GoogleCalendarContracts.API.Users.Me.CalendarList.Request.Create
            ) async throws(Google.Calendar.Failure) -> Google.Calendar.CalendarListEntry
        }
    }
}

extension GoogleCalendarContracts.API.Users.Me.CalendarList: HTTP.Interface {}

extension GoogleCalendarContracts.API.Users.Me.CalendarList.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "calendar/v3/users/me/calendarList"
        \.calendarId
        HTTP.Query.form(GoogleCalendarContracts.API.Users.Me.CalendarList.Request.GetQuery.self)
    }
}

extension GoogleCalendarContracts.API.Users.Me.CalendarList.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "calendar/v3/users/me/calendarList"
        \.calendarId
        HTTP.Query.form(GoogleCalendarContracts.API.Users.Me.CalendarList.Request.ReplaceQuery.self)
        HTTP.Body.json(GoogleCalendarContracts.API.Users.Me.CalendarList.Request.Replace.self)
    }
}

extension GoogleCalendarContracts.API.Users.Me.CalendarList.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "calendar/v3/users/me/calendarList"
        \.calendarId
        HTTP.Query.form(GoogleCalendarContracts.API.Users.Me.CalendarList.Request.UpdateQuery.self)
        HTTP.Body.json(GoogleCalendarContracts.API.Users.Me.CalendarList.Request.Update.self)
    }
}

extension GoogleCalendarContracts.API.Users.Me.CalendarList.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "calendar/v3/users/me/calendarList"
        \.calendarId
    }
}

extension GoogleCalendarContracts.API.Users.Me.CalendarList.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "calendar/v3/users/me/calendarList"
        HTTP.Query.form(GoogleCalendarContracts.API.Users.Me.CalendarList.Request.ListQuery.self)
    }
}

extension GoogleCalendarContracts.API.Users.Me.CalendarList.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "calendar/v3/users/me/calendarList"
        HTTP.Query.form(GoogleCalendarContracts.API.Users.Me.CalendarList.Request.CreateQuery.self)
        HTTP.Body.json(GoogleCalendarContracts.API.Users.Me.CalendarList.Request.Create.self)
    }
}

extension GoogleCalendarContracts.API.Users.Me.CalendarList {
    public enum Request {}
}

extension GoogleCalendarContracts.API.Users.Me.CalendarList.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleCalendarContracts.API.Users.Me.CalendarList.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form.Coded {
        @Named("colorRgbFormat")
        public var colorRgbFormat: Bool?
        public var fields: String?

        public init(colorRgbFormat: Bool? = nil, fields: String? = nil) {
            self.colorRgbFormat = colorRgbFormat
            self.fields = fields
        }
    }
}

extension GoogleCalendarContracts.API.Users.Me.CalendarList.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        @Named("accessRole")
        public var accessRole: String?
        @Named("autoAcceptInvitations")
        public var autoAcceptInvitations: Bool?
        @Named("backgroundColor")
        public var backgroundColor: String?
        @Named("colorId")
        public var colorId: String?
        @Named("conferenceProperties")
        public var conferenceProperties: Google.Calendar.ConferenceProperties?
        @Named("dataOwner")
        public var dataOwner: String?
        @Named("defaultReminders")
        public var defaultReminders: [Google.Calendar.EventReminder]?
        public var deleted: Bool?
        public var description: String?
        public var etag: String?
        @Named("foregroundColor")
        public var foregroundColor: String?
        public var hidden: Bool?
        public var id: String?
        public var kind: String?
        public var location: String?
        @Named("notificationSettings")
        public var notificationSettings: GoogleCalendarContracts.API.Users.Me.CalendarList.Request.Replace.NotificationSettings?
        public var primary: Bool?
        public var selected: Bool?
        public var summary: String?
        @Named("summaryOverride")
        public var summaryOverride: String?
        @Named("timeZone")
        public var timeZone: String?

        public init(
            accessRole: String? = nil,
            autoAcceptInvitations: Bool? = nil,
            backgroundColor: String? = nil,
            colorId: String? = nil,
            conferenceProperties: Google.Calendar.ConferenceProperties? = nil,
            dataOwner: String? = nil,
            defaultReminders: [Google.Calendar.EventReminder]? = nil,
            deleted: Bool? = nil,
            description: String? = nil,
            etag: String? = nil,
            foregroundColor: String? = nil,
            hidden: Bool? = nil,
            id: String? = nil,
            kind: String? = nil,
            location: String? = nil,
            notificationSettings: GoogleCalendarContracts.API.Users.Me.CalendarList.Request.Replace.NotificationSettings? = nil,
            primary: Bool? = nil,
            selected: Bool? = nil,
            summary: String? = nil,
            summaryOverride: String? = nil,
            timeZone: String? = nil
        ) {
            self.accessRole = accessRole
            self.autoAcceptInvitations = autoAcceptInvitations
            self.backgroundColor = backgroundColor
            self.colorId = colorId
            self.conferenceProperties = conferenceProperties
            self.dataOwner = dataOwner
            self.defaultReminders = defaultReminders
            self.deleted = deleted
            self.description = description
            self.etag = etag
            self.foregroundColor = foregroundColor
            self.hidden = hidden
            self.id = id
            self.kind = kind
            self.location = location
            self.notificationSettings = notificationSettings
            self.primary = primary
            self.selected = selected
            self.summary = summary
            self.summaryOverride = summaryOverride
            self.timeZone = timeZone
        }
    }
}

extension GoogleCalendarContracts.API.Users.Me.CalendarList.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        @Named("colorRgbFormat")
        public var colorRgbFormat: Bool?
        public var fields: String?

        public init(colorRgbFormat: Bool? = nil, fields: String? = nil) {
            self.colorRgbFormat = colorRgbFormat
            self.fields = fields
        }
    }
}

extension GoogleCalendarContracts.API.Users.Me.CalendarList.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("accessRole")
        public var accessRole: String?
        @Named("autoAcceptInvitations")
        public var autoAcceptInvitations: Bool?
        @Named("backgroundColor")
        public var backgroundColor: String?
        @Named("colorId")
        public var colorId: String?
        @Named("conferenceProperties")
        public var conferenceProperties: Google.Calendar.ConferenceProperties?
        @Named("dataOwner")
        public var dataOwner: String?
        @Named("defaultReminders")
        public var defaultReminders: [Google.Calendar.EventReminder]?
        public var deleted: Bool?
        public var description: String?
        public var etag: String?
        @Named("foregroundColor")
        public var foregroundColor: String?
        public var hidden: Bool?
        public var id: String?
        public var kind: String?
        public var location: String?
        @Named("notificationSettings")
        public var notificationSettings: GoogleCalendarContracts.API.Users.Me.CalendarList.Request.Update.NotificationSettings?
        public var primary: Bool?
        public var selected: Bool?
        public var summary: String?
        @Named("summaryOverride")
        public var summaryOverride: String?
        @Named("timeZone")
        public var timeZone: String?

        public init(
            accessRole: String? = nil,
            autoAcceptInvitations: Bool? = nil,
            backgroundColor: String? = nil,
            colorId: String? = nil,
            conferenceProperties: Google.Calendar.ConferenceProperties? = nil,
            dataOwner: String? = nil,
            defaultReminders: [Google.Calendar.EventReminder]? = nil,
            deleted: Bool? = nil,
            description: String? = nil,
            etag: String? = nil,
            foregroundColor: String? = nil,
            hidden: Bool? = nil,
            id: String? = nil,
            kind: String? = nil,
            location: String? = nil,
            notificationSettings: GoogleCalendarContracts.API.Users.Me.CalendarList.Request.Update.NotificationSettings? = nil,
            primary: Bool? = nil,
            selected: Bool? = nil,
            summary: String? = nil,
            summaryOverride: String? = nil,
            timeZone: String? = nil
        ) {
            self.accessRole = accessRole
            self.autoAcceptInvitations = autoAcceptInvitations
            self.backgroundColor = backgroundColor
            self.colorId = colorId
            self.conferenceProperties = conferenceProperties
            self.dataOwner = dataOwner
            self.defaultReminders = defaultReminders
            self.deleted = deleted
            self.description = description
            self.etag = etag
            self.foregroundColor = foregroundColor
            self.hidden = hidden
            self.id = id
            self.kind = kind
            self.location = location
            self.notificationSettings = notificationSettings
            self.primary = primary
            self.selected = selected
            self.summary = summary
            self.summaryOverride = summaryOverride
            self.timeZone = timeZone
        }
    }
}

extension GoogleCalendarContracts.API.Users.Me.CalendarList.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("maxResults")
        public var maxResults: Int32?
        @Named("minAccessRole")
        public var minAccessRole: GoogleCalendarContracts.API.Users.Me.CalendarList.Request.ListQuery.MinAccessRole?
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
            minAccessRole: GoogleCalendarContracts.API.Users.Me.CalendarList.Request.ListQuery.MinAccessRole? = nil,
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

extension GoogleCalendarContracts.API.Users.Me.CalendarList.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("colorRgbFormat")
        public var colorRgbFormat: Bool?
        public var fields: String?

        public init(colorRgbFormat: Bool? = nil, fields: String? = nil) {
            self.colorRgbFormat = colorRgbFormat
            self.fields = fields
        }
    }
}

extension GoogleCalendarContracts.API.Users.Me.CalendarList.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("accessRole")
        public var accessRole: String?
        @Named("autoAcceptInvitations")
        public var autoAcceptInvitations: Bool?
        @Named("backgroundColor")
        public var backgroundColor: String?
        @Named("colorId")
        public var colorId: String?
        @Named("conferenceProperties")
        public var conferenceProperties: Google.Calendar.ConferenceProperties?
        @Named("dataOwner")
        public var dataOwner: String?
        @Named("defaultReminders")
        public var defaultReminders: [Google.Calendar.EventReminder]?
        public var deleted: Bool?
        public var description: String?
        public var etag: String?
        @Named("foregroundColor")
        public var foregroundColor: String?
        public var hidden: Bool?
        public var id: String?
        public var kind: String?
        public var location: String?
        @Named("notificationSettings")
        public var notificationSettings: GoogleCalendarContracts.API.Users.Me.CalendarList.Request.Create.NotificationSettings?
        public var primary: Bool?
        public var selected: Bool?
        public var summary: String?
        @Named("summaryOverride")
        public var summaryOverride: String?
        @Named("timeZone")
        public var timeZone: String?

        public init(
            accessRole: String? = nil,
            autoAcceptInvitations: Bool? = nil,
            backgroundColor: String? = nil,
            colorId: String? = nil,
            conferenceProperties: Google.Calendar.ConferenceProperties? = nil,
            dataOwner: String? = nil,
            defaultReminders: [Google.Calendar.EventReminder]? = nil,
            deleted: Bool? = nil,
            description: String? = nil,
            etag: String? = nil,
            foregroundColor: String? = nil,
            hidden: Bool? = nil,
            id: String? = nil,
            kind: String? = nil,
            location: String? = nil,
            notificationSettings: GoogleCalendarContracts.API.Users.Me.CalendarList.Request.Create.NotificationSettings? = nil,
            primary: Bool? = nil,
            selected: Bool? = nil,
            summary: String? = nil,
            summaryOverride: String? = nil,
            timeZone: String? = nil
        ) {
            self.accessRole = accessRole
            self.autoAcceptInvitations = autoAcceptInvitations
            self.backgroundColor = backgroundColor
            self.colorId = colorId
            self.conferenceProperties = conferenceProperties
            self.dataOwner = dataOwner
            self.defaultReminders = defaultReminders
            self.deleted = deleted
            self.description = description
            self.etag = etag
            self.foregroundColor = foregroundColor
            self.hidden = hidden
            self.id = id
            self.kind = kind
            self.location = location
            self.notificationSettings = notificationSettings
            self.primary = primary
            self.selected = selected
            self.summary = summary
            self.summaryOverride = summaryOverride
            self.timeZone = timeZone
        }
    }
}

extension GoogleCalendarContracts.API.Users.Me.CalendarList.Request.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NotificationSettings: Hashable, Sendable, JSON.Coded {
        public var notifications: [Google.Calendar.CalendarNotification]?

        public init(notifications: [Google.Calendar.CalendarNotification]? = nil) {
            self.notifications = notifications
        }
    }
}

extension GoogleCalendarContracts.API.Users.Me.CalendarList.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NotificationSettings: Hashable, Sendable, JSON.Coded {
        public var notifications: [Google.Calendar.CalendarNotification]?

        public init(notifications: [Google.Calendar.CalendarNotification]? = nil) {
            self.notifications = notifications
        }
    }
}

extension GoogleCalendarContracts.API.Users.Me.CalendarList.Request.ListQuery.MinAccessRole {
    public var description: String { rawValue }
}

extension GoogleCalendarContracts.API.Users.Me.CalendarList.Request.ListQuery {
    public enum MinAccessRole: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case freeBusyReader
        case owner
        case reader
        case writer
        case writerWithoutPrivateAccess
    }
}

extension GoogleCalendarContracts.API.Users.Me.CalendarList.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NotificationSettings: Hashable, Sendable, JSON.Coded {
        public var notifications: [Google.Calendar.CalendarNotification]?

        public init(notifications: [Google.Calendar.CalendarNotification]? = nil) {
            self.notifications = notifications
        }
    }
}
