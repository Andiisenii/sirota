# Sirota — Database (Supabase / PostgreSQL)

Skema e bazës së të dhënave për platformën LMS **Sirota**: trajnime kibernetike
për punonjës, prindër, mësues dhe fëmijë (6–14 vjeç).

| | |
|---|---|
| DB | PostgreSQL 15+ (Supabase) |
| Skema | `public` |
| Skedarët | `db/001_schema.sql`, `db/002_rls.sql`, `db/003_seed.sql` |
| Klienti | Flask + `supabase-py` (`supabase==2.7.4`) |
| Gjuhët | `sq` (shqip), `en` (anglisht), `mk` (makedonisht) |

---

## 1. Si zbatohet

**Rendi është i rëndësishëm: `001` → `002` → `003`.**

### A. Supabase SQL Editor (më e rekomanduar)
1. Hape projektin → **SQL Editor** → **New query**.
2. Ngjit përmbajtjen e `db/001_schema.sql` → **Run** (Ctrl+Enter).
3. Pastaj `db/002_rls.sql` → **Run**.
4. Pastaj `db/003_seed.sql` → **Run**.
5. Skriptet janë idempotente: mund të ekzekutohen më shumë se një herë.

> Skriptet ekzekutohen me rol `postgres`, i cili ka `BYPASSRLS` — prandaj funksionet
> ndihmës të RLS-it (të cilat i lexojnë `profiles` pa ciklim) funksionojnë si duhet.

### B. psql (terminal)
```bash
# variablet nga .env
set -a && source .env && set +a

psql "$SUPABASE_DB_URL" -v ON_ERROR_STOP=1 -f db/001_schema.sql
psql "$SUPABASE_DB_URL" -v ON_ERROR_STOP=1 -f db/002_rls.sql
psql "$SUPABASE_DB_URL" -v ON_ERROR_STOP=1 -f db/003_seed.sql
```
`SUPABASE_DB_URL` (formati `postgresql://postgres.<projekt>:<kyç>@aws-0-<reg>.pooler.supabase.com:5432/postgres`)
e gjen në **Project Settings → Database → Connection string**.

### C. Verifikim pas zbatimit
```sql
-- a) të 20 tabelat me RLS aktiv?
select tablename, rowsecurity from pg_tables
 where schemaname = 'public' order by 1;

-- b) listi i politikave
select tablename, policyname, cmd, roles from pg_policies
 where schemaname = 'public' order by tablename, policyname;

-- c) funksionet ndihmës (prosecdef = true => SECURITY DEFINER)
select proname, prosecdef, proconfig from pg_proc
 where pronamespace = 'public'::regnamespace and proname like 'public.%'
    or pronamespace = 'public'::regnamespace
      and proname in ('is_platform_admin','is_org_admin','current_role',
                      'current_org_id','same_org','org_admin_of','voucher_org');
```

### D. Krijimi i llogarive të para (seed nuk i krijon)
Seed-i nuk krijon përdorues në `auth.users` (kjo është e domosdoshme me `supabase.auth.admin`).
Profilet krijohen nga aplikacioni me **service key**:

```python
supabase.auth.admin.create_user({
    "email": email, "password": password, "email_confirm": True,
    "user_metadata": {"full_name": emri, "organization_id": org_id},
})
# pastaj profili:
supabase.table("profiles").insert({
    "id": user.id, "full_name": emri, "email": email,
    "role": "learner", "organization_id": org_id, "locale": "sq",
})
```
Vërejtje: me **anon key** përdoruesi mund të krijojë vetëm rreshtin e vet me `role='learner'`
(política `profiles_insert` + triggeri `profiles_guard`).

---

## 2. Tabelat

| # | Tabela | Për çfarë |
|---|---|---|
| 1 | `organizations` | Klientët dhe sponsorët e kursit. `seats_total`/`seats_used` = kapaciteti dhe përdorimi i licencës. `is_sponsor=true` për sponsorët. |
| 2 | `profiles` | Profili i çdo përdoruesi (lidhet me `auth.users`). Roli: `learner` / `org_admin` / `platform_admin`. `organization_id` e vendos organizatën. |
| 3 | `courses` | Kurset trajnuese (audienca, niveli, kohëzgjatja). `is_published=false` e mban jashtë katalogut publik. |
| 4 | `course_translations` | Titulli/përmbledhja e kursit në `sq`/`en`/`mk`. Një rresht për `(kurs, gjuhë)`. |
| 5 | `modules` | Modulet brenda kursit (5 për kursin standard). Renditja me `sort_order`. |
| 6 | `module_translations` | Titulli dhe hyrja e modulit në tri gjuhë. |
| 7 | `lessons` | Leksionet brenda modulit. `content_status` (`draft`/`review`/`published`), `passing_score`, `duration_min`, `is_kids`. |
| 8 | `lesson_translations` | Teksti i leksionit në tri gjuhë (`body_md`, `objectives_md`). `updated_at` mbahet nga triggeri. |
| 9 | `quiz_questions` | Pyetjet e kuizit për leksion. `type` (single/multi/scenario/true_false), `points`. `explanation_key` = përgjigjja e shkruar. |
| 10 | `quiz_question_translations` | Teksti i pyetjes në tri gjuhë (`prompt`, `scenario_md`, `explanation`). |
| 11 | `quiz_options` | Opsionet e përgjigjes. `is_correct` është **të fshehur nga klientët** (privilegje kolone). |
| 12 | `quiz_option_translations` | Etiketa e opsionit në tri gjuhë. |
| 13 | `enrollments` | Regjistrimi i përdoruesit në kurs. `source` (`free`/`sponsor`/`purchase`), `sponsor_org_id`, `expires_at`. Unike për `(user_id, course_id)`. |
| 14 | `lesson_progress` | Progresi për leksion: `last_position`, `completed_at`, `score`, `attempts`. PK `(user_id, lesson_id)`. |
| 15 | `quiz_attempts` | Përpjekjet e kuizit me `score`, `passed`, `answers` (jsonb). Regjistri bëhet nga serveri. |
| 16 | `certificates` | Certifikatat e lëshuara: `code` (kod i printuar), `verify_slug` (URL verifikimi), `status` (`valid`/`revoked`/`expired`), `hash`. |
| 17 | `orders` | Porositë: `certificates` / `audit_pack` / `seats`, me `status`, `invoice_no`, `provider_ref`. |
| 18 | `vouchers` | Kuponat e regjistrimit: `code`, `quantity`, `used_count`, `expires_at`. |
| 19 | `voucher_redemptions` | Kush e përdor kuponin. Unike për `(voucher_id, user_id)`. |
| 20 | `audit_events` | Regjistri i auditit — **vetëm INSERT**. `prev_hash`/`hash` për zinxhirin e provueshmërisë. |

---

## 3. Marrëdhëniet kryesore

```
organizations ──┬──< profiles              (organization_id → set null)
                ├──< enrollments            (organization_id / sponsor_org_id → set null)
                ├──< orders                 (organization_id → set null)
                ├──< vouchers               (organization_id → cascade)
                └──< certificates            (organization_id / sponsor_org_id → set null)

auth.users ─────┬──< profiles                (id → cascade)
                ├──< enrollments            (user_id → cascade)
                ├──< lesson_progress        (user_id → cascade)
                ├──< quiz_attempts          (user_id → cascade)
                ├──< certificates           (user_id → cascade)
                └──< voucher_redemptions    (user_id → cascade)

courses ──< modules ──< lessons ──┬──< lesson_translations
   │         │           │         ├──< quiz_questions ──< quiz_options
   │         │           │         │        │                    │
   │         │           │         └──< quiz_question_translations
   │         │           └──< quiz_attempts, lesson_progress
   │         └──< module_translations
   └──< course_translations
   └──< enrollments, certificates

vouchers ──< voucher_redemptions
```

**Shënime për kufizimet:**
- `on delete cascade` — fshirja e prindit fshijen edhe fëmijët (përmbajtja, kuizi, progresi).
- `on delete set null` — rreshti mbahet, lidhja zero (organizata, sponsori).
- `on delete restrict` — `certificates.course_id`: kursi nuk fshihet me certifikata të lëshuara.
- `vouchers.created_by` është `uuid` **pa FK** (sipas specifikimit) — lidhet logjikisht me `auth.users(id)`.
- `certificates.hash` llogaritet nga aplikacioni (jo nga triggeri) që të mbahet i njëjtë me PDF-in e gjeneruar.

---

## 4. Politikat RLS

RLS është **i detyrueshëm në nivel DB** — filtrimet në kod janë vetëm lehtësi për UI-në,
jo burik i sigurisë. Të 20 tabelat kanë `ENABLE ROW LEVEL SECURITY`.

### 4.1 Funksionet ndihmës (të gjitha `SECURITY DEFINER`, `search_path = public, pg_temp`)

| Funksioni | Kthen | Përdorimi |
|---|---|---|
| `public.current_role()` | `text` | Roli i përdoruesit aktual (`anon` nëse s'ka profil). Shikon edhe rolin e sesionit (`service_role`/`postgres` → `platform_admin`). |
| `public.is_platform_admin()` | `boolean` | A është `platform_admin`. |
| `public.is_org_admin()` | `boolean` | A është `org_admin`. |
| `public.current_org_id()` | `uuid` | Organizata e përdoruesit aktual. |
| `public.same_org(user uuid)` | `boolean` | A i takon përdoruesi i dhënë të njëjtit organizim. |
| `public.org_admin_of(org uuid)` | `boolean` | A është admin i asaj organize. |
| `public.course_published(course uuid)` | `boolean` | Kursi është i publikuar. |
| `public.module_visible(module uuid)` | `boolean` | Moduli i një kursi të publikuar. |
| `public.lesson_visible(lesson uuid)` | `boolean` | Leksioni i publikuar (`content_status='published'` + kursi publik). |
| `public.question_visible(question uuid)` | `boolean` | Pyetja e një leksioni të publikuar. |
| `public.option_visible(option uuid)` | `boolean` | Opsioni i një pyetjeje të publikueshme. |
| `public.voucher_org(voucher uuid)` | `uuid` | Organizata e kupont. |
| `public.can_create_learner_profile(id uuid, email text)` | `boolean` | Lejon krijimin e profilit vetëm për një përdorues të ri të `auth.users` që nuk ka ende profil (politika e regjistrimit). |

### 4.2 Politikat sipas tabelës

| Tabela | Lexi | Shkrimi |
|---|---|---|
| `profiles` | vetëm rreshti i vet; `org_admin` → përdoruesit e të njëjtit org (via `same_org`); `platform_admin` → të gjitha | Përdoruesi editon vetëm veten; insert vetëm `role='learner'` (një politikë për `anon` lejon regjistrimin e përdoruesit të ri në `auth.users`, shih `can_create_learner_profile`); delete veten ose admini. |
| `organizations` | **publik** (katalog + sponsorë) | Shkrim vetëm `org_admin` i asaj orgje ose `platform_admin`. |
| `courses` | publik për `is_published=true` | Shkrim vetëm `platform_admin`. |
| `course_translations` | publik për kurs të publikuar | Shkrim vetëm `platform_admin`. |
| `modules` | publik për kurs të publikuar | Shkrim vetëm `platform_admin`. |
| `module_translations` | publik për modul të publikuar | Shkrim vetëm `platform_admin`. |
| `lessons` | publik për `content_status='published'` + kurs publik | Shkrim vetëm `platform_admin`. |
| `lesson_translations` | publik për leksion të publikuar | Shkrim vetëm `platform_admin`. |
| `quiz_questions` | publik për leksion të publikuar | Shkrim vetëm `platform_admin`. |
| `quiz_question_translations` | publik për pyetje të publikueshme | Shkrim vetëm `platform_admin`. |
| `quiz_options` | publik për pyetje të publikueshme | Shkrim vetëm `platform_admin`. |
| `quiz_option_translations` | publik për opsion të publikueshëm | Shkrim vetëm `platform_admin`. |
| `enrollments` | pronari (`auth.uid()=user_id`), `org_admin` i orgjeve (`organization_id`/`sponsor_org_id`), `platform_admin` | Insert: veten vetëm me `source='free'` dhe me `organization_id` që është organizata e vet (s'ka abuzim me vende seansi); adminët mund të krijojnë çdo lloj. Update: vetëm adminët (shtrirja e afatit = punë e serverit). Delete: veten ose adminët. |
| `lesson_progress` | pronari, `org_admin` (përdoruesit e orgjes), `platform_admin` | User-i shkruan vetëm rreshtin e vet. |
| `quiz_attempts` | pronari, `org_admin`, `platform_admin` | Insert: përdoruesi krijon përpjekje bosh (`passed=false`, `score is null`) — rezultatin e vendos serveri. Update/delete: vetëm `platform_admin`. |
| `certificates` | pronari, `org_admin`, `platform_admin` | Insert/update/delete: vetëm `platform_admin` (lëshimi/revokimi bëhet nga serveri me service key). |
| `orders` | `org_admin` i asaj orgje, `platform_admin` | Shkrim i kufizuar te adminët e orgjes. |
| `vouchers` | `org_admin` i asaj orgje, `platform_admin` | Shkrim i kufizuar te adminët e orgjes. |
| `voucher_redemptions` | pronari, `org_admin` i orgjes së kupontit, `platform_admin` | Insert: përdoruesi e kthen kuponin vetë; limiti kontrollohet nga triggeri. Delete: vetëm `platform_admin`. |
| `audit_events` | vetëm `platform_admin` (lexi) | **Vetëm INSERT** — asnjë politikë UPDATE/DELETE + `REVOKE` + trigger append-only. |

### 4.3 Mbrojtje shtesë (përveç politikave)

1. **Përgjigjet e kuizit nuk dalin nga klienti.** `quiz_options.is_correct` dhe
   `quiz_questions.explanation_key` janë të hequra nga privilegjit e `anon`/`authenticated`
   (privilegje kolone). Kodi e lexon përgjigjen me **service key** (server-side) dhe i kthen
   vetëm opsionet pa shënuar cilin është i saktë.
2. **Roli nuk ngjitet vetë.** Triggeri `profiles_guard` ndalon ndryshimin e `role`
   për çdo rol përveç `platform_admin`/service key.
3. **Organizatat sponsor nuk “u futen” vetë.** Ndarja në një org me `is_sponsor=true`
   kërkon leje administratori (triggeri `profiles_guard`).
4. **Kuponi nuk kapërcehet.** Triggeri `voucher_guard` e bllokon kredibilitetin dhe e
   rrit `used_count` vetëm pasi kalon.
5. **Audit vetëm-append.** Triggeri `audit_events_append_only` e ndalon UPDATE/DELETE
   për çdo rol, përfshi `service_role` (edhe pse kalon RLS, nuk ka privilegj UPDATE/DELETE).
   Vetëm pronari i bazës (`postgres` në SQL Editor) mund ta korrigjë një regjistër të gabuar.
6. **Vetëm një regjistrim për kurs/përdorues** — kufizime `UNIQUE`, jo vetëm logjikë në kod.
7. **`seats_used` mbahet në sinkron** me triggerin `sync_org_seats`.

---

## 5. Shembuj pyetjesh (të dyja do t'i bëjë aplikacioni)

### 5.1 Listimi i leksioneve me përkthim sipas gjuhës
```sql
select
    m.sort_order                                   as module_no,
    m.id                                           as module_id,
    l.slug                                         as lesson_slug,
    l.duration_min,
    l.passing_score,
    lt.title                                       as lesson_title,
    lt.body_md                                     as lesson_body,
    mt.title                                       as module_title
from public.lessons l
join public.modules m  on m.id = l.module_id
join public.courses  c  on c.id = m.course_id
left join public.lesson_translations lt
       on lt.lesson_id = l.id and lt.lang = :lang   -- 'sq' | 'en' | 'mk'
left join public.module_translations mt
       on mt.module_id = m.id and mt.lang = :lang
where c.slug = :course_slug
  and l.content_status = 'published'
order by m.sort_order, l.sort_order;
```
*Me anon key* kjo pyetje kthen rezultat vetëm nëse kursi është i publikuar dhe leksionet
janë `published` — përndryshe rreshtat duken, por pa përmbajtje (politikat e RLS).
*Me service key* shfaqen gjithçka (p.sh. për panelin e adminit).

### 5.2 Progresi i përdoruesit
```sql
-- a) përparimi sipas kursit
select
    c.slug,
    count(*)                                        as lessons_total,
    count(*) filter (where lp.completed_at is not null) as lessons_done,
    round(100.0 * count(*) filter (where lp.completed_at is not null)
          / nullif(count(*), 0), 1)                 as percent
from public.lesson_progress lp
join public.lessons l on l.id = lp.lesson_id
join public.modules m on m.id = l.module_id
join public.courses c on c.id = m.course_id
where lp.user_id = auth.uid()
group by c.slug
order by c.slug;

-- b) ku ku ndaloi saktësisht (pozicioni i fundit)
select
    m.sort_order as module_no,
    l.slug       as lesson_slug,
    lp.last_position,
    lp.score,
    lp.attempts,
    lp.completed_at
from public.lesson_progress lp
join public.lessons l  on l.id = lp.lesson_id
join public.modules m  on m.id = l.module_id
where lp.user_id = auth.uid()
order by m.sort_order, l.sort_order;

-- c) certifikatat e mia
select code, verify_slug, issued_at, expires_at, status, score
from public.certificates
where user_id = auth.uid()
order by issued_at desc;
```
Pyetjet (a) dhe (b) kthejnë vetëm rreshtat e përdoruesit aktiv: RLS e filtron edhe nëse
kodi ka gabim (`auth.uid() = user_id`).

### 5.3 Pyetje shtesë të dobishme
```sql
-- Verifikimi publik i një certifikate (bëhet nga serveri me service key)
select code, verify_slug, status, issued_at, expires_at, score,
       (select ct.title from public.course_translations ct
         where ct.course_id = c.course_id and ct.lang = 'sq') as course_title
from public.certificates c
where c.code = :code or c.verify_slug = :verify_slug;

-- Raport për organizatën (org_admin ose platform_admin)
select p.full_name, count(*) filter (where lp.completed_at is not null) as done,
       count(*) as lessons
from public.profiles p
left join public.lesson_progress lp on lp.user_id = p.id
where p.organization_id = auth.uid()::text  -- ose :org_id për platform_admin
group by p.id, p.full_name;

-- Kuizet për një leksion (serveri, me service key — për të vlerësuar)
select q.id, q.type, q.points, qt.prompt, o.id as option_id, ot.label
from public.quiz_questions q
left join public.quiz_question_translations qt on qt.question_id = q.id and qt.lang = :lang
left join public.quiz_options o on o.question_id = q.id
left join public.quiz_option_translations ot on ot.option_id = o.id and ot.lang = :lang
where q.lesson_id = :lesson_id
order by q.sort_order, o.sort_order;
```

---

## 6. Konventimet për kodin Flask

| Çështja | Vendimi |
|---|---|
| Klienti Supabase | `create_client(SUPABASE_URL, SUPABASE_ANON_KEY)` për kërkesat e përdoruesit; `SUPABASE_SERVICE_KEY` për veprimet e serverit (lëshim certifikatesh, vlerësim kuizi, verifikim publik). |
| Autentikim | Supabase Auth; pas `sign_in_with_password`, çdo kërkesë përdor `access_token` e përdoruesit → JWT-i vendos `auth.uid()` në DB. |
| RLS | Nuk bëhet filtrim manual në Python për tabelat e përdoruesit — RLS e bën vetë. Filtrimi manual është vetëm për UI-në (p.sh. të fshehë kolonën `is_correct`). |
| **Kujdes: service key e shkarkon RLS-në** | Klienti me `SUPABASE_SERVICE_KEY` kalon çdo politikë (BYPASSRLS). Për kërkesat që i takojnë përdoruesit, rekomandohet të përdoret **JWT-ja e përdoruesit** me klientin anon — atëherë RLS-i bëhet porta efektive. Me `service key`, kontrolli i autorizimit mbahet vetëm në kodin e serverit. |
| Gjuha | `lang` në `sq`/`en`/`mk`; kolonat e përkthimeve zgjidhen me `left join ... and lt.lang = :lang`. |
| Idempotencia | Të gjitha skriptet e DB-së janë idempotente; mund të rikthehen pas një ndryshimi. |
| Përmbajtja | Leksionet zbresin në `content_status='draft'`; kursi nuk publikohet parai kur përmbajtja të jetë shqyrtouar (shih komentin në fund të `003_seed.sql`). |

---

## 7. Vendime që kërkojnë konfirmim nga Andi

1. **Verifikimi publik i certifikatës** — tani RLS e lejon leximin e `certificates` vetëm
   pronarit/adminit; faqja publike e verifikimit duhet të përdorë `SUPABASE_SERVICE_KEY`
   nga serveri (jo nga browseri). Nëse do lexim direkt nga browseri, duhet shtuar një
   politikë `to anon` + privilegje kolone (`code`, `verify_slug`, `status`, `expires_at`…)
   dhe `pdf_path`/`hash` duhet të mbeten të fshehura.
2. **Fusha e `invoice_email`** — aktualisht e lexueshme nga këdo (organizimet janë publike
   për katalogun). Nëse nuk duhet publike, zgjidhet me ndarje në tabelë private ose me
   `GRANT`-e të kufizuara.
3. **Kuizet dhe përgjigjet** — `is_correct`/`explanation_key` janë të padukshme për klientët,
   prandaj vlerësimi i kuizit duhet bërë nga serveri me service key. Nëse dëshiron
   vlerësim në browser, duhet ndryshuar modeli (p.sh. hash i përgjigjes së nënshkruar).
4. **Plan tarifor** — `organizations.plan` është tekst i lirë (`free`, `sponsor`, …);
   shtoni `check` kur të caktohen paketat reale.
5. **`vouchers.created_by`** — mbetet pa FK; të konfirmohet nëse dëshirohet lidhja me `auth.users`.
6. **`organizations.seats_used`** — llogaritet automatikisht nga triggri si numri i
   regjistrimeve të aktivizuara; nëse "vende seansi" ka kuptim tjetër (p.sh. vetëm kurset
   e sponsorizuar), rregulli duhet përshtatuar.
7. **Të drejtat e `auth.users`** — nuk është vendosur asnjë trigger mbi `auth.users`
   për krijimin e profilit; aktualisht profili krijohet nga aplikacioni me service key.
8. **Forcimi i RLS për pronarin** — nuk përdoret `FORCE ROW LEVEL SECURITY` (do të
   bllokonte triggerët `SECURITY DEFINER`). Mund të aktivizohet pasi të konfirmohet se
   `postgres` ka `BYPASSRLS` (kontroll: `select rolname, rolbypassrls from pg_roles`).
9. **Cili klient përdor aplikacioni** — sot `services/progress.py`, `lessons.py`,
   `content.py` dhe `routes/public.py` përdorin `SUPABASE_SERVICE_KEY`, pra RLS nuk
   aktivizohet për këto rrugë (kontrolli mbahet në kod). Për ta bërë RLS-in portën
   efektive, kërkesat e përdoruesit duhet të bëhen me JWT-në e përdoruesit
   (`Authorization: Bearer <access_token>`) me klientin anon — atëherë `auth.uid()`
   dhe `current_role()` janë të sakta dhe politikat e pronarit zbatohen vetë.
   Kjo kërkon edhe që klienti i anon të mos mbajë sesionin e një përdoruesi tjetër
   (klienti është i vetëm — me një sesion të vetëm, kërkesat e përdoruesve të tjerë
   do të shfaqeshin me token-in e fundit).
