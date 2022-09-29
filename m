From: "InLaw" <InLaw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/11] Insync: mark broken
Date: Thu, 29 Sep 2022 09:31:27 +0000
Message-ID: <193488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193488
X-GitHub-Login: InLaw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

###### Things done

package url is not existing anymore
Users should be aware of the unusable package

set
- broken = "url doesn't exist anymore"

---

@benley

---
GitHub: https://github.com/NixOS/nixpkgs/pull/193488
base-commit: 8440538f883be7606e1c16cf5aa915d9272fde1c
