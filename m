From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Meta issue for zoom-us
Date: Wed, 23 Dec 2020 21:39:26 +0000
Message-ID: <107495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107495
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

- [x] Outdated: ~~https://github.com/NixOS/nixpkgs/pull/105979~~ https://github.com/NixOS/nixpkgs/pull/109602
- [x] Segfaults when launching a file explorer: ~~[`6fcf95e` (#105979)](https://github.com/NixOS/nixpkgs/pull/105979/commits/6fcf95efff9530dcc3ee6dc0527d46e4561cfd22)~~ - somehow got fixed with https://github.com/NixOS/nixpkgs/pull/109602 .
- [x] Update script fix https://github.com/NixOS/nixpkgs/pull/110133 .
- [ ] Possible workaround for gnome / wayland screen sharing? https://github.com/NixOS/nixpkgs/issues/107233
- [ ] Pulseaudio sinks switch https://github.com/NixOS/nixpkgs/issues/80042
- [ ] SSO sign in https://github.com/NixOS/nixpkgs/issues/73532
- [ ] Doesn't work on non nixos? https://github.com/NixOS/nixpkgs/issues/94958
- [x] Latest versions don't work at all due to opengl related issues a bit like the above and like in https://github.com/NixOS/nixpkgs/issues/52498 and similar to what I experience when I try to update it in https://github.com/NixOS/nixpkgs/pull/105979 .
- [x] Wrong Qt version used? Upstream's bundled qt libraries seem like they intend it to be used with qt5.12.9 which is updated from 5.12.7 at https://github.com/NixOS/nixpkgs/pull/107483 .

Ccing everyone involved in all issues mentioned above who use Zoom and might be able to help.

@tadfisher @danbst @lambdafu @3noch @romildo @worldofpeace @lovesegfault @mkg20001 @kennyballou @samuela @katsar0v @knarrff @ConnorNovak @felixgolcher @svalaskevicius @eethann @jameysharp .

---
GitHub: https://github.com/NixOS/nixpkgs/issues/107495
