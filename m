From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/42] Update Haskell package set to Stackage Nightly 2021-03-06 (plus other fixes)
Date: Sat, 06 Mar 2021 14:36:33 +0000
Message-ID: <115256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115256
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR is test-built by Hydra at https://hydra.nixos.org/jobset/nixpkgs/haskell-updates. I'll fix up the remaining errors and merge it on **Friday, 2021-03-12 20:00 UTC+1**. Everyone can participate in that process live on Twitch at https://www.twitch.tv/peti343. In addition to the chat features offered by Twitch, there is also a voice conference at https://discord.gg/YTEa3XR viewers can use to chat with me and with each other.

## TODO

- [x] Drop pre-8.8.4 compiler versions.
- [x] Fix `cabal-install` builds with older compilers.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/115256
base-commit: 9247b11bbebea254fbfc4cd477271e8d3af3baa4
