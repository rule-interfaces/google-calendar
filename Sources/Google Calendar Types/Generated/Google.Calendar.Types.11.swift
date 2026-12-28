public import JSON
public import JSON_Macros

extension Google.Calendar {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventReminder: Hashable, Sendable, JSON.Coded {
        public var method: String?
        public var minutes: Int32?

        public init(method: String? = nil, minutes: Int32? = nil) {
            self.method = method
            self.minutes = minutes
        }
    }
}
