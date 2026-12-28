public import Google_Calendar_Types

extension Google.Calendar.Path {
    public struct Colors: Sendable {
        package let contract: GoogleCalendarContracts.API
    }
}

extension Google.Calendar.Path {
    public var colors: Google.Calendar.Path.Colors { .init(contract: contract) }
}

extension Google.Calendar.Path.Colors {
    public func get() async throws(Google.Calendar.Failure) -> Google.Calendar.Colors { try await self.contract.colors.get() }
}
