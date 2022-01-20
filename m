From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/borgbackup: remove literalDocBook in description
Date: Thu, 20 Jan 2022 19:14:25 +0000
Message-ID: <155928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155928
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`literalDocBook` and `literalExpression` are only for defaults and examples.

We should probably add a check for that

---
GitHub: https://github.com/NixOS/nixpkgs/pull/155928
base-commit: fde7c9d409cf012d53d065364532793c93191dcb
