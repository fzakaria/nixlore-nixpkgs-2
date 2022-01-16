From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/prosody-filer: remove usage of literalExample
Date: Sun, 16 Jan 2022 21:11:49 +0000
Message-ID: <155260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155260
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`literalExample` was deprecated in https://github.com/NixOS/nixpkgs/pull/136909 in favour of `literalExpression` (or `literalDocBook`). Since there was no use for it here, I removed it.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/155260
base-commit: 74168b1feaf84b6ed4573e5adce7472b13791d8e
