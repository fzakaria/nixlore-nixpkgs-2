From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] clickhouse: compress tarball
Date: Wed, 21 Jun 2023 07:01:15 +0000
Message-ID: <238901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238901
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The comment said the limit was 4GB, but it's really 2GB so we need to compress.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/238901
base-commit: 43be38bd783d957475c714a07c63a32fbe25a5fc
