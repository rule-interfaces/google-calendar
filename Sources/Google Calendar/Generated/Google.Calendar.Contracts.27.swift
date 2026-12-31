public import Coder
public import Google_Calendar_Types

extension Google.Calendar.Path.Users.Me.Settings {
    public struct Watch: Sendable {
        package let contract: GoogleCalendarContracts.API
    }
}

extension Google.Calendar.Path.Users.Me.Settings {
    public var watch: Google.Calendar.Path.Users.Me.Settings.Watch { .init(contract: contract) }
}

extension Google.Calendar.Path.Users.Me.Settings.Watch {
    public func create(
        maxResults: Int32? = nil,
        pageToken: String? = nil,
        syncToken: String? = nil,
        fields: String? = nil,
        address: String? = nil,
        expiration: Coder::Coder.Text<Int64>? = nil,
        id: String? = nil,
        kind: String? = nil,
        params: [String: String]? = nil,
        payload: Bool? = nil,
        resourceId: String? = nil,
        resourceUri: String? = nil,
        token: String? = nil,
        type: String? = nil
    ) async throws(Google.Calendar.Failure) -> Google.Calendar.Channel {
        try await self.contract.users.me.settings.watch.create(
            GoogleCalendarContracts.API.Users.Me.Settings.Watch.Request.CreateQuery(maxResults: maxResults, pageToken: pageToken, syncToken: syncToken, fields: fields),
            GoogleCalendarContracts.API.Users.Me.Settings.Watch.Request.Create(
                address: address,
                expiration: expiration,
                id: id,
                kind: kind,
                params: params,
                payload: payload,
                resourceId: resourceId,
                resourceUri: resourceUri,
                token: token,
                type: type
            )
        )
    }
}
