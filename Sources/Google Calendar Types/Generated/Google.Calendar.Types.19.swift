public import JSON
public import JSON_Macros

extension Google.Calendar {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CalendarNotification: Hashable, Sendable, JSON.Coded {
        public var method: String?
        public var type: String?

        public init(method: String? = nil, type: String? = nil) {
            self.method = method
            self.type = type
        }
    }
}
