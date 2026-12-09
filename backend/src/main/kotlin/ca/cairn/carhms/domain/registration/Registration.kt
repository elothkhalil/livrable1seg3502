package ca.cairn.carhms.domain.registration
import ca.cairn.carhms.domain.*
import java.time.Instant
import java.util.UUID

enum class RegistrationStatus { CONFIRMED, WAITLISTED, CANCELLED }
data class Registration(val id: UUID, val memberId: UUID, var requestedAt: Instant, var sequence: Long,
    var status: RegistrationStatus, var cancelledReason: String? = null) {
    fun cancel(reason: String) { status=RegistrationStatus.CANCELLED;cancelledReason=reason }
}
fun interface RegistrationFactory { fun create(memberId: UUID, at: Instant, sequence: Long, status: RegistrationStatus): Registration }
