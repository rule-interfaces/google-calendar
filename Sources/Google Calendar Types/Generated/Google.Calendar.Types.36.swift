public import JSON
public import JSON_Macros

extension Google.Calendar {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConferenceParametersAddOnParameters: Hashable, Sendable, JSON.Coded {
        public var parameters: [String: String]?

        public init(parameters: [String: String]? = nil) {
            self.parameters = parameters
        }
    }
}
