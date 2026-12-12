From: "IanHollow" <IanHollow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] craft-fonts: 0-unstable-2026-10-25 -> 0-unstable-2026-11-15
Date: Sat, 12 Dec 2026 19:44:29 +0000
Message-ID: <601496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601496
X-GitHub-Login: IanHollow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

```diff
- version = "0-unstable-2026-10-25";
+ version = "0-unstable-2026-11-15";
```

| Family additions |
| --- |
| Noto Sans Bengali |
| Noto Sans Gujarati |
| Noto Sans Gurmukhi |
| Noto Sans Kannada |
| Noto Sans Malayalam |
| Noto Sans Oriya |
| Noto Sans Tamil |
| Noto Sans Telugu |

[storytold/craft-fonts@aced413…cc9269c](https://github.com/storytold/craft-fonts/compare/aced4137c022f1f587624d48e81ec77e1914a9cc...cc9269cd8d8258785dac603fba3122e5d2556795)

## Evidence

```text
fonts/manifest.txt
fonts/latin-manifest.txt
fonts/simplified-chinese-manifest.txt
share/doc/craft-fonts/ATTRIBUTION.md
share/doc/craft-fonts/LICENSE-APACHE
share/doc/craft-fonts/LICENSE-MIT
```

```json
{
  "manifestReferencesChecked": 73,
  "missingFontOrLicensePaths": 0,
  "fontHashMismatches": 0
}
```

## Things done

- [x] Fits [CONTRIBUTING.md] and [pkgs/README.md].
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] Ran `nixpkgs-review` on this PR.

Assisted-by: OpenAI Codex (GPT-6.2-sol)

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy

---
GitHub: https://github.com/NixOS/nixpkgs/pull/601496
base-commit: 560a17fc53506853ba4e2992245576e77e4cb0d8
