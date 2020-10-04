From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] matrix-synapse module: fix documentation and add release notes
Date: Sun, 04 Oct 2020 14:49:14 +0000
Message-ID: <99564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99564
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just tried updating my production server to 20.09, and hit this roadblock with the LDAP module.

Switching to defaulting to no-plugins sounds good to me, so I've just updated the documentation and release notes to make things explicit.

cc @fmap who introduced the plugins option

---
GitHub: https://github.com/NixOS/nixpkgs/pull/99564
base-commit: a231baa23728be700fdb5f913b86a789be802677
