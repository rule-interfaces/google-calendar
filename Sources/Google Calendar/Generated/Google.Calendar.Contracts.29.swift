public import Google_Calendar_Types

extension Google.Calendar.Path.Users.Me {
    public struct Setting: Sendable {
        package let contract: GoogleCalendarContracts.API
        package let setting: String
    }
}

extension Google.Calendar.Path.Users.Me {
    public func setting(_ setting: String) -> Google.Calendar.Path.Users.Me.Setting { .init(contract: contract, setting: setting) }
}

extension Google.Calendar.Path.Users.Me.Setting {
    public func get(fields: String? = nil) async throws(Google.Calendar.Failure) -> Google.Calendar.Setting {
        try await self.contract.users.me.settings.get(setting: self.setting, GoogleCalendarContracts.API.Users.Me.Settings.Request.GetQuery(fields: fields))
    }
}
