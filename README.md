# Azeroth Quest Completionist

Track quests and plan dungeon runs in **World of Warcraft: Forever**. Open the addon with **`/aqc`**. The interface and dungeon guides are available in English and Polish.

- See quests still needed for a zone’s completion with **To 100%**.
- Open quest cards for objectives, pickup and turn-in locations, and related quests.
- Enable **Ultra Completionist** to count the first turn-in of reviewed repeatable quests.

## Install

Install the WoW: Forever versions of **Questie** and **QuestieDB**. Install the `KronikaHordy` addon folder in `World of Warcraft/_forever_/Interface/AddOns`. The current development version is **0.13.0-beta.7**. See the [addon guide](addon/KronikaHordy/README.md) for details.

## Report a bug

Open a quest card and click **Report a bug** / **Zgłoś błąd**. Copy the report, open the GitHub form at the address shown, and describe what you saw and what you expected. You can write in English or Polish. [Open the quest report form](https://github.com/emptystackdev/azeroth-quest-completionist/issues/new?template=quest-report.yml)

## Build and test

```sh
python -m pip install lupa
python addon/build_locales.py
python addon/tests/run.py
python addon/build_locales.py --check --package dist/AzerothQuestCompletionist.zip
```

Edit translations in `addon/locales/` and regenerate `LocaleData.lua` with the build script.

## Release policy

- During the beta, advance the suffix for every beta release in the current series, such as `0.13.0-beta.7` → `0.13.0-beta.8`.
- After `1.0.0`, use the patch number for fixes to quest data, wording and behaviour, the minor number for backwards-compatible features or larger content additions, and the major number for incompatible changes to the documented addon commands or saved data.
- Use the same version in the addon TOC and the Git tag, with a `v` prefix on the tag.

The first stable release is `1.0.0`. Verify a clean install and a beta upgrade that preserves character progress and preferences. Check zone completion, quest cards, dungeon guides and issue reporting in game, including both factions and both interface languages. Resolve known issues that block those workflows or corrupt progress before the stable release. [Semantic Versioning](https://semver.org/)
