From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Build offline documentation of python3.pkgs.pydantic
Date: Sun, 29 May 2022 20:02:36 +0000
Message-ID: <175349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175349
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Introduce `doc` output for `python3.pkgs.pydantic` and install html documentation into it.
Building html documentation required some python modules not present in nixpkgs, so I packaged them too.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/175349
base-commit: e8d5ce419a785afa8f0380c67f7a4ec643daa285
