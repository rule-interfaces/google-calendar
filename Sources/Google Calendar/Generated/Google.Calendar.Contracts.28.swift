public import Google_Calendar_Types

extension Google.Calendar.Path.Users.Me {
    public struct CalendarListEntry: Sendable {
        package let contract: GoogleCalendarContracts.API
        package let calendarId: String
    }
}

extension Google.Calendar.Path.Users.Me {
    public func calendarListEntry(_ calendarId: String) -> Google.Calendar.Path.Users.Me.CalendarListEntry { .init(contract: contract, calendarId: calendarId) }
}

extension Google.Calendar.Path.Users.Me.CalendarListEntry {
    public func get(fields: String? = nil) async throws(Google.Calendar.Failure) -> Google.Calendar.CalendarListEntry {
        try await self.contract.users.me.calendarList.get(calendarId: self.calendarId, GoogleCalendarContracts.API.Users.Me.CalendarList.Request.GetQuery(fields: fields))
    }

    public func replace(
        colorRgbFormat: Bool? = nil,
        fields: String? = nil,
        accessRole: String? = nil,
        autoAcceptInvitations: Bool? = nil,
        backgroundColor: String? = nil,
        colorId: String? = nil,
        conferenceProperties: Google.Calendar.ConferenceProperties? = nil,
        dataOwner: String? = nil,
        defaultReminders: [Google.Calendar.EventReminder]? = nil,
        deleted: Bool? = nil,
        description: String? = nil,
        etag: String? = nil,
        foregroundColor: String? = nil,
        hidden: Bool? = nil,
        id: String? = nil,
        kind: String? = nil,
        location: String? = nil,
        notificationSettings: GoogleCalendarContracts.API.Users.Me.CalendarList.Request.Replace.NotificationSettings? = nil,
        primary: Bool? = nil,
        selected: Bool? = nil,
        summary: String? = nil,
        summaryOverride: String? = nil,
        timeZone: String? = nil
    ) async throws(Google.Calendar.Failure) -> Google.Calendar.CalendarListEntry {
        try await self.contract.users.me.calendarList.replace(
            calendarId: self.calendarId,
            GoogleCalendarContracts.API.Users.Me.CalendarList.Request.ReplaceQuery(colorRgbFormat: colorRgbFormat, fields: fields),
            GoogleCalendarContracts.API.Users.Me.CalendarList.Request.Replace(
                accessRole: accessRole,
                autoAcceptInvitations: autoAcceptInvitations,
                backgroundColor: backgroundColor,
                colorId: colorId,
                conferenceProperties: conferenceProperties,
                dataOwner: dataOwner,
                defaultReminders: defaultReminders,
                deleted: deleted,
                description: description,
                etag: etag,
                foregroundColor: foregroundColor,
                hidden: hidden,
                id: id,
                kind: kind,
                location: location,
                notificationSettings: notificationSettings,
                primary: primary,
                selected: selected,
                summary: summary,
                summaryOverride: summaryOverride,
                timeZone: timeZone
            )
        )
    }

    public func update(
        colorRgbFormat: Bool? = nil,
        fields: String? = nil,
        accessRole: String? = nil,
        autoAcceptInvitations: Bool? = nil,
        backgroundColor: String? = nil,
        colorId: String? = nil,
        conferenceProperties: Google.Calendar.ConferenceProperties? = nil,
        dataOwner: String? = nil,
        defaultReminders: [Google.Calendar.EventReminder]? = nil,
        deleted: Bool? = nil,
        description: String? = nil,
        etag: String? = nil,
        foregroundColor: String? = nil,
        hidden: Bool? = nil,
        id: String? = nil,
        kind: String? = nil,
        location: String? = nil,
        notificationSettings: GoogleCalendarContracts.API.Users.Me.CalendarList.Request.Update.NotificationSettings? = nil,
        primary: Bool? = nil,
        selected: Bool? = nil,
        summary: String? = nil,
        summaryOverride: String? = nil,
        timeZone: String? = nil
    ) async throws(Google.Calendar.Failure) -> Google.Calendar.CalendarListEntry {
        try await self.contract.users.me.calendarList.update(
            calendarId: self.calendarId,
            GoogleCalendarContracts.API.Users.Me.CalendarList.Request.UpdateQuery(colorRgbFormat: colorRgbFormat, fields: fields),
            GoogleCalendarContracts.API.Users.Me.CalendarList.Request.Update(
                accessRole: accessRole,
                autoAcceptInvitations: autoAcceptInvitations,
                backgroundColor: backgroundColor,
                colorId: colorId,
                conferenceProperties: conferenceProperties,
                dataOwner: dataOwner,
                defaultReminders: defaultReminders,
                deleted: deleted,
                description: description,
                etag: etag,
                foregroundColor: foregroundColor,
                hidden: hidden,
                id: id,
                kind: kind,
                location: location,
                notificationSettings: notificationSettings,
                primary: primary,
                selected: selected,
                summary: summary,
                summaryOverride: summaryOverride,
                timeZone: timeZone
            )
        )
    }

    public func delete() async throws(Google.Calendar.Failure) { try await self.contract.users.me.calendarList.delete(calendarId: self.calendarId) }
}
