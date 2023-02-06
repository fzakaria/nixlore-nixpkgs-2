From: "nviets" <nviets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rPackages: add libiconv to darwin builds
Date: Mon, 06 Feb 2023 02:54:37 +0000
Message-ID: <214866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214866
X-GitHub-Login: nviets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add libiconv to darwin builds and removed redundant package level calls. Discussed in #212539
@jbedo

###### Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [X] aarch64-darwin

---
GitHub: https://github.com/NixOS/nixpkgs/pull/214866
base-commit: 6cdec6d1b8e5160cbb11eeb3821e6edaf38212f8
