From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/uhub: fix plugins, set CAP_NET_BIND_SERVICE
Date: Sun, 05 Jun 2022 18:00:25 +0000
Message-ID: <176430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176430
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Fix generation of the plugins configuration and allow binding to "privileged" ports.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/176430
base-commit: 49c4223e984aef1e78d0073cee112c66b23381fa
