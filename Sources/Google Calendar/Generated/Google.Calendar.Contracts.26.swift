public import Google_Calendar_Types

extension Google.Calendar.Path.Users.Me {
    public struct Settings: Sendable {
        package let contract: GoogleCalendarContracts.API
    }
}

extension Google.Calendar.Path.Users.Me {
    public var settings: Google.Calendar.Path.Users.Me.Settings { .init(contract: contract) }
}

extension Google.Calendar.Path.Users.Me.Settings {
    public func list(maxResults: Int32? = nil, pageToken: String? = nil, syncToken: String? = nil, fields: String? = nil) async throws(Google.Calendar.Failure) -> Google.Calendar.Settings {
        try await self.contract.users.me.settings.list(
            GoogleCalendarContracts.API.Users.Me.Settings.Request.ListQuery(maxResults: maxResults, pageToken: pageToken, syncToken: syncToken, fields: fields)
        )
    }
}
