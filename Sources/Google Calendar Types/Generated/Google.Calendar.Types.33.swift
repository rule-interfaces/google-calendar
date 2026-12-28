public import JSON
public import JSON_Macros

extension Google.Calendar {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FreeBusyGroup: Hashable, Sendable, JSON.Coded {
        public var calendars: [String]?
        public var errors: [Google.Calendar.Error]?

        public init(calendars: [String]? = nil, errors: [Google.Calendar.Error]? = nil) {
            self.calendars = calendars
            self.errors = errors
        }
    }
}
