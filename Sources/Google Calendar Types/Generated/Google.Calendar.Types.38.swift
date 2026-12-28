public import JSON
public import JSON_Macros

extension Google.Calendar {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Error: Hashable, Sendable, JSON.Coded {
        public var domain: String?
        public var reason: String?

        public init(domain: String? = nil, reason: String? = nil) {
            self.domain = domain
            self.reason = reason
        }
    }
}
