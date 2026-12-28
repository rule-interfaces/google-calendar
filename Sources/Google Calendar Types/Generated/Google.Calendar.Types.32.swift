public import JSON
public import JSON_Macros

extension Google.Calendar {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FreeBusyCalendar: Hashable, Sendable, JSON.Coded {
        public var busy: [Google.Calendar.TimePeriod]?
        public var errors: [Google.Calendar.Error]?

        public init(busy: [Google.Calendar.TimePeriod]? = nil, errors: [Google.Calendar.Error]? = nil) {
            self.busy = busy
            self.errors = errors
        }
    }
}
