From: "jfroche" <jfroche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] terraform-providers: allow go version override in mkProvider
Date: Thu, 02 Jun 2022 13:40:39 +0000
Message-ID: <175943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175943
X-GitHub-Login: jfroche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Providers sometimes require other go version than the default go version
coming with `buildGoModule`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/175943
base-commit: 9d449f590af8741ea0662633e490954bb1fbddf7
