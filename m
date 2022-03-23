From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/syncplay: Add server password support
Date: Wed, 23 Mar 2022 23:59:00 +0000
Message-ID: <165532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165532
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Allows setting a server password. Ping @abbradar @ashkitten @Enzime 

###### Things done

- [x] Tested that not setting a password still works
- [x] Tested that when a password is set, it's required to connect to the server

---
GitHub: https://github.com/NixOS/nixpkgs/pull/165532
base-commit: 9720a6b48ef3835b948223f1f487ddcba8f67645
