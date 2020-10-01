From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] [20.09] update mysql release notes
Date: Thu, 01 Oct 2020 21:37:24 +0000
Message-ID: <99333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99333
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

I just upgraded a stateful machine to 20.09 and stumbled a bit on the release notes. The most important bit seems to be the version upgrade and the commands to run *before* the upgrade were on the other end of the changelog. I've moved them up directly after the part where the upgrade is being mentioned. I also fixed some formatting on the nested lists that did look weird in the rendered HTML.

I've a rendered version of this at https://s.rammhold.de/nixos-manual/release-notes.html#sec-release-20.09

---
GitHub: https://github.com/NixOS/nixpkgs/pull/99333
base-commit: 11b4cc52db2af7af9ea5d4740019078a70bf4b09
