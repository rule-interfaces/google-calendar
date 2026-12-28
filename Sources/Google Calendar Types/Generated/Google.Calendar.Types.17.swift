import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Calendar {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LabelProperties: Hashable, Sendable, JSON.Coded {
        @Named("eventLabels")
        public var eventLabels: [Google.Calendar.EventLabel]?

        public init(eventLabels: [Google.Calendar.EventLabel]? = nil) {
            self.eventLabels = eventLabels
        }
    }
}
