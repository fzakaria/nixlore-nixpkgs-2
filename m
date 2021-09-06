From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/documentation: expose manualPages as a hidden option
Date: Mon, 06 Sep 2021 16:54:55 +0000
Message-ID: <136915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136915
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allows advanced users to select what packages they want to generate the man cache for, and even more advanced users to make `manualPages` content-addressed to avoid needless rebuilds.

@rnhmjoj

---
GitHub: https://github.com/NixOS/nixpkgs/pull/136915
base-commit: 11aedaec1f545d6b02cbe5fedc79629ee1dca557
