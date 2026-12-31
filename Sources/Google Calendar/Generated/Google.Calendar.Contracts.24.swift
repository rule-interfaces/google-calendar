public import Google_Calendar_Types

extension Google.Calendar.Path.Users.Me {
    public struct CalendarList: Sendable {
        package let contract: GoogleCalendarContracts.API
    }
}

extension Google.Calendar.Path.Users.Me {
    public var calendarList: Google.Calendar.Path.Users.Me.CalendarList { .init(contract: contract) }
}

extension Google.Calendar.Path.Users.Me.CalendarList {
    public func list(
        maxResults: Int32? = nil,
        minAccessRole: GoogleCalendarContracts.API.Users.Me.CalendarList.Request.ListQuery.MinAccessRole? = nil,
        pageToken: String? = nil,
        showDeleted: Bool? = nil,
        showHidden: Bool? = nil,
        showOwnOrganizationOnly: Bool? = nil,
        syncToken: String? = nil,
        fields: String? = nil
    ) async throws(Google.Calendar.Failure) -> Google.Calendar.CalendarList {
        try await self.contract.users.me.calendarList.list(
            GoogleCalendarContracts.API.Users.Me.CalendarList.Request.ListQuery(
                maxResults: maxResults,
                minAccessRole: minAccessRole,
                pageToken: pageToken,
                showDeleted: showDeleted,
                showHidden: showHidden,
                showOwnOrganizationOnly: showOwnOrganizationOnly,
                syncToken: syncToken,
                fields: fields
            )
        )
    }

    public func create(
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
        notificationSettings: GoogleCalendarContracts.API.Users.Me.CalendarList.Request.Create.NotificationSettings? = nil,
        primary: Bool? = nil,
        selected: Bool? = nil,
        summary: String? = nil,
        summaryOverride: String? = nil,
        timeZone: String? = nil
    ) async throws(Google.Calendar.Failure) -> Google.Calendar.CalendarListEntry {
        try await self.contract.users.me.calendarList.create(
            GoogleCalendarContracts.API.Users.Me.CalendarList.Request.CreateQuery(colorRgbFormat: colorRgbFormat, fields: fields),
            GoogleCalendarContracts.API.Users.Me.CalendarList.Request.Create(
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
}
