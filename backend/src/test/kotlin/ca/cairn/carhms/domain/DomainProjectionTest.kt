package ca.cairn.carhms.domain

import ca.cairn.carhms.contracts.steps.ContractWorld
import ca.cairn.carhms.domain.planning.HikeStatus
import ca.cairn.carhms.domain.registration.Registration
import ca.cairn.carhms.domain.registration.RegistrationStatus
import ca.cairn.carhms.domain.reporting.ReportingFacade
import ca.cairn.carhms.domain.trails.Season
import org.junit.jupiter.api.Assertions.*
import org.junit.jupiter.api.Test
import java.time.LocalDate
import java.time.MonthDay
import java.util.UUID

class DomainProjectionTest {
    @Test fun `a winter season can cross New Year`() {
        val winter=Season(MonthDay.of(10,1),MonthDay.of(4,30))
        assertTrue(winter.contains(LocalDate.of(2027,1,15)))
        assertTrue(winter.contains(LocalDate.of(2026,10,1)))
        assertFalse(winter.contains(LocalDate.of(2027,6,1)))
    }
    @Test fun `report counts reservations instead of attendance and excludes cancelled reservations`() {
        val w=ContractWorld();w.base();val h=w.planning.get(w.hikeId)
        h.registrations.add(Registration(UUID.randomUUID(),w.memberId,w.instant,1,RegistrationStatus.CONFIRMED))
        val cancelled=h.copy(id=UUID.randomUUID(),status=HikeStatus.CANCELLED,registrations=h.registrations.map { it.copy() }.toMutableList())
        w.hikeStore[cancelled.id]=cancelled
        val report=ReportingFacade(w.planning).usage("CCN-1",LocalDate.of(2026,11,3),LocalDate.of(2026,11,3))
        assertEquals(2,report.hikes);assertEquals(1,report.reservations);assertEquals(1,report.cancelled)
        assertEquals(0,ReportingFacade(w.planning).usage("CCN-1",LocalDate.of(2026,12,1),LocalDate.of(2026,12,2)).hikes)
    }
    @Test fun `finished events preserve their historical reservation snapshot`() {
        val w=ContractWorld();w.base();val h=w.planning.get(w.hikeId)
        h.registrations.add(Registration(UUID.randomUUID(),w.memberId,w.instant,1,RegistrationStatus.CONFIRMED))
        h.finish(h.details.startsAt)
        assertEquals(HikeStatus.FINISHED,h.status);assertEquals(1,h.finishedReservations)
        assertEquals(listOf(HikeStatus.CLOSED,HikeStatus.FINISHED),h.transitions.map { it.after })
        h.registrations.first().cancel("fixture simulating later administrative alteration")
        assertEquals(1,ReportingFacade(w.planning).usage("CCN-1",LocalDate.of(2026,11,3),LocalDate.of(2026,11,3)).reservations)
    }
    @Test fun `reversed report interval is rejected`() {
        val w=ContractWorld();w.base()
        assertEquals("INVALID_PERIOD",assertThrows(DomainViolation::class.java) {
            ReportingFacade(w.planning).usage("CCN-1",LocalDate.of(2026,11,4),LocalDate.of(2026,11,3))
        }.code)
    }
}
