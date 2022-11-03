From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pkgsStatic.laminar: fix build
Date: Thu, 03 Nov 2022 00:09:38 +0000
Message-ID: <199263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199263
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add "capnproto" into nativeBuildInputs so build system has access to capnp(1).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/199263
base-commit: 734b6c0a1c7745df0078736ae83888977fc2c028
