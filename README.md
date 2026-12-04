# SUTI-experten

An experimental AI advisor that supports implementation of the SUTI standard (Standardized Utilization of Transport Information) for information exchange in demand responsive transport. It answers from the standard's own documents, the XML schema, the JSON Schema and the enumerations, in the language you write in.

SUTI-experten is a *skill*: an instruction and a set of reference files that an AI assistant reads when a question concerns SUTI. It follows the open [Agent Skills](https://agentskills.io) format and therefore works in several assistants. See [suti.se](https://suti.se) for more information about SUTI.

## Versions

SUTI-experten contains every version of the standard: 2026.3, 2026.2, 2026.1, 2025.2, 2025.1.1, 2025.1. It answers from **2026.3**, the latest, unless you say otherwise. Write for example "answer from 2026.1" to switch. Every answer starts by stating which version it refers to. The originals are available as tags in [SUTI-se/SUTI](https://github.com/SUTI-se/SUTI/tags).

## Quick start: one file, any assistant

1. Download [suti-experten.txt](https://github.com/SUTI-se/suti-experten/releases/latest/download/suti-experten.txt).
2. Attach it to a new chat in ChatGPT, Claude, Copilot, Gemini or another assistant that accepts files.
3. Ask your question.

The file contains version 2026.3 with the instructions at the top. Nothing is installed, and it works on free plans. For an older version, download `SUTI_<version>.txt` from the [latest release](https://github.com/SUTI-se/suti-experten/releases/latest) instead.

If the assistant does not pick up the instructions, start with: *Follow the instructions at the top of the attached file.*

<a id="getting-started"></a>

## Install it

Installing means you do not have to attach the file each time, and you get all versions at once.

### Claude (web and desktop app)

1. Open [Customize > Plugins](https://claude.ai/customize/plugins).
2. Select **Add** and then **Add marketplace**.
3. Enter `SUTI-se/suti-experten` and install the plugin **SUTI-experten**.

Code execution and file creation must be turned on under [Settings > Capabilities](https://claude.ai/settings/capabilities). When a new version of the standard is released, open **Add > Manage marketplaces**, open the menu next to **suti-experten** and select **Check for updates**.

Alternatively, download [suti-experten-skill.zip](https://github.com/SUTI-se/suti-experten/releases/latest/download/suti-experten-skill.zip) and upload it under [Customize > Skills](https://claude.ai/customize/skills): **+ > Create skill > Upload a skill**.

### ChatGPT on a personal plan

Personal plans cannot add a skill on the web. Use the quick start above, or create a project that keeps the files:

1. Download [suti-experten-project.zip](https://github.com/SUTI-se/suti-experten/releases/latest/download/suti-experten-project.zip) and unpack it.
2. Create a project in [ChatGPT](https://chatgpt.com/) and name it, for example, SUTI-experten.
3. Open the project settings and paste the contents of `INSTRUCTIONS.md` into the instructions field.
4. Upload the version files as sources in the project. There is one file per version, `SUTI_<version>.txt`.

Always upload `SUTI_2026.3.txt`. The free plan allows 5 files per project and 3 uploads per day, so beyond that choose the older versions you need; paid plans have room for all 6. The project only answers from the versions that have been uploaded.

### ChatGPT in a workspace (Business, Enterprise, Edu)

An administrator imports the repository: **Admin > Plugins > Add > Import marketplace**, with the address `https://github.com/SUTI-se/suti-experten`. Members can then install the plugin, and the workspace picks up new versions automatically.

### Microsoft 365 Copilot

Requires the Microsoft 365 Copilot add-on licence. Download [suti-experten-skill-flat.zip](https://github.com/SUTI-se/suti-experten/releases/latest/download/suti-experten-skill-flat.zip). In [Copilot Chat](https://m365.cloud.microsoft/chat), go to **Agents > More agents**, open the menu next to **Add** and select **Upload skill**.

### Developer tools: one command

For Claude Code, Codex, GitHub Copilot, Gemini CLI, Cursor and other tools that read Agent Skills. macOS and Linux:

```
curl -fsSL https://raw.githubusercontent.com/SUTI-se/suti-experten/main/install.sh | sh
```

Windows (PowerShell):

```
irm https://raw.githubusercontent.com/SUTI-se/suti-experten/main/install.ps1 | iex
```

The script downloads the latest release from this repository and copies the skill folder to `~/.agents/skills/suti-experten`, and to `~/.claude/skills/suti-experten` if Claude Code is present. It replaces an earlier installation of the same skill and changes nothing else. Run it again to update.

If you prefer your tool's own plugin manager:

```
claude plugin marketplace add https://github.com/SUTI-se/suti-experten.git
claude plugin install suti-experten@suti
```

```
codex plugin marketplace add SUTI-se/suti-experten
codex plugin add suti-experten@suti
```

```
gh skill install SUTI-se/suti-experten suti-experten
```

## Personal data

Do not paste messages that contain real personal data. Remove or replace personal identity numbers, names and addresses before submitting a message for interpretation.

SUTI-experten itself sends nothing anywhere: it is text that your assistant reads. What you write goes to the assistant you use, under that provider's terms.

## Contents and origin

The reference files are built from the tags in [SUTI-se/SUTI](https://github.com/SUTI-se/SUTI). The PDF documents have been converted to text, so page breaks and tables may look different from the originals. Where they differ, the originals apply.

| Folder or file | Contents |
|---|---|
| `skills/suti-experten/SKILL.md` | The instruction |
| `skills/suti-experten/references/<version>/` | Documents, schemas and enumeration values per version |
| `install.sh`, `install.ps1` | Installation scripts for developer tools |
| `plugin.json`, `.claude-plugin/` | Manifests for plugin installation |

The answers are a support and do not replace the standard. Always check against the original documents.

## Licence

The instructions, scripts and manifests written for SUTI-experten are dedicated to the public domain under [CC0 1.0](LICENSE). The documents, schemas and enumerations of the SUTI standard under `skills/suti-experten/references/` are SUTI's, reproduced here from [SUTI-se/SUTI](https://github.com/SUTI-se/SUTI) on the same terms as there.

## Questions and issues

Open an issue in this repository.
