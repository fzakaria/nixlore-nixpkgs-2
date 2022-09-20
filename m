From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] knot-*: set .meta.mainProgram
Date: Tue, 20 Sep 2022 11:14:09 +0000
Message-ID: <192065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192065
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe it's clear what "main program" is in these cases. It seems unclear if this change is useful, but it's very simple and it shouldn't hurt anything.
- - -

The usual checklist doesn't apply, as no rebuilds happen.
https://nixos.org/manual/nixpkgs/stable/#var-meta-mainProgram

---
GitHub: https://github.com/NixOS/nixpkgs/pull/192065
base-commit: cf02f98991a151c0b8eed9ee507571841adec8aa
