public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Google.Calendar {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TimePeriod: Hashable, Sendable, JSON.Coded {
        public var end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var start: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, start: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.end = end
            self.start = start
        }
    }
}
