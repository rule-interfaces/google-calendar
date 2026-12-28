import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Calendar {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EntryPoint: Hashable, Sendable, JSON.Coded {
        @Named("accessCode")
        public var accessCode: String?
        @Named("entryPointFeatures")
        public var entryPointFeatures: [String]?
        @Named("entryPointType")
        public var entryPointType: String?
        public var label: String?
        @Named("meetingCode")
        public var meetingCode: String?
        public var passcode: String?
        public var password: String?
        public var pin: String?
        @Named("regionCode")
        public var regionCode: String?
        public var uri: String?

        public init(
            accessCode: String? = nil,
            entryPointFeatures: [String]? = nil,
            entryPointType: String? = nil,
            label: String? = nil,
            meetingCode: String? = nil,
            passcode: String? = nil,
            password: String? = nil,
            pin: String? = nil,
            regionCode: String? = nil,
            uri: String? = nil
        ) {
            self.accessCode = accessCode
            self.entryPointFeatures = entryPointFeatures
            self.entryPointType = entryPointType
            self.label = label
            self.meetingCode = meetingCode
            self.passcode = passcode
            self.password = password
            self.pin = pin
            self.regionCode = regionCode
            self.uri = uri
        }
    }
}
