From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nextcloudPackages.apps don't expose licensing information
Date: Sun, 18 Jun 2023 11:39:55 +0000
Message-ID: <238402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/238402
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The nextcloud package set offers apps, that have licensing information attached, but not exposed as part of their meta attribute.

Also, there are some apps, like news, where the licensing information says `null`, which requires clarification.

This needs to be fixed. @onny

---
GitHub: https://github.com/NixOS/nixpkgs/issues/238402
