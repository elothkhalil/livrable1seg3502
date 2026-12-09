package ca.cairn.carhms.contracts.steps
import ca.cairn.carhms.domain.*
import ca.cairn.carhms.domain.identity.*
import ca.cairn.carhms.domain.members.*
import ca.cairn.carhms.domain.trails.*
import ca.cairn.carhms.domain.planning.*
import ca.cairn.carhms.domain.registration.*
import ca.cairn.carhms.domain.notifications.*
import ca.cairn.carhms.application.services.*
import ca.cairn.carhms.application.usecases.implementation.CairnApplication
import java.time.*
import java.util.UUID
import java.util.concurrent.locks.ReentrantLock
import kotlin.concurrent.withLock

/** Transactional in-memory doubles only. No production persistence or factory implementation. */
class ContractWorld {
    val memberId=UUID.randomUUID();val organizerId=UUID.randomUUID();val hikeId=UUID.randomUUID()
    var instant=Instant.parse("2026-11-01T12:00:00Z")
    val clock=object: Clock() { override fun getZone()=ZoneId.of("America/Toronto");override fun withZone(zone: ZoneId)=this;override fun instant()=instant }
    val callers=ThreadLocal.withInitial { Principal(memberId,Role.HIKER) }
    var actor: Principal get()=callers.get();set(value){callers.set(value)}
    val memberStore=linkedMapOf<UUID,Member>();val invitationStore=linkedMapOf<String,Invitation>();val accountStore=linkedMapOf<String,Account>()
    val hikeStore=linkedMapOf<UUID,Hike>();val trailStore=linkedMapOf<String,Trail>();val notificationStore=linkedMapOf<UUID,Notification>()
    val ledgerStore=linkedMapOf<String,RecordedRequest>();val eventStore=mutableListOf<DomainEvent>();val sent=mutableListOf<Notification>()
    var mailAvailable=true;var forecast: String?=null;var weatherFails=false;var failPublish=false
    var createdMembers=0;var createdHikes=0;var createdRegistrations=0
    val lock=ReentrantLock()
    val tx=object: Transactions {
        override fun <T> atomic(block: ()->T): T = lock.withLock {
            val ms=memberStore.mapValues { (_,m)->m.copy(waivers=m.waivers.toMutableList()) }
            val inv=invitationStore.mapValues { (_,i)->i.copy() };val acc=accountStore.toMap()
            val hs=hikeStore.mapValues { (_,h)->h.copy(registrations=h.registrations.map { it.copy() }.toMutableList(),transitions=h.transitions.toMutableList()) }
            val ns=notificationStore.mapValues { (_,n)->n.copy() };val ls=ledgerStore.toMap();val es=eventStore.toList()
            try { block() } catch(t: Throwable) {
                memberStore.clear();memberStore.putAll(ms);invitationStore.clear();invitationStore.putAll(inv);accountStore.clear();accountStore.putAll(acc)
                hikeStore.clear();hikeStore.putAll(hs);notificationStore.clear();notificationStore.putAll(ns);ledgerStore.clear();ledgerStore.putAll(ls)
                eventStore.clear();eventStore.addAll(es);throw t
            }
        }
    }
    val members=MembersFacade(object: MemberRepository {
        override fun get(id: UUID)=memberStore[id];override fun byEmail(email: String)=memberStore.values.find { it.email == email }
        override fun save(member: Member){memberStore[member.id]=member}
    },object: InvitationRepository { override fun get(code: String)=invitationStore[code];override fun save(invitation: Invitation){invitationStore[invitation.code]=invitation} },
        MemberFactory { email,profile-> createdMembers++;Member(UUID.randomUUID(),email,profile) })
    val planning=PlanningFacade(object: HikeRepository { override fun get(id: UUID)=hikeStore[id];override fun all()=hikeStore.values.toList();override fun save(hike: Hike){hikeStore[hike.id]=hike} },
        HikeFactory { organizer,trail,details->createdHikes++;Hike(UUID.randomUUID(),organizer,trail,details) })
    val notifications=NotificationsFacade(object: NotificationRepository {
        override fun all()=notificationStore.values.toList();override fun save(value: Notification){notificationStore[value.id]=value}
    },NotificationFactory { key,hike,member,kind,body-> Notification(UUID.randomUUID(),key,hike,member,kind,body) })
    val app=CairnApplication(IdentityFacade(CallerContext { actor }),members,planning,TrailsFacade(object: TrailRepository { override fun get(ccnId: String)=trailStore[ccnId] }),
        RegistrationFacade(planning,members,RegistrationFactory { member,at,seq,status->createdRegistrations++;Registration(UUID.randomUUID(),member,at,seq,status) }),notifications,
        object: AccountRepository { override fun byEmail(email: String)=accountStore[email];override fun save(account: Account){accountStore[account.email]=account} },
        AccountFactory { member,email,hash->Account(UUID.randomUUID(),member,email,hash) },PasswordHasher { "TEST-HASH-NOT-A-PRODUCTION-HASHER" },
        tx,object: RequestLedger { override fun get(key: String)=ledgerStore[key];override fun save(key: String,value: RecordedRequest){ledgerStore[key]=value} },
        EventPublisher { if(failPublish) throw DomainViolation("PUBLISH_FAILED");eventStore.add(it) },
        EmailService { if(mailAvailable){sent.add(it.copy());true}else false },WeatherService { _,_->if(weatherFails) throw IllegalStateException("weather unavailable") else forecast },clock)
    fun profile(skill: Int=2,birth: LocalDate=LocalDate.of(1990,1,1))=MemberProfile("Membre","6135550100","Ottawa",birth,EmergencyContact("Urgence","6135550199"),skill)
    fun snapshot(): String = listOf(memberStore,invitationStore,accountStore,hikeStore,notificationStore,ledgerStore,eventStore).joinToString("\n")
    fun base() {
        val chef=Member(organizerId,"chef@example.org",profile(4),certification=Certification("CHEF",LocalDate.of(2026,1,1),LocalDate.of(2027,12,31),4))
        memberStore[organizerId]=chef;memberStore[memberId]=Member(memberId,"member@example.org",profile())
        val trail=Trail("CCN-1","Sentier A",2,true,"Départ Ottawa",instant)
        trailStore[trail.ccnId]=trail
        hikeStore[hikeId]=Hike(hikeId,organizerId,trail,HikeDetails("Randonnée A","Description",instant.plusSeconds(172800),120,instant.plusSeconds(86400),2))
        invitationStore["INV-1"]=Invitation("INV-1",null)
    }
}
