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
    public struct Import: Import.Interface, Sendable {
        public protocol Interface {
            func create(
                calendarId: String,
                _ query: GoogleCalendarContracts.API.Calendars.Events.Import.Request.CreateQuery,
                _ request: GoogleCalendarContracts.API.Calendars.Events.Import.Request.Create
            ) async throws(Google.Calendar.Failure) -> Google.Calendar.Event
        }
    }
}

extension GoogleCalendarContracts.API.Calendars.Events.Import: HTTP.Interface {}

extension GoogleCalendarContracts.API.Calendars.Events.Import.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "calendar/v3/calendars"
        \.calendarId
        "events/import"
        HTTP.Query.form(GoogleCalendarContracts.API.Calendars.Events.Import.Request.CreateQuery.self)
        HTTP.Body.json(GoogleCalendarContracts.API.Calendars.Events.Import.Request.Create.self)
    }
}

extension GoogleCalendarContracts.API.Calendars.Events.Import {
    public enum Request {}
}

extension GoogleCalendarContracts.API.Calendars.Events.Import.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("conferenceDataVersion")
        public var conferenceDataVersion: Int32?
        @Named("eventLabelVersion")
        public var eventLabelVersion: Int32?
        @Named("supportsAttachments")
        public var supportsAttachments: Bool?
        public var fields: String?

        public init(conferenceDataVersion: Int32? = nil, eventLabelVersion: Int32? = nil, supportsAttachments: Bool? = nil, fields: String? = nil) {
            self.conferenceDataVersion = conferenceDataVersion
            self.eventLabelVersion = eventLabelVersion
            self.supportsAttachments = supportsAttachments
            self.fields = fields
        }
    }
}

extension GoogleCalendarContracts.API.Calendars.Events.Import.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("anyoneCanAddSelf")
        public var anyoneCanAddSelf: Bool?
        public var attachments: [Google.Calendar.EventAttachment]?
        public var attendees: [Google.Calendar.EventAttendee]?
        @Named("attendeesOmitted")
        public var attendeesOmitted: Bool?
        @Named("birthdayProperties")
        public var birthdayProperties: Google.Calendar.EventBirthdayProperties?
        @Named("colorId")
        public var colorId: String?
        @Named("conferenceData")
        public var conferenceData: Google.Calendar.ConferenceData?
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var creator: GoogleCalendarContracts.API.Calendars.Events.Import.Request.Create.Creator?
        public var description: String?
        public var end: Google.Calendar.EventDateTime?
        @Named("endTimeUnspecified")
        public var endTimeUnspecified: Bool?
        public var etag: String?
        @Named("eventLabelId")
        public var eventLabelId: String?
        @Named("eventType")
        public var eventType: String?
        @Named("extendedProperties")
        public var extendedProperties: GoogleCalendarContracts.API.Calendars.Events.Import.Request.Create.ExtendedProperties?
        @Named("focusTimeProperties")
        public var focusTimeProperties: Google.Calendar.EventFocusTimeProperties?
        public var gadget: GoogleCalendarContracts.API.Calendars.Events.Import.Request.Create.Gadget?
        @Named("guestsCanInviteOthers")
        public var guestsCanInviteOthers: Bool?
        @Named("guestsCanModify")
        public var guestsCanModify: Bool?
        @Named("guestsCanSeeOtherGuests")
        public var guestsCanSeeOtherGuests: Bool?
        @Named("hangoutLink")
        public var hangoutLink: String?
        @Named("htmlLink")
        public var htmlLink: String?
        @Named("iCalUID")
        public var iCalUid: String?
        public var id: String?
        public var kind: String?
        public var location: String?
        public var locked: Bool?
        public var organizer: GoogleCalendarContracts.API.Calendars.Events.Import.Request.Create.Organizer?
        @Named("originalStartTime")
        public var originalStartTime: Google.Calendar.EventDateTime?
        @Named("outOfOfficeProperties")
        public var outOfOfficeProperties: Google.Calendar.EventOutOfOfficeProperties?
        @Named("privateCopy")
        public var privateCopy: Bool?
        public var recurrence: [String]?
        @Named("recurringEventId")
        public var recurringEventId: String?
        public var reminders: GoogleCalendarContracts.API.Calendars.Events.Import.Request.Create.Reminders?
        public var sequence: Int32?
        public var source: GoogleCalendarContracts.API.Calendars.Events.Import.Request.Create.Source?
        public var start: Google.Calendar.EventDateTime?
        public var status: String?
        public var summary: String?
        public var transparency: String?
        public var updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var visibility: String?
        @Named("workingLocationProperties")
        public var workingLocationProperties: Google.Calendar.EventWorkingLocationProperties?

        @inline(never)
        public init(
            anyoneCanAddSelf: Bool? = nil,
            attachments: [Google.Calendar.EventAttachment]? = nil,
            attendees: [Google.Calendar.EventAttendee]? = nil,
            attendeesOmitted: Bool? = nil,
            birthdayProperties: Google.Calendar.EventBirthdayProperties? = nil,
            colorId: String? = nil,
            conferenceData: Google.Calendar.ConferenceData? = nil,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            creator: GoogleCalendarContracts.API.Calendars.Events.Import.Request.Create.Creator? = nil,
            description: String? = nil,
            end: Google.Calendar.EventDateTime? = nil,
            endTimeUnspecified: Bool? = nil,
            etag: String? = nil,
            eventLabelId: String? = nil,
            eventType: String? = nil,
            extendedProperties: GoogleCalendarContracts.API.Calendars.Events.Import.Request.Create.ExtendedProperties? = nil,
            focusTimeProperties: Google.Calendar.EventFocusTimeProperties? = nil,
            gadget: GoogleCalendarContracts.API.Calendars.Events.Import.Request.Create.Gadget? = nil,
            guestsCanInviteOthers: Bool? = nil,
            guestsCanModify: Bool? = nil,
            guestsCanSeeOtherGuests: Bool? = nil,
            hangoutLink: String? = nil,
            htmlLink: String? = nil,
            iCalUid: String? = nil,
            id: String? = nil,
            kind: String? = nil,
            location: String? = nil,
            locked: Bool? = nil,
            organizer: GoogleCalendarContracts.API.Calendars.Events.Import.Request.Create.Organizer? = nil,
            originalStartTime: Google.Calendar.EventDateTime? = nil,
            outOfOfficeProperties: Google.Calendar.EventOutOfOfficeProperties? = nil,
            privateCopy: Bool? = nil,
            recurrence: [String]? = nil,
            recurringEventId: String? = nil,
            reminders: GoogleCalendarContracts.API.Calendars.Events.Import.Request.Create.Reminders? = nil,
            sequence: Int32? = nil,
            source: GoogleCalendarContracts.API.Calendars.Events.Import.Request.Create.Source? = nil,
            start: Google.Calendar.EventDateTime? = nil,
            status: String? = nil,
            summary: String? = nil,
            transparency: String? = nil,
            updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            visibility: String? = nil,
            workingLocationProperties: Google.Calendar.EventWorkingLocationProperties? = nil
        ) {
            self.anyoneCanAddSelf = anyoneCanAddSelf
            self.attachments = attachments
            self.attendees = attendees
            self.attendeesOmitted = attendeesOmitted
            self.birthdayProperties = birthdayProperties
            self.colorId = colorId
            self.conferenceData = conferenceData
            self.created = created
            self.creator = creator
            self.description = description
            self.end = end
            self.endTimeUnspecified = endTimeUnspecified
            self.etag = etag
            self.eventLabelId = eventLabelId
            self.eventType = eventType
            self.extendedProperties = extendedProperties
            self.focusTimeProperties = focusTimeProperties
            self.gadget = gadget
            self.guestsCanInviteOthers = guestsCanInviteOthers
            self.guestsCanModify = guestsCanModify
            self.guestsCanSeeOtherGuests = guestsCanSeeOtherGuests
            self.hangoutLink = hangoutLink
            self.htmlLink = htmlLink
            self.iCalUid = iCalUid
            self.id = id
            self.kind = kind
            self.location = location
            self.locked = locked
            self.organizer = organizer
            self.originalStartTime = originalStartTime
            self.outOfOfficeProperties = outOfOfficeProperties
            self.privateCopy = privateCopy
            self.recurrence = recurrence
            self.recurringEventId = recurringEventId
            self.reminders = reminders
            self.sequence = sequence
            self.source = source
            self.start = start
            self.status = status
            self.summary = summary
            self.transparency = transparency
            self.updated = updated
            self.visibility = visibility
            self.workingLocationProperties = workingLocationProperties
        }
    }
}

extension GoogleCalendarContracts.API.Calendars.Events.Import.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Creator: Hashable, Sendable, JSON.Coded {
        @Named("displayName")
        public var displayName: String?
        public var email: String?
        public var id: String?
        public var `self`: Bool?

        public init(displayName: String? = nil, email: String? = nil, id: String? = nil, self _self: Bool? = nil) {
            self.displayName = displayName
            self.email = email
            self.id = id
            self.`self` = _self
        }
    }
}

extension GoogleCalendarContracts.API.Calendars.Events.Import.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExtendedProperties: Hashable, Sendable, JSON.Coded {
        public var `private`: [String: String]?
        public var shared: [String: String]?

        public init(private: [String: String]? = nil, shared: [String: String]? = nil) {
            self.`private` = `private`
            self.shared = shared
        }
    }
}

extension GoogleCalendarContracts.API.Calendars.Events.Import.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Gadget: Hashable, Sendable, JSON.Coded {
        public var display: String?
        public var height: Int32?
        @Named("iconLink")
        public var iconLink: String?
        public var link: String?
        public var preferences: [String: String]?
        public var title: String?
        public var type: String?
        public var width: Int32?

        public init(
            display: String? = nil,
            height: Int32? = nil,
            iconLink: String? = nil,
            link: String? = nil,
            preferences: [String: String]? = nil,
            title: String? = nil,
            type: String? = nil,
            width: Int32? = nil
        ) {
            self.display = display
            self.height = height
            self.iconLink = iconLink
            self.link = link
            self.preferences = preferences
            self.title = title
            self.type = type
            self.width = width
        }
    }
}

extension GoogleCalendarContracts.API.Calendars.Events.Import.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Organizer: Hashable, Sendable, JSON.Coded {
        @Named("displayName")
        public var displayName: String?
        public var email: String?
        public var id: String?
        public var `self`: Bool?

        public init(displayName: String? = nil, email: String? = nil, id: String? = nil, self _self: Bool? = nil) {
            self.displayName = displayName
            self.email = email
            self.id = id
            self.`self` = _self
        }
    }
}

extension GoogleCalendarContracts.API.Calendars.Events.Import.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Reminders: Hashable, Sendable, JSON.Coded {
        public var overrides: [Google.Calendar.EventReminder]?
        @Named("useDefault")
        public var useDefault: Bool?

        public init(overrides: [Google.Calendar.EventReminder]? = nil, useDefault: Bool? = nil) {
            self.overrides = overrides
            self.useDefault = useDefault
        }
    }
}

extension GoogleCalendarContracts.API.Calendars.Events.Import.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Source: Hashable, Sendable, JSON.Coded {
        public var title: String?
        public var url: String?

        public init(title: String? = nil, url: String? = nil) {
            self.title = title
            self.url = url
        }
    }
}
