import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Calendar {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConferenceProperties: Hashable, Sendable, JSON.Coded {
        @Named("allowedConferenceSolutionTypes")
        public var allowedConferenceSolutionTypes: [String]?

        public init(allowedConferenceSolutionTypes: [String]? = nil) {
            self.allowedConferenceSolutionTypes = allowedConferenceSolutionTypes
        }
    }
}
