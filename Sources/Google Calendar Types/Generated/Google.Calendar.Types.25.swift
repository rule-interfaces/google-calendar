public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Google.Calendar {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FreeBusyResponse: Hashable, Sendable, JSON.Coded {
        public var calendars: [String: Google.Calendar.FreeBusyCalendar]?
        public var groups: [String: Google.Calendar.FreeBusyGroup]?
        public var kind: String?
        @Named("timeMax")
        public var timeMax: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("timeMin")
        public var timeMin: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            calendars: [String: Google.Calendar.FreeBusyCalendar]? = nil,
            groups: [String: Google.Calendar.FreeBusyGroup]? = nil,
            kind: String? = nil,
            timeMax: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            timeMin: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.calendars = calendars
            self.groups = groups
            self.kind = kind
            self.timeMax = timeMax
            self.timeMin = timeMin
        }
    }
}
