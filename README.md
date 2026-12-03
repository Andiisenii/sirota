# Sirota

**Platformë LMS për trajnime të sigurisë kibernetike** — shqip, maqedonisht, anglisht.
Kurse të shkurtra (tekst + kuiz me skenarë realë) dhe certifikatë të verifikueshme me QR.

> Statusi: **javë 1 e MVP-së** (4 dhjetor 2026). Faqja publike, katalogu, zona e
> mësimit (kurs → leksion → kuiz → progres), paneli i përmbajtjes, certifikatat PDF me QR
> dhe skema e databazës janë gati. Përpara: lidhja me Supabase dhe paneli i organizatës.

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
│   ├── 001_schema.sql      # 21 tabela + indekse + triggerë
│   ├── 002_rls.sql         # RLS i detyruar në 21 tabela + 52 politika
│   ├── 003_seed.sql        # organizata + kursi (përkthimet e kursit)
│   └── 004_content_seed.sql# përmbajtja REALE (15 leksione, 5 module, 35 pyetje)
├── tests/                  # pytest (73 teste)
└── tools/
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
python -m pytest tests -q                      # 73 teste
python tools/check_sql.py                      # SQL: sintaksa + kolona + RLS
python tools/visual_check.py http://127.0.0.1:5099   # screenshot-e + overflow
```

`visual_check.py` kontrollon 3 gjuhë × 7 faqe + telefon: overflow horizontal, gabime
konsolë, kërkesa 404 dhe i merr screenshot-et te `.tmp/shots/`.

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

## Gjendja (4 dhjetor 2026)

- ✅ Landing, katalog, faqja e kursit, si funksionon, për organizatat, verifikim, login/regjistrim, 404/500
- ✅ Zona e mësimit: dashboard → kurs → leksion (Markdown) → kuiz → rezultat me shpjegime → progres
- ✅ Tema light/dark/system, 3 gjuhë, mobile-first, animacione
- ✅ 21 tabela + 52 politika RLS + seed (RLS aktiv në çdo tabelë, audit log append-only)
- ✅ Përmbajtja reale: 15 leksione × 5 module × 3 gjuhë, 35 pyetje kuizi
  (single / multi / scenario / true_false) + seed i gjeneruar nga `tools/gen_content_seed.py`
- ✅ Paneli i adminit për përmbajtjen (CRUD kurse/leksione/kuize + statusi i përkthimeve)
- ✅ Certifikatat PDF me QR + faqja publike e verifikimit
- ⬜ Lidhja me Supabase (projekti + çelësat) dhe kalimi i përmbajtjes në DB
- ⬜ Paneli i organizatës (ekipi, progresi, evidence pack CSV/PDF)
- ⬜ Përmbajtja e plotë e 3 kurseve të tjera në 3 gjuhë

## Planifikimi

Shih `memory/2026-12-03-lms-plan.md` (plani i plotë i 9 javëve) dhe `docs/DB.md`.
