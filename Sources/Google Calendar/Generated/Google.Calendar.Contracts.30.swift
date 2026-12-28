public import Google_Calendar_Types

extension Google.Calendar.Path {
    public struct Channels: Sendable {
        package let contract: GoogleCalendarContracts.API
    }
}

extension Google.Calendar.Path {
    public var channels: Google.Calendar.Path.Channels { .init(contract: contract) }
}
