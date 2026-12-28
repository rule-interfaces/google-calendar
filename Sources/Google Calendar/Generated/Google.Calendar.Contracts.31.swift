public import Coder
public import Google_Calendar_Types

extension Google.Calendar.Path.Channels {
    public struct Stop: Sendable {
        package let contract: GoogleCalendarContracts.API
    }
}

extension Google.Calendar.Path.Channels {
    public var stop: Google.Calendar.Path.Channels.Stop { .init(contract: contract) }
}

extension Google.Calendar.Path.Channels.Stop {
    public func create(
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
    ) async throws(Google.Calendar.Failure) {
        try await self.contract.channels.stop.create(
            GoogleCalendarContracts.API.Channels.Stop.Request.Create(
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
