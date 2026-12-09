package ca.cairn.carhms.domain
import java.time.Instant
import java.util.UUID

class DomainViolation(val code: String) : RuntimeException(code)
fun ensure(test: Boolean, code: String) { if (!test) throw DomainViolation(code) }
data class DomainEvent(val kind: String, val aggregateId: String, val actor: String, val at: Instant, val details: String = "")
fun interface EventPublisher { fun publish(event: DomainEvent) }
