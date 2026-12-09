package ca.cairn.carhms.application.services
import ca.cairn.carhms.domain.notifications.Notification
import java.time.Instant
import java.util.UUID

interface Transactions { fun <T> atomic(block: () -> T): T }
interface RequestLedger {
    fun get(key: String): RecordedRequest?
    fun save(key: String,value: RecordedRequest)
}
data class RecordedRequest(val fingerprint: String,val result: Any?)
fun interface PasswordHasher { fun hash(password: String): String }
fun interface EmailService { fun send(notification: Notification): Boolean }
fun interface WeatherService { fun forecast(meetingPoint: String,date: Instant): String? }
