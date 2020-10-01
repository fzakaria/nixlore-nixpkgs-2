From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nftables: Warn about correct firewall setting
Date: Thu, 01 Oct 2020 22:27:55 +0000
Message-ID: <99340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99340
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The firewall settings must have been moved at some point and the assertion message in the nftables module must have been missed.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/99340
base-commit: 462a9bf9fbe978564433c061e8c854ff9ae5a98e
