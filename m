From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] `lib.findFirst`: Add tests and make lazier
Date: Wed, 31 May 2023 20:56:07 +0000
Message-ID: <235267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235267
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

There's no need to evaluate list elements after a matching element

This work is sponsored by [Antithesis](https://antithesis.com/) :sparkles:

###### Things done

- [x] Wrote and ran tests to cover previous and new behavior

---
GitHub: https://github.com/NixOS/nixpkgs/pull/235267
base-commit: 24c182b71917fe5360ad34fd5ffe4bfc0dcd4aac
