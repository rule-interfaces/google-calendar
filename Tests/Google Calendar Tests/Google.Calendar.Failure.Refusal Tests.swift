import Byte
import Google_Calendar
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import Testing

@Suite struct `Google.Calendar.Failure.Refusal Tests` {}

extension `Google.Calendar.Failure.Refusal Tests` {
    static func answering(_ status: HTTP.Status, _ body: String) -> Google.Calendar.Path {
        Google.Calendar.Path(
            Google.Calendar.API(sending: { _ in
                HTTP.Router.Response(status: status, headers: [], content: [Byte](utf8: body))
            })
        )
    }

    @Test
    func `a refusal keeps Google's code, status, words and details`() async {
        let calendar = Self.answering(
            .notFound,
            """
            {"error": {"code": 404, "message": "Resource not found (resource=c).", "status": "NOT_FOUND",
                       "details": [{"@type": "type.googleapis.com/google.rpc.ErrorInfo"}]}}
            """
        )
        await #expect {
            try await calendar.calendar("c").delete()
        } throws: { error in
            guard case Google.Calendar.Failure.refused(.notFound, let explanation?) = error else { return false }
            return explanation.code == 404 && explanation.status == "NOT_FOUND"
                && explanation.message == "Resource not found (resource=c)." && explanation.details?.count == 1
        }
    }

    @Test
    func `a refusal that is no JSON keeps its status`() async {
        await #expect(throws: Google.Calendar.Failure.refused(.badGateway, nil)) {
            try await Self.answering(.badGateway, "<html>").calendar("c").delete()
        }
    }

    @Test
    func `a refusal is written as Google writes it and read back`() throws {
        let refusal = Google.Calendar.Failure.Refusal()
        let failure = Google.Calendar.Failure.refused(.conflict, .init(code: 409, message: "Exists.", status: "ALREADY_EXISTS"))
        var response = HTTP.Router.Response(status: .ok, headers: [], content: nil)
        try refusal.serialize(failure, into: &response)
        #expect(response.status == .conflict)
        #expect(try refusal.parse(&response) == failure)
    }
}

extension `Google.Calendar.Failure.Refusal Tests` {

    @Test
    func `a refusal inside a list keeps Google's explanation`() throws {
        var response = HTTP.Router.Response(
            status: .badRequest,
            headers: [],
            content: [Byte](utf8: #"[{"error": {"code": 400, "message": "Bad query.", "status": "INVALID_ARGUMENT"}}]"#)
        )
        let failure = try Google.Calendar.Failure.Refusal().parse(&response)
        #expect(failure == .refused(.badRequest, .init(code: 400, message: "Bad query.", status: "INVALID_ARGUMENT")))
    }
}
