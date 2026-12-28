import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Calendar {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConferenceRequestStatus: Hashable, Sendable, JSON.Coded {
        @Named("statusCode")
        public var statusCode: String?

        public init(statusCode: String? = nil) {
            self.statusCode = statusCode
        }
    }
}
