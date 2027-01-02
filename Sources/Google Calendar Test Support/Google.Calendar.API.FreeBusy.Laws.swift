public import Google_Calendar

extension Google.Calendar.API.FreeBusy {
    public enum Laws {}
}

extension Google.Calendar.API.FreeBusy.Laws {
    public static func reads(_ call: Google.Calendar.API.FreeBusy.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Google.Calendar.API.FreeBusy.router)
    }
}
