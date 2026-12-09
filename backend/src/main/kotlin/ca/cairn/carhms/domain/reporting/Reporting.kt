package ca.cairn.carhms.domain.reporting
import ca.cairn.carhms.domain.*
import ca.cairn.carhms.domain.planning.*
import java.time.*

data class TrailUsage(val hikes: Int,val reservations: Int,val cancelled: Int)
class ReportingFacade(private val planning: PlanningFacade) {
    fun usage(trailId: String,from: LocalDate,to: LocalDate): TrailUsage {
        ensure(from <= to,"INVALID_PERIOD")
        val hikes=planning.all().filter { it.trail.ccnId == trailId && it.details.startsAt.atZone(ZoneId.of("America/Toronto")).toLocalDate() in from..to }
        return TrailUsage(hikes.size,hikes.filter { it.status != HikeStatus.CANCELLED }.sumOf { it.finishedReservations ?: it.confirmed },hikes.count { it.status == HikeStatus.CANCELLED })
    }
}
