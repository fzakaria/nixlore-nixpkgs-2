From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] zetk: init
Date: Mon, 04 Jul 2022 02:23:56 +0000
Message-ID: <180073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180073
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Initialize package for [zetk](https://gitlab.com/andrejr/zetk)

Package does not currently build due to:
```
install TARGETS given unknown argument "FILE_SET".
```

During cmake configure phase, so posting as draft for now.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/180073
base-commit: ef3fe254f3c59455386bc92fe84164f9679b92b1
