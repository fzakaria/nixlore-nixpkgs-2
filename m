From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: buildPythonPackage: use python-build instead of pip in build phase
Date: Thu, 11 Jun 2020 09:14:08 +0000
Message-ID: <90132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90132
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Lightweight tool for only calling PEP 517 backend, and no dep resolving (which we take care of ourselves). 

https://python-build.readthedocs.io/

---
GitHub: https://github.com/NixOS/nixpkgs/issues/90132
