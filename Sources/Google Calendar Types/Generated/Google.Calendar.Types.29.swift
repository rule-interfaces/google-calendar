import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Calendar {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConferenceParameters: Hashable, Sendable, JSON.Coded {
        @Named("addOnParameters")
        public var addOnParameters: Google.Calendar.ConferenceParametersAddOnParameters?

        public init(addOnParameters: Google.Calendar.ConferenceParametersAddOnParameters? = nil) {
            self.addOnParameters = addOnParameters
        }
    }
}
