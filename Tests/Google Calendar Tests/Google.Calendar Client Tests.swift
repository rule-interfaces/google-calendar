#if HTTPClient
    import Byte
    import Google_Calendar
    import Google_Calendar_HTTP_Client
    import HTTP
    import HTTP_Client
    import HTTP_Client_Interface
    import HTTP_Router
    import IETF_RFC_3986
    import IETF_RFC_6750
    import IETF_RFC_9110
    import Synchronization
    import Testing

    @Suite struct `Google.Calendar Client Tests` {}

    extension `Google.Calendar Client Tests` {
        @Test(
            arguments: [
                (origin: nil, address: "https://www.googleapis.com"),
                (origin: "https://calendar.example.com", address: "https://calendar.example.com"),
            ] as [(origin: String?, address: String)]
        )
        func `an inserted event is one request with its method, address, token and body`(origin: String?, address: String) async throws {
            // SAFETY: a Mutex, not an actor: it guards only short appends and reads of this record, none across an await; no atomic holds a collection.
            let asked = Mutex<[HTTP.Router.Request]>([])
            let network = HTTP.Client.answered { request in
                asked.withLock { $0.append(request) }
                return HTTP.Router.Response(status: .ok, headers: [], content: #"{"id":"e1"}"#.utf8.map(Byte.init(bitPattern:)))
            }
            let access = try IETF.RFC.`6750`.Bearer(token: "invented")
            let client =
                if let origin {
                    try Google.Calendar.client(access: access, origin: IETF.RFC.`3986`.URI(origin), over: network)
                } else {
                    try Google.Calendar.client(access: access, over: network)
                }

            let event = try await Google.Calendar.Path(Google.Calendar.API(over: client)).calendar("primary").events
                .create(.init(), .init(end: .init(date: .init(text: "2027-01-02")), start: .init(date: .init(text: "2027-01-01")), summary: "Holiday"))

            #expect(event.id == "e1")
            #expect(asked.withLock { $0.count } == 1)
            let request = try #require(asked.withLock { $0.first })
            #expect(request.method == .post)
            #expect(request.target.reference == address + "/calendar/v3/calendars/primary/events")
            #expect(request.headers[.authorization].map(\.text) == ["Bearer invented"])
            #expect(request.headers[.contentType].map(\.text) == ["application/json"])
            #expect(
                String(decoding: (request.content ?? []).map(\.bitPattern), as: UTF8.self)
                    == #"{"end":{"date":"2027-01-02"},"start":{"date":"2027-01-01"},"summary":"Holiday"}"#
            )
        }
    }
#endif
