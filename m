From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/37] [21.11] python39: 3.9.6 -> 3.9.11; python310: 3.10.0 -> 3.10.3
Date: Fri, 18 Mar 2022 00:09:13 +0000
Message-ID: <164656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164656
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport of https://github.com/NixOS/nixpkgs/pull/164473.

I'm not sure when we move python interpreters in and out of the `sources` attrset, so we might need to correct some of these changes for 21.11.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/164656
base-commit: d5013b6f50b5eb66d2cffe07e22adc743e3eb9f7
