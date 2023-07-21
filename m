From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/ntopng: seperate interface config with newlines
Date: Fri, 21 Jul 2023 20:04:21 +0000
Message-ID: <244710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244710
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Invalid configuration files are being generated for ntopng when multiple interfaces are being monitored. This fixest that.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/244710
base-commit: 1c8d09a639fceddba74a269e39344823cf048dfd
