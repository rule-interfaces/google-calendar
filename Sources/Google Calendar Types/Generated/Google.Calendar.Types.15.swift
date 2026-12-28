import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Calendar {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Calendar: Hashable, Sendable, JSON.Coded {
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
        public var workingHours: Google.Calendar.Calendar.WorkingHours?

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
            workingHours: Google.Calendar.Calendar.WorkingHours? = nil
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

extension Google.Calendar.Calendar.WorkingHours {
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

extension Google.Calendar.Calendar {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkingHours: Hashable, Sendable, JSON.Coded {
        @Named("availableTimes")
        public var availableTimes: [Google.Calendar.Calendar.WorkingHours.AvailableTimes]?
        @Named("workingHoursEnabled")
        public var workingHoursEnabled: Bool?

        public init(availableTimes: [Google.Calendar.Calendar.WorkingHours.AvailableTimes]? = nil, workingHoursEnabled: Bool? = nil) {
            self.availableTimes = availableTimes
            self.workingHoursEnabled = workingHoursEnabled
        }
    }
}
