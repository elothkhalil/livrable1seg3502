package ca.cairn.carhms.domain.trails
import ca.cairn.carhms.domain.*
import java.time.*

data class Season(val from: MonthDay, val through: MonthDay) {
    fun contains(date: LocalDate): Boolean { val d=MonthDay.from(date);return if(from <= through) d in from..through else d >= from || d <= through }
}
data class Trail(val ccnId: String, val name: String, val difficulty: Int, val permitted: Boolean, val meetingPoint: String,
    val asOf: Instant, val region: String = "NCR", val allYear: Boolean = true, val season: Season? = null) {
    init { ensure(ccnId.isNotBlank() && difficulty in 1..4,"INVALID_TRAIL") }
    fun permits(date: LocalDate) = region == "NCR" && permitted && (allYear || season?.contains(date) == true)
}
interface TrailRepository { fun get(ccnId: String): Trail? }
class TrailsFacade(private val repository: TrailRepository) {
    fun get(id: String) = repository.get(id) ?: throw DomainViolation("TRAIL_UNAVAILABLE")
}
