From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] erlang-ls: fix build
Date: Mon, 13 Mar 2023 11:26:22 +0000
Message-ID: <220978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220978
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fix addressses breakage of devenv erlang integration: https://github.com/cachix/devenv/actions/runs/4403922559/jobs/7712892859

Opened the report upstream: https://github.com/erlang-ls/erlang_ls/issues/1429

---
GitHub: https://github.com/NixOS/nixpkgs/pull/220978
base-commit: 755c177ff9d7e6854ecd0f7a1218ee09bcb301b7
