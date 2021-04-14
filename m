From: "Radvendii" <Radvendii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Two copies of dylibbundler
Date: Wed, 14 Apr 2021 02:14:45 +0000
Message-ID: <119385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119385
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

there are two copies of (mac)dylibbundler in the nixpkgs tree:
`pkgs/development/tools/misc/macdylibbundler` with @alexfmpe as maintainer and `pkgs/tools/misc/dylibbundler` with @nomeata as maintainer. Presumably one of them should remain and the other should be removed. I'll leave it to the maintainers to work that out, though macdylibbundler seems more fleshed out and was committed more recently.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/119385
