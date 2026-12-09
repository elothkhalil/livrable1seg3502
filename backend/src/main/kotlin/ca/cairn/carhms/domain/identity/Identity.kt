package ca.cairn.carhms.domain.identity
import ca.cairn.carhms.domain.*
import java.util.UUID

enum class Role { VISITOR, HIKER, ADMIN, SYSTEM }
data class Principal(val memberId: UUID?, val role: Role) {
    val auditId: String get() = if(role == Role.SYSTEM) "SYSTEM" else memberId?.toString() ?: "ANONYMOUS"
}
fun interface CallerContext { fun current(): Principal }
class IdentityFacade(private val context: CallerContext) {
    fun principal() = context.current()
    fun authenticated(): UUID { val p=principal(); ensure(p.memberId != null, "UNAUTHENTICATED"); return p.memberId!! }
    fun admin() { ensure(principal().role == Role.ADMIN, "FORBIDDEN") }
    fun system() { ensure(principal().role == Role.SYSTEM, "FORBIDDEN") }
}
data class Account(val id: UUID, val memberId: UUID, val email: String, val passwordHash: String)
interface AccountRepository { fun byEmail(email: String): Account?; fun save(account: Account) }
fun interface AccountFactory { fun create(memberId: UUID, email: String, hash: String): Account }
