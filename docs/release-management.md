# Release management process

## 1 Overview
Mod documentation and artifacts are kept on following platforms
- [mod.io](https://mod.io/g/sins2/m/vanilla-autocast-enhancements)
- [github](https://github.com/dr-evo/sins2-autocast)
- [sins2 discord channel](https://discord.com/channels/266693357093257216/1441505924530569319/1441505924530569319)

All these have to be updated on each release

## 2 Versioning
- follow [semantic versioning](https://semver.org) when creating new version
- update version in [.mod_meta_data](/src/autocast/.mod_meta_data)
- update version in [readme](/readme.md)
- update target sins2 version in [.mod_meta_data](/src/autocast/.mod_meta_data) long description, if applicable
- update target sins2 version in [readme](/readme.md) if applicable

## 3 Changelog
- update changelog in [readme](/readme.md)

## 4 Github
- [github](https://github.com/dr-evo/sins2-autocast)
- push the code changes to `master`
- create a new version tag in `master` (see [versioning](#2-versioning))
- create a mod zip file for mod.io (TODO update deploy pipeline to create it)
- create a new release in github from the new tag
  - attach mod.io zip file
  - add changelog from [changelog](#3-changelog)

## 5 Mod.io
- [mod.io](https://mod.io/g/sins2/m/vanilla-autocast-enhancements)
- upload mod zip file (see [github](#4-github)) and publish
  - use version from [versioning](#2-versioning)
  - use changelog from [changelog](#3-changelog)
- update mod profile description from [readme](/readme.md)
  - use intellij to export readme.md to html
- test in game

## 6 Discord
- create new post in [sins2 discord channel](https://discord.com/channels/266693357093257216/1441505924530569319/1441505924530569319) with 
  - @here tag
  - new mod version
  - target sins2 version
  - changelog

example:
```
@here 
mod version 1.4.0
updated for sins2 version 2.2.0 (ARES ascendant)
- fixed abilities changed in base game from last release (pirate crew, radiance battleship, antorak marauder etc.)
- added eidolon / new abilities to backlog (work in progress on those)
```


