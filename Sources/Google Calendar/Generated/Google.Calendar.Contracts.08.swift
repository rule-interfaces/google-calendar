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

extension GoogleCalendarContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Calendars: Calendars.Interface, Sendable {
        public protocol Interface {
            var acl: GoogleCalendarContracts.API.Calendars.Acl { get }
            var events: GoogleCalendarContracts.API.Calendars.Events { get }
            func clear(calendarId: String) async throws(Google.Calendar.Failure)
            func get(calendarId: String, _ query: GoogleCalendarContracts.API.Calendars.Request.GetQuery) async throws(Google.Calendar.Failure) -> Google.Calendar.Calendar
            func replace(
                calendarId: String,
                _ query: GoogleCalendarContracts.API.Calendars.Request.ReplaceQuery,
                _ request: GoogleCalendarContracts.API.Calendars.Request.Replace
            ) async throws(Google.Calendar.Failure) -> Google.Calendar.Calendar
            func update(
                calendarId: String,
                _ query: GoogleCalendarContracts.API.Calendars.Request.UpdateQuery,
                _ request: GoogleCalendarContracts.API.Calendars.Request.Update
            ) async throws(Google.Calendar.Failure) -> Google.Calendar.Calendar
            func delete(calendarId: String) async throws(Google.Calendar.Failure)
            func create(
                _ query: GoogleCalendarContracts.API.Calendars.Request.CreateQuery,
                _ request: GoogleCalendarContracts.API.Calendars.Request.Create
            ) async throws(Google.Calendar.Failure) -> Google.Calendar.Calendar
            func transferOwnership(calendarId: String, _ query: GoogleCalendarContracts.API.Calendars.Request.TransferOwnershipQuery) async throws(Google.Calendar.Failure)
        }
    }
}

extension GoogleCalendarContracts.API.Calendars: HTTP.Interface {}

extension GoogleCalendarContracts.API.Calendars.Clear: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "calendar/v3/calendars"
        \.calendarId
        "clear"
    }
}

extension GoogleCalendarContracts.API.Calendars.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "calendar/v3/calendars"
        \.calendarId
        HTTP.Query.form(GoogleCalendarContracts.API.Calendars.Request.GetQuery.self)
    }
}

extension GoogleCalendarContracts.API.Calendars.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "calendar/v3/calendars"
        \.calendarId
        HTTP.Query.form(GoogleCalendarContracts.API.Calendars.Request.ReplaceQuery.self)
        HTTP.Body.json(GoogleCalendarContracts.API.Calendars.Request.Replace.self)
    }
}

extension GoogleCalendarContracts.API.Calendars.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "calendar/v3/calendars"
        \.calendarId
        HTTP.Query.form(GoogleCalendarContracts.API.Calendars.Request.UpdateQuery.self)
        HTTP.Body.json(GoogleCalendarContracts.API.Calendars.Request.Update.self)
    }
}

extension GoogleCalendarContracts.API.Calendars.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "calendar/v3/calendars"
        \.calendarId
    }
}

extension GoogleCalendarContracts.API.Calendars.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "calendar/v3/calendars"
        HTTP.Query.form(GoogleCalendarContracts.API.Calendars.Request.CreateQuery.self)
        HTTP.Body.json(GoogleCalendarContracts.API.Calendars.Request.Create.self)
    }
}

extension GoogleCalendarContracts.API.Calendars.TransferOwnership: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "calendar/v3/calendars"
        \.calendarId
        "transferOwnership"
        HTTP.Query.form(GoogleCalendarContracts.API.Calendars.Request.TransferOwnershipQuery.self)
    }
}

extension GoogleCalendarContracts.API.Calendars {
    public enum Request {}
}

extension GoogleCalendarContracts.API.Calendars.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleCalendarContracts.API.Calendars.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleCalendarContracts.API.Calendars.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        @Named("autoAcceptInvitations")
        public var autoAcceptInvitations: Bool?
        @Named("conferenceProperties")
        public var conferenceProperties: Google.Calendar.ConferenceProperties?
        @Named("dataOwner")
        public var dataOwner: String?
        public var description: String?
        public var etag: String?
        public var id: String?
        public var kind: String?
        @Named("labelProperties")
        public var labelProperties: Google.Calendar.LabelProperties?
        public var location: String?
        public var summary: String?
        @Named("timeZone")
        public var timeZone: String?
        @Named("workingHours")
        public var workingHours: GoogleCalendarContracts.API.Calendars.Request.Replace.WorkingHours?

        public init(
            autoAcceptInvitations: Bool? = nil,
            conferenceProperties: Google.Calendar.ConferenceProperties? = nil,
            dataOwner: String? = nil,
            description: String? = nil,
            etag: String? = nil,
            id: String? = nil,
            kind: String? = nil,
            labelProperties: Google.Calendar.LabelProperties? = nil,
            location: String? = nil,
            summary: String? = nil,
            timeZone: String? = nil,
            workingHours: GoogleCalendarContracts.API.Calendars.Request.Replace.WorkingHours? = nil
        ) {
            self.autoAcceptInvitations = autoAcceptInvitations
            self.conferenceProperties = conferenceProperties
            self.dataOwner = dataOwner
            self.description = description
            self.etag = etag
            self.id = id
            self.kind = kind
            self.labelProperties = labelProperties
            self.location = location
            self.summary = summary
            self.timeZone = timeZone
            self.workingHours = workingHours
        }
    }
}

extension GoogleCalendarContracts.API.Calendars.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleCalendarContracts.API.Calendars.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("autoAcceptInvitations")
        public var autoAcceptInvitations: Bool?
        @Named("conferenceProperties")
        public var conferenceProperties: Google.Calendar.ConferenceProperties?
        @Named("dataOwner")
        public var dataOwner: String?
        public var description: String?
        public var etag: String?
        public var id: String?
        public var kind: String?
        @Named("labelProperties")
        public var labelProperties: Google.Calendar.LabelProperties?
        public var location: String?
        public var summary: String?
        @Named("timeZone")
        public var timeZone: String?
        @Named("workingHours")
        public var workingHours: GoogleCalendarContracts.API.Calendars.Request.Update.WorkingHours?

        public init(
            autoAcceptInvitations: Bool? = nil,
            conferenceProperties: Google.Calendar.ConferenceProperties? = nil,
            dataOwner: String? = nil,
            description: String? = nil,
            etag: String? = nil,
            id: String? = nil,
            kind: String? = nil,
            labelProperties: Google.Calendar.LabelProperties? = nil,
            location: String? = nil,
            summary: String? = nil,
            timeZone: String? = nil,
            workingHours: GoogleCalendarContracts.API.Calendars.Request.Update.WorkingHours? = nil
        ) {
            self.autoAcceptInvitations = autoAcceptInvitations
            self.conferenceProperties = conferenceProperties
            self.dataOwner = dataOwner
            self.description = description
            self.etag = etag
            self.id = id
            self.kind = kind
            self.labelProperties = labelProperties
            self.location = location
            self.summary = summary
            self.timeZone = timeZone
            self.workingHours = workingHours
        }
    }
}

extension GoogleCalendarContracts.API.Calendars.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleCalendarContracts.API.Calendars.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("autoAcceptInvitations")
        public var autoAcceptInvitations: Bool?
        @Named("conferenceProperties")
        public var conferenceProperties: Google.Calendar.ConferenceProperties?
        @Named("dataOwner")
        public var dataOwner: String?
        public var description: String?
        public var etag: String?
        public var id: String?
        public var kind: String?
        @Named("labelProperties")
        public var labelProperties: Google.Calendar.LabelProperties?
        public var location: String?
        public var summary: String?
        @Named("timeZone")
        public var timeZone: String?
        @Named("workingHours")
        public var workingHours: GoogleCalendarContracts.API.Calendars.Request.Create.WorkingHours?

        public init(
            autoAcceptInvitations: Bool? = nil,
            conferenceProperties: Google.Calendar.ConferenceProperties? = nil,
            dataOwner: String? = nil,
            description: String? = nil,
            etag: String? = nil,
            id: String? = nil,
            kind: String? = nil,
            labelProperties: Google.Calendar.LabelProperties? = nil,
            location: String? = nil,
            summary: String? = nil,
            timeZone: String? = nil,
            workingHours: GoogleCalendarContracts.API.Calendars.Request.Create.WorkingHours? = nil
        ) {
            self.autoAcceptInvitations = autoAcceptInvitations
            self.conferenceProperties = conferenceProperties
            self.dataOwner = dataOwner
            self.description = description
            self.etag = etag
            self.id = id
            self.kind = kind
            self.labelProperties = labelProperties
            self.location = location
            self.summary = summary
            self.timeZone = timeZone
            self.workingHours = workingHours
        }
    }
}

extension GoogleCalendarContracts.API.Calendars.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct TransferOwnershipQuery: Hashable, Sendable, Form.Coded {
        @Named("newDataOwner")
        public var newDataOwner: String
        @Named("useAdminAccess")
        public var useAdminAccess: Bool

        public init(newDataOwner: String, useAdminAccess: Bool) {
            self.newDataOwner = newDataOwner
            self.useAdminAccess = useAdminAccess
        }
    }
}

extension GoogleCalendarContracts.API.Calendars.Request.Replace.WorkingHours {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AvailableTimes: Hashable, Sendable, JSON.Coded {
        @Named("dayOfWeek")
        public var dayOfWeek: String?
        @Named("periodEnd")
        public var periodEnd: Int32?
        @Named("periodStart")
        public var periodStart: Int32?

        public init(dayOfWeek: String? = nil, periodEnd: Int32? = nil, periodStart: Int32? = nil) {
            self.dayOfWeek = dayOfWeek
            self.periodEnd = periodEnd
            self.periodStart = periodStart
        }
    }
}

extension GoogleCalendarContracts.API.Calendars.Request.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkingHours: Hashable, Sendable, JSON.Coded {
        @Named("availableTimes")
        public var availableTimes: [GoogleCalendarContracts.API.Calendars.Request.Replace.WorkingHours.AvailableTimes]?
        @Named("workingHoursEnabled")
        public var workingHoursEnabled: Bool?

        public init(availableTimes: [GoogleCalendarContracts.API.Calendars.Request.Replace.WorkingHours.AvailableTimes]? = nil, workingHoursEnabled: Bool? = nil) {
            self.availableTimes = availableTimes
            self.workingHoursEnabled = workingHoursEnabled
        }
    }
}

extension GoogleCalendarContracts.API.Calendars.Request.Update.WorkingHours {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AvailableTimes: Hashable, Sendable, JSON.Coded {
        @Named("dayOfWeek")
        public var dayOfWeek: String?
        @Named("periodEnd")
        public var periodEnd: Int32?
        @Named("periodStart")
        public var periodStart: Int32?

        public init(dayOfWeek: String? = nil, periodEnd: Int32? = nil, periodStart: Int32? = nil) {
            self.dayOfWeek = dayOfWeek
            self.periodEnd = periodEnd
            self.periodStart = periodStart
        }
    }
}

extension GoogleCalendarContracts.API.Calendars.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkingHours: Hashable, Sendable, JSON.Coded {
        @Named("availableTimes")
        public var availableTimes: [GoogleCalendarContracts.API.Calendars.Request.Update.WorkingHours.AvailableTimes]?
        @Named("workingHoursEnabled")
        public var workingHoursEnabled: Bool?

        public init(availableTimes: [GoogleCalendarContracts.API.Calendars.Request.Update.WorkingHours.AvailableTimes]? = nil, workingHoursEnabled: Bool? = nil) {
            self.availableTimes = availableTimes
            self.workingHoursEnabled = workingHoursEnabled
        }
    }
}

extension GoogleCalendarContracts.API.Calendars.Request.Create.WorkingHours {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AvailableTimes: Hashable, Sendable, JSON.Coded {
        @Named("dayOfWeek")
        public var dayOfWeek: String?
        @Named("periodEnd")
        public var periodEnd: Int32?
        @Named("periodStart")
        public var periodStart: Int32?

        public init(dayOfWeek: String? = nil, periodEnd: Int32? = nil, periodStart: Int32? = nil) {
            self.dayOfWeek = dayOfWeek
            self.periodEnd = periodEnd
            self.periodStart = periodStart
        }
    }
}

extension GoogleCalendarContracts.API.Calendars.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkingHours: Hashable, Sendable, JSON.Coded {
        @Named("availableTimes")
        public var availableTimes: [GoogleCalendarContracts.API.Calendars.Request.Create.WorkingHours.AvailableTimes]?
        @Named("workingHoursEnabled")
        public var workingHoursEnabled: Bool?

        public init(availableTimes: [GoogleCalendarContracts.API.Calendars.Request.Create.WorkingHours.AvailableTimes]? = nil, workingHoursEnabled: Bool? = nil) {
            self.availableTimes = availableTimes
            self.workingHoursEnabled = workingHoursEnabled
        }
    }
}
