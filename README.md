# Sirota

**Platformë LMS për trajnime të sigurisë kibernetike** — shqip, maqedonisht, anglisht.
Kurse të shkurtra (tekst + kuiz me skenarë realë) dhe certifikatë të verifikueshme me QR.

> Statusi: **5 dhjetor 2026**. Faqja publike, katalogu, zona e mësimit (kurs → leksion →
> kuiz → progres), provimi i certifikimit, paneli i adminit (përmbajtje, përdorues,
> certifikatat, provimet, mesazhet, **organizatat**), paneli i organizatës, certifikatat
> PDF me QR dhe skema e databazës janë gati dhe të verifikuara live.

---

## Teknologjia

| Shtresa | Zgjedhja | Arsyeja |
|---|---|---|
| Backend | Flask (app factory + blueprints) | i njohur, i testuar, i shpejtë |
| Databaza | Supabase (Postgres + Auth + Storage) | RLS i detyruar, izolim tenant-i në DB |
| Faqet | Jinja2 (server-rendered) + JS i lehtë | faqe të lehta → punojnë me internet të dobët |
| Dizajni | CSS i personalizuar + Nunito/IBM Plex | pa framework, pa fontet nga interneti |
| PDF | ReportLab + DejaVuSans (në repo) | shkronjat sq/mk/en dalin saktë në Linux |

## Struktura

```
Sirota/
├── app.py                  # app factory, blueprints, error handlers
├── config.py               # konfigurimi nga .env
├── i18n.py                 # sq / en / mk (të gjitha tekstet e ndërfaqes)
├── routes/
│   ├── public.py           # landing, katalog, kurs, verifikim, /lang/<code>
│   ├── auth.py             # hyrje, regjistrim, dalje
│   ├── app_user.py         # /app — kurset, leksionet, kuizet, progresi, certifikatat
│   └── admin.py            # /admin — CRUD i përmbajtjes (pa JavaScript)
├── services/
│   ├── auth.py             # Supabase Auth + rolet (learner/org_admin/platform_admin)
│   ├── content.py          # kurset (DB ose demo-data)
│   ├── lessons.py          # leksionet + kuizet (DB ose demo)
│   ├── progress.py         # progresi (DB ose sesion në modalit demo)
│   ├── markdown_render.py  # Markdown → HTML i pastër (bleach)
│   ├── csrf.py             # mbrojtje CSRF (token në sesion, kontroll i formëve)
│   ├── http_security.py    # ProxyFix + header-at e sigurisë + cookie-t
│   ├── exam.py             # provimi i certifikimit (koha, shkeljet, vlerësimi)
│   ├── certificates.py     # certifikatat (kodi, slug-u i verifikimit, PDF)
│   ├── org_service.py      # paneli i organizatës + bashkimi me kod
│   ├── supabase_client.py  # klienti Supabase (vetëm nga serveri)
│   └── demo_content.py     # përmbajtja demo (15 leksione × 3 gjuhë)
├── templates/              # base + faqet publike + app/
├── static/
│   ├── css/main.css        # dizajni (paletë e butë, tema, animacione)
│   ├── css/fonts.css       # @font-face lokale
│   ├── fonts/              # Nunito (variable) + IBM Plex Sans + DejaVu për PDF
│   └── js/main.js          # reveal, akordeon, tema, progres
├── templates/admin/         # paneli i përmbajtjes (6 shabllone)
├── db/
│   ├── 001_schema.sql      # 20 tabela + indekse + triggerë
│   ├── 002_rls.sql         # RLS i detyruar në 20 tabela + 52 politika
│   ├── 003_seed.sql        # organizata + kursi (përkthimet e kursit)
│   └── 004_content_seed.sql# përmbajtja REALE (15 leksione, 5 module, 35 pyetje)
├── tests/                  # pytest (84 teste)
└── tools/
    ├── create_admin.py     # krijon llogari platform_admin + shkruan kredencialet
    ├── e2e_exam.py         # E2E i provimit (mësim → provim → certifikatë)
    ├── visual_check.py     # screenshot-e + overflow + gabime konsolë (Playwright)
    ├── fetch_fonts.py      # shkarkim i fonteve + verifikim i URL-ve
    ├── fix_encoding.py     # kontroll/rregullim mojibake (double-encoding CP1252)
    ├── gen_content_seed.py # gjeneron 004_content_seed.sql nga përmbajtja reale
    └── check_sql.py        # sintaksa SQL me pglast + kolona + RLS
```

## Nisja lokalisht

```bash
cd "C:\Users\andii\OneDrive\Desktop\Sirota"
python -m pip install -r requirements.txt
copy .env.example .env       # plotëso SUPABASE_URL + çelësat
python app.py                # http://127.0.0.1:5000
```

**Pa Supabase** (modalit demo) faqja punon plotësisht me përmbajtjen demo:
kurset, leksionet, kuizet dhe progresi (i ruajtur në sesion).

### Databaza

```bash
# në SQL Editor të Supabase (ose psql), në këtë renditje:
psql -f db/001_schema.sql
psql -f db/002_rls.sql
psql -f db/003_seed.sql
psql -f db/004_content_seed.sql

# nëse ndryshon përmbajtja demo → rigjenero seed-in dhe ekzekuto përsëri:
python tools/gen_content_seed.py
```

Kursi mbetet `is_published = false` dhe leksionet `content_status = 'draft'` derisa
platform_admin t'i shqyrtojë e t'i publikojë.

## Testet dhe kontrollet

```bash
python -m pytest tests -q                      # 84 teste
python tools/check_sql.py                      # SQL: sintaksa + kolona + RLS
python tools/visual_check.py http://127.0.0.1:5099   # screenshot-e + overflow
```

`visual_check.py` kontrollon 3 gjuhë × 7 faqe + telefon: overflow horizontal, gabime
konsolë, kërkesa 404 dhe i merr screenshot-et te `.tmp/shots/`.

## Siguria

| Shtresa | Çfarë bën |
|---|---|
| **CSRF** | Tokeni në sesion (`services/csrf.py`); çdo formë POST e kërkon (`_csrf`), JSON mbrojtet nga CORS preflight |
| **CSP** | `default-src 'self'`, `frame-ancestors 'none'`, pa `unsafe-inline` për scriptet |
| **Header-at** | nosniff, X-Frame-Options, Referrer-Policy, Permissions-Policy, HSTS (mbi HTTPS) |
| **Cookie-t** | `Secure; HttpOnly; SameSite=Lax` — cookieja e sesionit e detekton skemën dinamikisht |
| **ProxyFix** | pas Vercel Flask-i e sheh `https` → URL-të e jashtme dhe `request.is_secure` janë të sakta |
| **Dalja** | POST me CSRF-token (jo `<a href>`), me `/app/` në vend të `/logout` |

Mësim: `SESSION_COOKIE_SECURE` vetëm nga config e prish zhvillimin lokal dhe e lejon
"Not secure" në browser → e bëjmë dinamike (`DynamicSecureSessionInterface`).

> "Not secure" në Chrome = faqe e shërbyer pa HTTPS (p.sh. `http://<IP-e-LAN>:5000`).
> Përdor URL-në e deployuar (https://sirota.vercel.app) ose tunel me certifikatë reale.

## Vendime dizajni (për t'u respektuar)

1. **Pa style inline, pa `onclick`, pa `<script>` inline** — CSP i fortë. E gjitha sjellja
   është te `static/js/main.js`; matjet dinamike (p.sh. gjerësia e progresit) vendosen
   nga JS ose nga `data-*`.
2. **Pa JS, përmbajtja duhet të shihet** — `.reveal` fshihet vetëm me `.js` në <html>.
3. **Fontet vendosen lokalisht** — asnjë kërkesë te Google Fonts në runtime; kontrolloni
   çdo URL me `tools/fetch_fonts.py` (mësim nga projekti i mëparshëm: fontet 404 nuk
   shihen, por prishin pamjen).
4. **Markdown-i pastrohet** (bleach) para se të shfaqet — asnjë HTML i hapur nga përdoruesi.
5. **Gjuha ndryshohet me `/lang/<code>?next=<rrugë>`** — `next` validohet (mbron
   open-redirect) dhe vendoset cookie `sirota_lang`.
6. **Të gjitha tekstet ekzistojnë në 3 gjuhë** — testi `test_i18n_has_all_three_languages`
   e verifikon; një çelës i vetëm në një gjuhë e prish testin.

## Gjendja (5 dhjetor 2026)

- ✅ Landing, katalog, faqja e kursit, si funksionon, për organizatat, verifikim, login/regjistrim, 404/500
- ✅ Zona e mësimit: dashboard → kurs → leksion (Markdown) → kuiz → rezultat me shpjegime → progres
- ✅ Provimi i certifikimit: koha mbahet nga serveri, shkeljet (copy/tab) → i pavlefshëm,
  vlerësimi nga serveri, **certifikata lëshohet automatikisht pas provimit** (pa miratim admini)
- ✅ 4 kurse të publikuara (51 leksione, 215 kuize, 95 pyetje exami) në sq/en/mk
- ✅ Paneli i adminit: përmbajtje, përdorues, certifikatat, provimet, mesazhet + **organizatat**
  (krijim, kode bashkësie, anëtarë me email)
- ✅ Bashkimi i trajnuesit me organizatën me kod (`/app/join` ose në regjistrim)
- ✅ Siguria: CSRF, CSP, header-at, cookie-t `Secure; HttpOnly; SameSite=Lax`, ProxyFix
- ✅ Certifikatat PDF me QR + faqja publike e verifikimit
- ✅ 84 teste + E2E lokale dhe live (mësim → kuiz → provim → certifikatë → verifikim)
- ⬜ Domain (sirota.mk) dhe email-i i vërtetë (`CONTACT_EMAIL` është placeholder)
- ⬜ 3 kurse të tjera / më shumë përmbajtje

## Planifikimi

Shih `memory/2026-12-03-lms-plan.md` (plani i plotë i 9 javëve) dhe `docs/DB.md`.
