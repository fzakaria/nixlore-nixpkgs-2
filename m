From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] buildGo{Module,Package}: remove platform.all from packages
Date: Sat, 15 Aug 2020 23:01:59 +0000
Message-ID: <95539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95539
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`buildGo{Module,Package}` already sets `meta.platforms`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/95539
base-commit: a87bee11bbf042d0b5a501b068dd88741ab6324a
