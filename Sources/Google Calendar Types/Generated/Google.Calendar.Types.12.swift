import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Calendar {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventWorkingLocationProperties: Hashable, Sendable, JSON.Coded {
        @Named("customLocation")
        public var customLocation: Google.Calendar.EventWorkingLocationProperties.CustomLocation?
        @Named("homeOffice")
        public var homeOffice: JSON?
        @Named("officeLocation")
        public var officeLocation: Google.Calendar.EventWorkingLocationProperties.OfficeLocation?
        public var type: String?

        public init(
            customLocation: Google.Calendar.EventWorkingLocationProperties.CustomLocation? = nil,
            homeOffice: JSON? = nil,
            officeLocation: Google.Calendar.EventWorkingLocationProperties.OfficeLocation? = nil,
            type: String? = nil
        ) {
            self.customLocation = customLocation
            self.homeOffice = homeOffice
            self.officeLocation = officeLocation
            self.type = type
        }
    }
}

extension Google.Calendar.EventWorkingLocationProperties {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomLocation: Hashable, Sendable, JSON.Coded {
        public var label: String?

        public init(label: String? = nil) {
            self.label = label
        }
    }
}

extension Google.Calendar.EventWorkingLocationProperties {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OfficeLocation: Hashable, Sendable, JSON.Coded {
        @Named("buildingId")
        public var buildingId: String?
        @Named("deskId")
        public var deskId: String?
        @Named("floorId")
        public var floorId: String?
        @Named("floorSectionId")
        public var floorSectionId: String?
        public var label: String?

        public init(buildingId: String? = nil, deskId: String? = nil, floorId: String? = nil, floorSectionId: String? = nil, label: String? = nil) {
            self.buildingId = buildingId
            self.deskId = deskId
            self.floorId = floorId
            self.floorSectionId = floorSectionId
            self.label = label
        }
    }
}
