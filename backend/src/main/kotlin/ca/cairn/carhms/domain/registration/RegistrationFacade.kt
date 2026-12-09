package ca.cairn.carhms.domain.registration
import ca.cairn.carhms.domain.planning.*
import ca.cairn.carhms.domain.members.*
import java.time.Instant
import java.util.UUID

class RegistrationFacade(private val planning: PlanningFacade,private val members: MembersFacade,private val factory: RegistrationFactory) {
    fun join(hike: Hike,member: Member,now: Instant): Registration = hike.enqueue(member,now,factory,member.id.toString()).also { planning.save(hike) }
    fun withdraw(hike: Hike,id: UUID,member: UUID,now: Instant): List<Registration> =
        hike.withdraw(id,member,member.toString(),now) { members.get(it).eligible(hike.trail.difficulty) }.also { planning.save(hike) }
}
