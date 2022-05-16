From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] clightning: 0.11.0.1 -> 0.11.1
Date: Mon, 16 May 2022 08:46:45 +0000
Message-ID: <173241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173241
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That fixes a critical bug where channels can be spontaneously closed.

https://github.com/ElementsProject/lightning/releases/tag/v0.11.1

cc @prusnak

###### Things done

- [x] Built and run on `x86_64-linux`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/173241
base-commit: f0b672ab1060e40611f58badb00c81d47b92199f
