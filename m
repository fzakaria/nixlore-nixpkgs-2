From: "sorki" <sorki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/klipper: add OOMScoreAdjust -999
Date: Wed, 10 Aug 2022 09:58:51 +0000
Message-ID: <185880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185880
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

to make it unlikely that klipper gets killed by OOM killer.


CC @lovesegfault @vtuan10

---
GitHub: https://github.com/NixOS/nixpkgs/pull/185880
base-commit: e64038901158896687b271079848ef46563565fd
