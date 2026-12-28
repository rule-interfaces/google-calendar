public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Google.Calendar {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Colors: Hashable, Sendable, JSON.Coded {
        public var calendar: [String: Google.Calendar.ColorDefinition]?
        public var event: [String: Google.Calendar.ColorDefinition]?
        public var kind: String?
        public var updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            calendar: [String: Google.Calendar.ColorDefinition]? = nil,
            event: [String: Google.Calendar.ColorDefinition]? = nil,
            kind: String? = nil,
            updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.calendar = calendar
            self.event = event
            self.kind = kind
            self.updated = updated
        }
    }
}
