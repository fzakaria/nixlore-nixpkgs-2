From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] unigine-valley,unigine-tropics,unigine-sanctuary: fix source url and hash
Date: Thu, 22 Sep 2022 15:56:40 +0000
Message-ID: <192449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192449
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

unigine-valley,unigine-tropics,unigine-sanctuary
* Fix source url/hash
* Added mainProgram

Currently:
* unigine-sanctuary fails to download at master
* unigine-tropics fails to download at master
* unigine-valley would eventually fail too (fixing in advance)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/192449
base-commit: edcea81983a824c2973eed110340d2e51e0375c9
