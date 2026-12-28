import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Calendar {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CalendarListEntry: Hashable, Sendable, JSON.Coded {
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
        public var notificationSettings: Google.Calendar.CalendarListEntry.NotificationSettings?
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
            notificationSettings: Google.Calendar.CalendarListEntry.NotificationSettings? = nil,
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

extension Google.Calendar.CalendarListEntry {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NotificationSettings: Hashable, Sendable, JSON.Coded {
        public var notifications: [Google.Calendar.CalendarNotification]?

        public init(notifications: [Google.Calendar.CalendarNotification]? = nil) {
            self.notifications = notifications
        }
    }
}
