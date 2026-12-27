# 4WAY ROLEPLAY

Fekete-arany magyar ESX Legacy roleplay alap, FRC gazdasági megjelenéssel és saját 4WAY resource-okkal.

## Telepítés txAdminnal

1. Nyisd meg a txAdmin Server Deployer felületét.
2. Válaszd az Import recipe from URL lehetőséget.
3. Add meg ezt az URL-t:
   `https://raw.githubusercontent.com/moonlight23456/4way_roleplay/main/recipe.yaml`
4. Add meg a Cfx.re license key-t és egy üres tesztadatbázis kapcsolati adatait.
5. Hagyd végigfutni a telepítést, majd ellenőrizd a szerverkonzolt.

**Fontos:** első telepítést mindig új, üres adatbázisba végezz. Ne használd éles adatbázison mentés nélkül. A repository-nak Public láthatóságúnak kell lennie, mert a txAdmin recept és a `download_github` lépés nyilvános GitHub-letöltést használ.

## Staff jogosultság

A `server.cfg` fájlban keresd a STAFF AZONOSITOK részt. A saját FiveM license azonosítódat add meg, például:

```cfg
add_principal identifier.license:SAJAT_LICENSE group.owner
```

A csoportok: owner, coowner, developer, sm, cm, op, ac, sa, a4, a3, a2, a1, helper. A txAdmin recept az `es_extended/shared/config/main.lua` fájlban is beállítja az ESX `Config.AdminGroups`, `Config.CommandPermissions` listáit, és a készpénz megnevezését FRC-re állítja. A `helper` szándékosan nem kap ESX admin parancsjogot.

A 4WAY adminműveletek ACE jogosultságokat használnak. A menü O billentyűvel nyílik, de előtte `/adminduty` paranccsal szolgálatba kell lépni. Az admin NUI a játékoslistát, keresést, frissítést és a szerver által engedélyezett játékosműveleteket jeleníti meg. Az ESX parancs-ACE regisztrációhoz a `server.cfg` engedélyezi az `es_extended` számára az `add_ace`, `add_principal` és `remove_principal` parancsokat.

## Jelenlegi saját rendszerek

- 4way_core: közös beállítások, FRC címke és adminnapló.
- 4way_factions: rendőrség, megyei rendészet, mentőszolgálat és autószerviz frakciómenü; F6 megnyitás, szolgálat be/ki, online taglista, vezetői felvétel/elbocsátás/rangmódosítás és SQL auditnapló.
- 4way_admin: Duty-kapcsoló, O billentyűs fekete-arany NUI adminpanel, játékoslista, keresés, frissítés, Bring/Goto/Revive/Heal/Freeze műveletek és szerveroldali jogosultság-ellenőrzés.
- 4way_report: report beküldés, kategória, cooldown és SQL tárolás.
- 4way_world: első szellemvadász titkos esemény, tevékenység-adatbázis és jutalomellenőrzés.
- 4way_activities: első civil munkák, hobbik és titkos tevékenységek szerveroldali ellenőrzéssel.
- 4way_anticheat: óvatos szerveroldali anomália- és robbanásnaplózás, automatikus kitiltás nélkül.
- 4way_secrets: rejtett felfedezések és egyszeri jutalmak.
- 4way_branding: 4WAY SVG logó, saját loading screen, HUD, FRC kijelzés, logózott értesítések és 96×96 szerverikon.
- Sky Phone: jelenleg nincs a txAdmin receptbe építve; külön telepítési lépésként kezelendő, mert a release letöltése korábban időtúllépéssel leállt.
- 4WAY FRC érmeikon az ox_inventory pénzmegjelenítéséhez.

## Munkák és hobbik

A telepítő az ESX Legacy hivatalos addon-csomagjának fő SQL-sémáit is importálja (rendvédelem, EMS, szerelő, bank, számlázás, garázs, autókereskedés, társadalmi/frakciószámlák és további addonok). A `database/jobs.sql` 24 ESX-munkakört és munkakörönként négy rangfokozatot hoz létre. A `4way_factions` első frakciómodulja a rendőrség, megyei rendészet, mentőszolgálat és autószerviz vezetői tagkezelését és szolgálati állapotát kezeli. A `/munka` vagy `/tevekenysegek` paranccsal elérhető első tevékenységmodul: futár, kamionos, favágó, bányász, építőmunkás, gazdálkodó, taxis, hulladékszállító, autómentő, biztonsági őr, buszsofőr, villanyszerelő, pilóta, újságíró, ingatlanügynök, autókereskedő, szerelő, horgászat, fotózás, túrázás, utcai ügyességi futam, búvárkodás, vadászat, kutyasétáltatás és kincskeresés. Részletek: `ACTIVITIES_HU.md`. A rejtett helyek leírása: `SECRETS_HU.md`.

## Fontos fejlesztési állapot

Ez a repository fejlesztés alatt álló, telepítővel rendelkező szerverprojekt; a teljes éles RP-szerver még nincs kész vagy végigtesztelve. A teljes RP-szerverhez további tesztelés és külön rendszerek szükségesek: részletes EMS sérülésrendszer, saját rendvédelmi adatbázis, járműtulajdon és kulcskezelés, a telefon teljes magyar fordítása és egyedi 4WAY témája, lakásrendszer, licencelt ruhacsomagok és logózott staff egyenruha, valamint további easter eggek. Az alap ESX addonok funkciói a telepítőben szerepelnek, de a teljes 4WAY testreszabásuk és a szerveroldali játékteszt még hátravan.

A Sky Phone alapértelmezett alkalmazásfelületein a hiányzó magyar fordítások angol tartalék szöveggel jelenhetnek meg; a 4WAY magyar locale első részét külön hozzáadtuk. A mostani alap nem tekinthető hibamentesnek vagy teljesen teszteltnek, amíg FXServeren, tiszta adatbázissal és klienssel végig nincs próbálva. A 4WAY arculati modul saját loading screent és HUD-ot használ; a régi ESX HUD, scoreboard, pause menu és admin menu nem indul, hogy ne fedjék egymást. A 3rd-party resource-ok a saját upstream licencük és verziójuk szerint töltődnek le.

## Naplózás

A 4WAY Core SQL-ben naplózza a játékos csatlakozását/kilépését, az adminműveleteket és a reportokat; a saját anti-cheat, tevékenység és titkos felfedezés események is naplózhatók. A Discord webhook csatornák az `resources/[4way]/4way_core/config.lua` `Config.Webhooks` részében állíthatók be (`admin`, `reports`, `anticheat`, `discoveries`, `activities`, `player`). Ezek alapból üresek, így a nyilvános repository nem tartalmaz titkos URL-t. Telepítés után saját webhookokat helyben kell megadni.

## Biztonság

- Soha ne tölts fel Cfx license key-t, adatbázisjelszót, Discord bot tokent vagy webhookot GitHubra.
- A report és admin műveletek szerveroldali ellenőrzést kapnak.
- Az anticheat csak naplóz és staffot értesít; nem ad automatikus bant, mert a mozgásellenőrzés téves riasztást is okozhat.
- A szellemvadászat jutalma szerveroldali pozíció- és lépésellenőrzés után jár.
- A bizonytalan anti-cheat észlelések automatikus kitiltás helyett naplózást igényelnek.
