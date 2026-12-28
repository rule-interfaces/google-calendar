import JSON
import JSON_Macros

extension Google.Calendar.Failure.Refusal {
    @Coded
    struct Content: JSON.Coded {
        var error: Google.Calendar.Failure.Explanation
    }
}
