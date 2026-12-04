# SUTI-experten

En experimentell rådgivare som stöd vid implementation av SUTI-standarden (Standardized Utilization of Transport Information) för informationsutbyte i anropsstyrd trafik. Den svarar utifrån standardens egna dokument, XML-schemat, JSON Schema och uppräkningsvärdena.

SUTI-experten är en *skill*: en instruktion och en uppsättning referensfiler som en AI-assistent läser när frågan gäller SUTI. Den följer det öppna formatet [Agent Skills](https://agentskills.io) och fungerar därför i flera assistenter. Se [suti.se](https://suti.se) för mer information om SUTI.

*In English: an experimental advisor for implementing the SUTI standard for demand responsive transport. It is an Agent Skill with the standard's documents, schemas and enumerations as reference files, one folder per version. It answers in the language you write in. Installation steps are below, in Swedish.*

## Versioner

SUTI-experten innehåller alla versioner av standarden: 2026.3, 2026.2, 2026.1, 2025.2, 2025.1.1, 2025.1. Den svarar utifrån **2026.3**, den senaste, om du inte säger något annat. Skriv till exempel "svara utifrån 2026.1" för att byta. Varje svar inleds med vilken version det gäller. Originalen finns som taggar i [SUTI-se/SUTI](https://github.com/SUTI-se/SUTI/tags).

## Ta i bruk

### Claude (webb och skrivbordsapp)

1. Öppna **Customize** och välj **Plugins**.
2. Välj **Add** och sedan **Add marketplace**.
3. Ange `SUTI-se/suti-experten` och installera pluginet **suti-experten**.

Slå på **Sync automatically** för att få nya versioner av standarden när de ges ut. Kodkörning och filskapande måste vara påslaget under **Settings > Capabilities**.

Alternativt: ladda ner [suti-experten-skill.zip](https://github.com/SUTI-se/suti-experten/releases/latest/download/suti-experten-skill.zip) och ladda upp den under **Customize > Skills > + > Create skill > Upload a skill**.

### Claude Code

```
/plugin marketplace add https://github.com/SUTI-se/suti-experten.git
/plugin install suti-experten@suti
```

### ChatGPT i en arbetsyta (Business, Enterprise, Edu)

En administratör importerar repot: **Admin > Plugins > Add > Import marketplace**, med adressen `https://github.com/SUTI-se/suti-experten`. Därefter kan medlemmarna installera pluginet, och arbetsytan hämtar nya versioner automatiskt.

### ChatGPT på personligt abonnemang

Personliga abonnemang kan inte lägga till en skill på webben. Skapa i stället ett eget projekt:

1. Ladda ner [suti-experten-projekt.zip](https://github.com/SUTI-se/suti-experten/releases/latest/download/suti-experten-projekt.zip) och packa upp den.
2. Skapa ett projekt i ChatGPT och kalla det till exempel SUTI-experten.
3. Öppna projektets inställningar och klistra in innehållet i `INSTRUKTION.md` i fältet för instruktioner.
4. Ladda upp versionsfilerna som källor i projektet. Det finns en fil per version, `SUTI_<version>.txt`.

Ladda alltid upp `SUTI_2026.3.txt`. Gratisplanen rymmer 5 filer per projekt och 3 uppladdningar per dag, så välj därutöver de äldre versioner du behöver; betalda abonnemang rymmer alla 6. Projektet svarar bara utifrån de versioner som är uppladdade. Filerna finns också i mappen [`projekt/`](projekt/).

### Codex (skrivbordsapp och CLI)

```
codex plugin marketplace add SUTI-se/suti-experten
codex plugin add suti-experten@suti
```

### Microsoft 365 Copilot

Kräver tilläggslicensen för Microsoft 365 Copilot. Ladda ner [suti-experten-skill-platt.zip](https://github.com/SUTI-se/suti-experten/releases/latest/download/suti-experten-skill-platt.zip). I Copilot Chat: **Agents > More agents**, öppna menyn vid **Add** och välj **Upload skill**.

### GitHub Copilot och andra verktyg

Verktyg som läser Agent Skills hittar skillen i mappen [`skills/suti-experten/`](skills/suti-experten/). Med GitHub CLI:

```
gh skill install SUTI-se/suti-experten suti-experten
```

Annars: kopiera mappen `skills/suti-experten/` till verktygets skill-mapp, till exempel `~/.agents/skills/`.

## Personuppgifter

Klistra inte in meddelanden med verkliga personuppgifter. Ta bort eller byt ut personnummer, namn och adresser innan ett meddelande lämnas för tolkning.

## Innehåll och ursprung

Referensfilerna byggs ur taggarna i [SUTI-se/SUTI](https://github.com/SUTI-se/SUTI). PDF-dokumenten är omvandlade till text, så sidbrytningar och tabeller kan se annorlunda ut än i originalen. Vid skillnader gäller originalen.

| Mapp eller fil | Innehåll |
|---|---|
| `skills/suti-experten/SKILL.md` | Instruktionen |
| `skills/suti-experten/references/<version>/` | Dokument, scheman och uppräkningsvärden per version |
| `projekt/` | Instruktion och en samlad fil per version för ett eget projekt |
| `plugin.json`, `.claude-plugin/` | Manifest för plugin-installation |

Svaren är ett stöd och ersätter inte standarden. Kontrollera alltid mot originaldokumenten.

## Frågor och fel

Öppna ett ärende här i repot.
