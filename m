From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Backport action: permission fix
Date: Fri, 28 May 2021 14:37:39 +0000
Message-ID: <124760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124760
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The action now also works if you assign the backport label after the PR is merged.

- tested conflicts & label in https://github.com/domenkozar/nixpkgs/pull/15
- tested happy path in https://github.com/domenkozar/nixpkgs/pull/14

---
GitHub: https://github.com/NixOS/nixpkgs/pull/124760
base-commit: 2d7fa67f3afa3776377b2c425e6d228cecf743ff
